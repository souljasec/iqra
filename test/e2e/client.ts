// Shared by the end-to-end suites: a browser-like client and direct access to the local D1.
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';

export const BASE = process.env.BASE ?? 'http://localhost:4330';
export const RUN = Date.now().toString(36);
let n = 0;

/** Run SQL on the local D1 (setup only: promote admin, time-travel cards). */
export function sql(command: string): any[] {
  const out = execFileSync('npx', ['wrangler', 'd1', 'execute', 'DB', '--local', '--json', '--command', command], {
    encoding: 'utf8',
    stdio: ['ignore', 'pipe', 'ignore'],
  });
  return JSON.parse(out).flatMap((r: any) => r.results ?? []);
}

/** A browser-like client: keeps cookies, sends a same-origin Origin header, never follows redirects. */
export class Client {
  cookies = new Map<string, string>();
  email: string;
  password: string;
  constructor(email = '', password = 'pass-word-123') {
    this.email = email;
    this.password = password;
  }
  async req(path: string, init: RequestInit & { origin?: string; form?: Record<string, string>; json?: unknown } = {}) {
    const headers = new Headers(init.headers);
    headers.set('origin', init.origin ?? BASE);
    if (this.cookies.size) headers.set('cookie', [...this.cookies].map(([k, v]) => `${k}=${v}`).join('; '));
    let body = init.body;
    if (init.form) {
      body = new URLSearchParams(init.form);
      headers.set('content-type', 'application/x-www-form-urlencoded');
    }
    if (init.json !== undefined) {
      body = JSON.stringify(init.json);
      headers.set('content-type', 'application/json');
    }
    const method = init.method ?? (body ? 'POST' : 'GET');
    const send = () => fetch(BASE + path, { ...init, method, headers, body, redirect: 'manual' });
    // The tests pause for synchronous `wrangler` setup calls; the dev server may close the idle
    // keep-alive socket meanwhile. That request never reached the server, so one retry is safe.
    const stale = (e: any) => ['UND_ERR_SOCKET', 'ECONNRESET'].includes(e?.cause?.code);
    const res = await send().catch((e) => (stale(e) ? send() : Promise.reject(e)));
    for (const c of res.headers.getSetCookie()) {
      const [kv] = c.split(';');
      const [k, v] = kv.split('=');
      if (/max-age=0|expires=thu, 01 jan 1970/i.test(c) || v === '') this.cookies.delete(k);
      else this.cookies.set(k, v);
    }
    return res;
  }
  text = async (path: string) => (await this.req(path)).text();
  json = async (path: string, json: unknown, method = 'POST') => {
    const r = await this.req(path, { method, json });
    return { status: r.status, body: await r.json().catch(() => null) };
  };
  async signup(name = 'Student', extra: Record<string, string> = {}) {
    this.email = `${name.toLowerCase().replace(/\W/g, '')}.${RUN}.${n++}@test.example`;
    const r = await this.req('/signup', { form: { name, email: this.email, password: this.password, consent: 'on', ...extra } });
    assert.equal(r.status, 302, 'sign-up redirects');
    return this;
  }
  login = (password = this.password) => this.req('/login', { form: { email: this.email, password } });
  id = () => sql(`SELECT id FROM users WHERE email = '${this.email}'`)[0].id as number;
}

export const location = (r: Response) => new URL(r.headers.get('location') ?? '', BASE).pathname;
export const alert = async (r: Response) => (await r.text()).match(/role="alert"[^>]*>([^<]*)/)?.[1] ?? '';

/** What the dev server offers: nothing (not running), passwords, or Google. */
const page = await fetch(BASE + '/login').then((r) => (r.ok ? r.text() : ''), () => '');
export const mode = !page ? 'down' : page.includes('href="/auth/google"') ? 'google' : 'password';
