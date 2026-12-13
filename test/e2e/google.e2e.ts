// Sign in with Google, then the only way in. The dev server must have, in .dev.vars:
//   GOOGLE_CLIENT_ID=test-client  GOOGLE_CLIENT_SECRET=test  GOOGLE_TOKEN_URL=http://127.0.0.1:4999/token
// Start it that way and run `npm run test:e2e` a second time; see THREATS.md for the codes.
import { after, before, describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { createServer } from 'node:http';
import { hashPassword } from '../../src/lib/crypto.ts';
import { BASE, Client, RUN, location, mode, sql } from './client.ts';

const skip = mode !== 'google' && 'dev server without the test Google keys';

// The test plays Google's token address: the "code" it gets back is the claims to answer with.
const google = createServer(async (req, res) => {
  let body = '';
  for await (const chunk of req) body += chunk;
  const code = new URLSearchParams(body).get('code')!;
  if (code === 'bad') return res.writeHead(400).end();
  res.end(JSON.stringify({ id_token: `x.${code}.x` }));
});

const address = (name: string) => `${name}.${RUN}.g@gmail.com`;

async function withGoogle(email: string, claims: object = {}) {
  const c = new Client(email);
  const to = new URL((await c.req('/auth/google')).headers.get('location')!);
  assert.equal(to.host, 'accounts.google.com');
  const code = Buffer.from(JSON.stringify({ iss: 'https://accounts.google.com', aud: 'test-client', exp: Date.now() / 1000 + 300, email, email_verified: true, name: 'Gia', ...claims })).toString('base64url');
  const r = await c.req(`/auth/google/callback?state=${to.searchParams.get('state')}&code=${code}`);
  return { c, to: r.headers.get('location') };
}

const count = (email: string) => sql(`SELECT COUNT(*) AS n FROM users WHERE email = '${email}'`)[0].n;
const hashOf = (email: string) => sql(`SELECT password_hash AS h FROM users WHERE email = '${email}'`)[0].h;
const old = address('old'); // an account from before Google, with a password
const teacher = address('teacher');
let admin: Client;

describe('Google sign-in', { concurrency: false }, () => {
  before(async () => {
    if (skip) return;
    google.listen(4999, '127.0.0.1').unref();
    sql(`INSERT INTO users (email, name, password_hash) VALUES ('${old}', 'Old', '${await hashPassword('pass-word-123')}')`);
    admin = (await withGoogle(teacher)).c;
    sql(`UPDATE users SET role = 'admin' WHERE email = '${teacher}'`);
  });

  test('L1 it opens the existing account with that address', { skip }, async () => {
    const { c, to } = await withGoogle(old);
    assert.equal(to, '/');
    assert.match(await c.text('/account'), new RegExp(old));
    assert.equal(count(old), 1);
  });

  test('L2 a forged state, a refused code or an unverified address signs nobody in', { skip }, async () => {
    const forged = await new Client().req('/auth/google/callback?state=x&code=y');
    assert.equal(forged.headers.get('location'), '/login?error=google');
    assert.equal((await withGoogle(address('no'), { email_verified: false })).to, '/login?error=google');
    assert.equal((await withGoogle(address('no'), { aud: 'someone-else' })).to, '/login?error=google');
    const c = new Client();
    const state = new URL((await c.req('/auth/google')).headers.get('location')!).searchParams.get('state');
    assert.equal((await c.req(`/auth/google/callback?state=${state}&code=bad`)).headers.get('location'), '/login?error=google');
  });

  test('L3 the Google button is replaced by a hint inside chat apps', { skip }, async () => {
    const page = await (await new Client().req('/login', { headers: { 'user-agent': 'Mozilla/5.0 Zalo iOS' } })).text();
    assert.ok(!page.includes('href="/auth/google"'));
    assert.match(page, /role="note"/);
  });

  test('L4 no password logs in or signs up', { skip }, async () => {
    assert.ok(!(await new Client().text('/login')).includes('name="password"'));
    const c = new Client(old);
    assert.equal((await c.login()).status, 200);
    assert.equal(location(await c.req('/')), '/login');
    const email = address('form');
    for (const init of [{}, { form: { name: 'F', email, password: 'pass-word-123', consent: 'on' } }])
      assert.equal(location(await new Client().req('/signup', init)), '/login');
    assert.equal(count(email), 0);
  });

  test('L5 there is no password reset either', { skip }, async () => {
    const id = sql(`SELECT id FROM users WHERE email = '${old}'`)[0].id;
    const before = hashOf(old);
    assert.ok(!(await admin.text(`/admin/students/${id}`)).includes('value="reset"'));
    await admin.req(`/admin/students/${id}`, { form: { action: 'reset' } });
    assert.equal(hashOf(old), before);
  });

  test('R2 an account is created only while registration is open', { skip }, async () => {
    const email = address('new');
    await admin.req('/admin', { form: { registration: 'closed' } });
    try {
      assert.equal((await withGoogle(email)).to, '/login?error=closed');
      assert.equal(count(email), 0);
      assert.equal((await withGoogle(old)).to, '/', 'existing students still get in');
    } finally {
      await admin.req('/admin', { form: { registration: 'open' } });
    }
    assert.equal((await withGoogle(email)).to, '/');
    assert.equal(count(email), 1);
  });

  after(() => {
    google.close();
    if (!skip) sql(`DELETE FROM users WHERE email LIKE '%.${RUN}.g@gmail.com'`);
  });
});
