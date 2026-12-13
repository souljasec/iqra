// One original scene per topic (160×120), drawn for this app and coloured by the palette (the .cv
// classes in app.css). Topics without a scene, and students' own ones, get the open book.
const OWN =
  '<path class="c-pd" d="M0 104h160v16H0z"/><path class="c-w" d="M80 30Q56 16 24 24v72q32-8 56 6 24-14 56-6V24q-32-8-56 6z"/><path class="c-sh" d="M80 30q24-14 56-6v72q-32-8-56 6z"/><path class="c-ln" stroke-width="3" d="M36 42q16-3 32 3M36 56q16-3 32 3M36 70q16-3 32 3M92 45q16-6 32-3M92 59q16-6 32-3"/><path class="c-wm" d="M106 18h12v30l-6-5-6 5z"/>';

const SCENES: Record<string, string> = {
  kids:
    '<circle class="c-gd" cx="130" cy="26" r="13"/><path class="c-pm" d="M0 90Q38 62 82 88T160 78V120H0Z"/><path class="c-p1" d="M0 108Q48 84 98 104T160 98V120H0Z"/><path d="M66 78q-14 10-2 18t-6 17" class="c-ln" stroke-width="2"/><path class="c-wm" d="M68 12 94 42 66 78 46 40Z"/><path class="c-sh" d="M68 12 94 42 66 78Z"/><path d="M68 12 66 78M46 40 94 42" class="c-lw" stroke-width="1.6"/><path class="c-gd" d="m56 92 8 3-6 6zM70 100l-8 3 7 5z"/>',
  world:
    '<circle class="c-p1" cx="78" cy="64" r="44"/><path class="c-gd" d="M50 36c12-9 22-6 24 1s-9 8-7 15-9 12-16 7-9-16-1-23zM84 62c9-6 25-5 30 3s-5 21-14 26-10-5-13-12-11-12-3-17z"/><path class="c-sh" d="M78 20a44 44 0 0 1 0 88 58 58 0 0 0 0-88z"/><path class="c-ln" stroke-width="2" stroke-dasharray="4 5" d="M16 92C40 118 120 108 146 40"/><path class="c-wm" d="m150 22-3 22-8-6-11 1z"/>',
  art:
    '<path class="c-ln" stroke-width="5" d="M58 118 78 12 100 118"/><rect class="c-w" x="36" y="22" width="86" height="66" rx="2"/><path class="c-pm" d="M41 27h76v56H41z"/><circle class="c-gd" cx="96" cy="44" r="10"/><path class="c-p1" d="M41 83V68q18-16 36-3t40-5v23z"/><path class="c-wm" d="m130 98 18-44 6 3-16 44q-6 12-14 10 5-4 6-13z"/><rect class="c-pd" x="32" y="88" width="94" height="6" rx="2"/>',
  sport:
    '<path class="c-p1" d="M0 84h160v36H0z"/><path class="c-lw" stroke-width="2.5" d="M0 98h160M112 84l26 36"/><ellipse class="c-pd" cx="78" cy="103" rx="36" ry="5"/><circle class="c-w" cx="76" cy="62" r="39"/><path class="c-pd" d="m76 44 16 12-6 19H66l-6-19zM76 23l13 4-4 8H67l-4-8zM113 54l1 14-8 2-5-12 5-8zM39 54l-1 14 8 2 5-12-5-8zM53 92l8-5 8 8-3 5q-8-2-13-8zM99 92l-8-5-8 8 3 5q8-2 13-8z"/><path class="c-sh" d="M92 27a39 39 0 0 1-32 70 48 48 0 0 0 32-70z"/>',
  politics:
    '<path class="c-ln" stroke-width="3" d="M80 34V6"/><path class="c-wm" d="M81 7h26l-6 7 6 7H81z"/><path class="c-p1" d="M26 52 80 28l54 24z"/><path class="c-w" d="M34 56h92v38H34z"/><path class="c-pm" d="M34 56h8v38h-8zM55 56h8v38h-8zM76 56h8v38h-8zM97 56h8v38h-8zM118 56h8v38h-8z"/><path class="c-p1" d="M28 94h104v8H28z"/><path class="c-pd" d="M20 102h120v9H20z"/><circle class="c-gd" cx="80" cy="43" r="5"/>',
  travel:
    '<circle class="c-gd" cx="118" cy="34" r="17"/><path class="c-pm" d="M0 88 34 42l20 24 26-42 44 58 14-12 22 22v38H0z"/><path class="c-w" d="m80 24 13 17-8-2-6 7-7-8z"/><path class="c-p1" d="M0 92q44-16 86-2t74-8v38H0z"/><path class="c-w" d="M66 120q4-14 22-18t12-9-14-5q26-2 27 7t-18 14-9 11z"/>',
  'daily life':
    '<rect class="c-w" x="20" y="10" width="62" height="62" rx="3"/><path class="c-pm" d="M25 15h24v24H25zM53 15h24v24H53zM25 43h24v24H25zM53 43h24v24H53z"/><circle class="c-gd" cx="66" cy="27" r="7"/><path class="c-pd" d="M0 96h160v24H0z"/><path class="c-wm" d="M78 58h50v20q0 20-20 20H98Q78 98 78 78z"/><path class="c-sh" d="M112 58h16v20q0 20-20 20 8-16 4-40z"/><path class="c-lnw" stroke-width="6" d="M128 66h6q9 0 9 8t-14 12"/><path class="c-ln" stroke-width="3" d="M92 50q-6-8 0-14t0-14M110 50q-6-8 0-14t0-14"/>',
  jobs:
    '<path class="c-p1" d="M0 100h160v20H0z"/><path class="c-ln" stroke-width="6" d="M60 46V32q0-6 6-6h28q6 0 6 6v14"/><rect class="c-wm" x="26" y="44" width="108" height="62" rx="7"/><path class="c-sh" d="M26 74h108v25q0 7-7 7H33q-7 0-7-7z"/><rect class="c-gd" x="70" y="66" width="20" height="18" rx="3"/><path class="c-ln" stroke-width="2.5" d="M26 74h44M90 74h44"/>',
  science:
    '<g class="c-w"><circle cx="22" cy="24" r="2.4"/><circle cx="138" cy="20" r="3"/><circle cx="146" cy="84" r="2.2"/><circle cx="30" cy="98" r="3"/><circle cx="110" cy="12" r="1.8"/></g><circle class="c-p1" cx="80" cy="60" r="33"/><path class="c-pm" d="M49 50q30 10 63 1l1 9q-30 10-66 1z"/><path class="c-sh" d="M92 29a33 33 0 0 1-29 60 42 42 0 0 0 29-60z"/><path class="c-lg" stroke-width="6" d="M50 73C22 86 14 94 22 97c14 5 96-31 114-57 4-8-8-8-27-2"/>',
  tech:
    '<rect class="c-pd" x="50" y="8" width="60" height="108" rx="9"/><rect class="c-w" x="55" y="17" width="50" height="86" rx="3"/><rect class="c-pm" x="60" y="24" width="30" height="16" rx="6"/><rect class="c-p1" x="70" y="46" width="30" height="16" rx="6"/><rect class="c-pm" x="60" y="68" width="36" height="16" rx="6"/><circle class="c-w" cx="80" cy="109" r="3"/><path class="c-lnw" stroke-width="5" d="M118 44q14 16 0 34M130 34q24 26 0 54"/><path class="c-wm" d="M14 34h26q5 0 5 5v14q0 5-5 5H28l-8 9v-9h-6q-5 0-5-5V39q0-5 5-5z"/>',
  food:
    '<path class="c-pd" d="M0 100h160v20H0z"/><path class="c-lg" stroke-width="4" d="m96 64 44-52M106 66l46-46"/><path class="c-w" d="M30 60q50-22 100 0z"/><path class="c-gd" d="M44 60q6-12 18-4t18-4 20 2 18 6z"/><circle class="c-pm" cx="72" cy="54" r="4"/><path class="c-p1" d="M24 60h112q-4 42-40 44H64Q28 102 24 60z"/><path class="c-sh" d="M104 60h32q-4 42-40 44H84q22-14 20-44z"/><path class="c-ln" stroke-width="3" d="M56 42q-6-8 0-14t0-14M74 40q-6-8 0-14t0-14"/>',
  people:
    '<path class="c-pm" d="M8 120q0-36 30-36t30 36z"/><circle class="c-gd" cx="38" cy="62" r="17"/><path class="c-pd" d="M20 62q0-21 18-21t18 19q-12 1-20-8-5 8-16 10z"/><path class="c-wm" d="M92 120q0-36 30-36t30 36z"/><circle class="c-gd" cx="122" cy="62" r="17"/><path class="c-pd" d="M103 76q-4-36 19-36t19 36l-7-4q4-16-7-18-12 10-17 6 1 6 0 12z"/><path class="c-p1" d="M44 120q0-46 36-46t36 46z"/><circle class="c-w" cx="80" cy="46" r="21"/><path class="c-wm" d="M58 44q-1-24 22-24t22 24q-16 2-24-9-6 8-20 9z"/>',
  legends:
    '<circle class="c-gd" cx="112" cy="34" r="20"/><path class="c-pm" d="M0 78q30-30 58-8t52-6 50 14v42H0z"/><path class="c-p1" d="M0 86h160v34H0z"/><path class="c-w" d="m72 8 6 10v68H66V18z"/><path class="c-sh" d="m72 8 6 10v68h-6z"/><path class="c-wm" d="M52 70h40v7H52zM68 77h8v14h-8z"/><path class="c-lw" stroke-width="2.5" d="M44 94h56M54 102h36M112 100h30M14 106h22"/>',
};

/** Crops, so texts of one topic don't all look the same. */
const CROPS = ['0 0 160 120', '0 0 160 120', '8 6 144 108', '0 6 152 114'];

/** The cover of a text: its topic's scene, varied by the text's id (background, crop, mirrored). */
export function cover(category: string, id: number): string {
  const variant = id % CROPS.length;
  const key = category.trim().toLowerCase();
  const scene = Object.hasOwn(SCENES, key) ? SCENES[key] : OWN;
  const mirror = id % 2 ? ' transform="translate(160 0) scale(-1 1)"' : '';
  return `<svg class="cv b${variant}" viewBox="${CROPS[variant]}" preserveAspectRatio="xMidYMid slice" aria-hidden="true" focusable="false"><g${mirror}>${scene}</g></svg>`;
}
