// Small drawn flags, 30×20 (Windows shows no flag emoji). A language is not a country: each gets the
// flag of the region its voice speaks (src/lib/languages.ts). Arabic, spoken in many countries, gets
// one in the shared Arab colours (the Emirates').
import type { Learn } from './languages.ts';

const across = (a: string, b: string, c: string) =>
  `<path fill="${a}" d="M0 0h30v7H0z"/><path fill="${b}" d="M0 6.67h30v7H0z"/><path fill="${c}" d="M0 13.33h30V20H0z"/>`;
const upright = (a: string, b: string, c: string) => `<path fill="${a}" d="M0 0h10v20H0z"/><path fill="${b}" d="M10 0h10v20H10z"/><path fill="${c}" d="M20 0h10v20H20z"/>`;

export const FLAGS: Record<Learn, string> = {
  en: '<path fill="#fff" d="M0 0h30v20H0z"/><path stroke="#b22234" stroke-width="1.54" d="M0 .77h30M0 3.85h30M0 6.92h30M0 10h30M0 13.08h30M0 16.15h30M0 19.23h30"/><path fill="#3c3b6e" d="M0 0h13v10.77H0z"/><path stroke="#fff" stroke-width="1.2" stroke-linecap="round" stroke-dasharray="0 3" d="M2 2.2h10M3.5 4.3h8M2 6.4h10M3.5 8.5h8"/>',
  vi: '<path fill="#da251d" d="M0 0h30v20H0z"/><path fill="#ff0" d="M15 4l1.35 4.15h4.36l-3.53 2.56 1.35 4.15L15 12.3l-3.53 2.56 1.35-4.15-3.53-2.56h4.36z"/>',
  id: '<path fill="#fff" d="M0 0h30v20H0z"/><path fill="#ce1126" d="M0 0h30v10H0z"/>',
  ar: `${across('#00732f', '#fff', '#000')}<path fill="#e00" d="M0 0h7.5v20H0z"/>`,
  es: '<path fill="#c60b1e" d="M0 0h30v20H0z"/><path fill="#ffc400" d="M0 5h30v10H0z"/>',
  fr: upright('#0055a4', '#fff', '#ef4135'),
  de: across('#000', '#d00', '#ffce00'),
  it: upright('#009246', '#fff', '#ce2b37'),
  pt: '<path fill="#009739" d="M0 0h30v20H0z"/><path fill="#fedd00" d="M15 1.8 27.4 10 15 18.2 2.6 10z"/><circle cx="15" cy="10" r="4.6" fill="#012169"/><path fill="none" stroke="#fff" stroke-width=".9" d="M10.6 9.1a12 12 0 0 1 8.5 2.9"/>',
  tr: '<path fill="#e30a17" d="M0 0h30v20H0z"/><circle cx="10" cy="10" r="5" fill="#fff"/><circle cx="11.25" cy="10" r="4" fill="#e30a17"/><path fill="#fff" d="M13.9 10l4.52-1.47-2.79 3.85V7.62l2.79 3.85z"/>',
  ru: across('#fff', '#0039a6', '#d52b1e'),
  uk: '<path fill="#0057b7" d="M0 0h30v10H0z"/><path fill="#ffd700" d="M0 10h30v10H0z"/>',
};
