// Line icons (24×24, stroke = currentColor). Drawn for this app; used inline so they inherit colour.
export const ICONS = {
  book: '<path d="M4 5.5A2.5 2.5 0 0 1 6.5 3H20v15H6.5A2.5 2.5 0 0 0 4 20.5z"/><path d="M4 20.5A2.5 2.5 0 0 0 6.5 23H20v-5"/><path d="M8 7h8M8 11h6"/>',
  bookmark: '<path d="M6 3h12v18l-6-4.5L6 21z"/>',
  school: '<path d="M3 9.5 12 4l9 5.5-9 5.5z"/><path d="M7 12v5c1.5 1.5 3.2 2 5 2s3.5-.5 5-2v-5"/><path d="M21 9.5V15"/>',
  settings: '<path d="M4 7h10M18 7h2M4 17h4M12 17h8"/><circle cx="16" cy="7" r="2"/><circle cx="10" cy="17" r="2"/>',
  speaker: '<path d="M4 9.5h3.5L12 5.5v13l-4.5-4H4z"/><path d="M15.5 9a4 4 0 0 1 0 6M18 6.5a7.5 7.5 0 0 1 0 11"/>',
  mic: '<rect x="9" y="3" width="6" height="11" rx="3"/><path d="M5.5 11a6.5 6.5 0 0 0 13 0M12 17.5V21M8.5 21h7"/>',
  stop: '<rect x="6.5" y="6.5" width="11" height="11" rx="2" fill="currentColor"/>',
  plus: '<path d="M12 5v14M5 12h14"/>',
  close: '<path d="M6 6l12 12M18 6 6 18"/>',
  back: '<path d="M15 5l-7 7 7 7"/>',
  check: '<path d="M5 12.5l4.5 4.5L19 7.5"/>',
  refresh: '<path d="M19.5 12a7.5 7.5 0 1 1-2.2-5.3"/><path d="M19.5 4v4h-4"/>',
  flame: '<path d="M12 3c.5 3.5 4.5 5.5 4.5 10a4.5 4.5 0 0 1-9 0c0-2.2 1.2-3.6 2.3-4.6.2 1.5 1 2.6 2 3 0-3.2-.7-5.6.2-8.4z"/>',
  trophy: '<path d="M8 4h8v5a4 4 0 0 1-8 0z"/><path d="M8 6H5a3 3 0 0 0 3 4M16 6h3a3 3 0 0 1-3 4M12 13v4M8.5 20h7M10 17h4v3h-4z"/>',
  edit: '<path d="M4 20h4L19 9l-4-4L4 16z"/><path d="M13.5 6.5l4 4"/>',
  play: '<path d="M8 5.5v13l10.5-6.5z"/>',
  chevron: '<path d="M9.5 6l6 6-6 6"/>',
  chat: '<path d="M4 5h16v11h-8.5L7 20v-4H4z"/><path d="M8 9h8M8 12h5"/>',
  type: '<path d="M3 18 8 6l5 12M4.7 14h6.6"/><circle cx="17.5" cy="15" r="3"/><path d="M20.5 12v6"/>',
  gauge: '<path d="M5.6 18a9 9 0 1 1 12.8 0"/><path d="M12 12l3.5-3.5"/>',
  moon: '<path d="M20 14.5A8.5 8.5 0 0 1 9.5 4a8.5 8.5 0 1 0 10.5 10.5z"/>',
  globe: '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c5 5 5 13 0 18M12 3c-5 5-5 13 0 18"/>',
  phone: '<rect x="7" y="3" width="10" height="18" rx="2"/><path d="M11 18h2"/>',
  info: '<circle cx="12" cy="12" r="9"/><path d="M12 11v5M12 8v.01"/>',
  shield: '<path d="M12 3l7.5 3v5.5c0 4.5-3 7.7-7.5 9.5-4.5-1.8-7.5-5-7.5-9.5V6z"/>',
  exit: '<path d="M10.5 5H17a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2h-6.5M14.5 12H4M7.5 8.5 4 12l3.5 3.5"/>',
  line: '<path d="M4 5.5h16M4 18.5h16" opacity=".4"/><path d="M4 12h16" stroke-width="3"/>',
  meanings: '<path d="M4 6h16M4 11h7M4 16h7"/><circle cx="16.5" cy="14.5" r="3"/><path d="m18.8 16.8 2.2 2.2"/>',
  tag: '<path d="M4 4h8l8 8-7.5 7.5L4 11.5z"/><path d="M8.2 8.2v.01"/>',
  ignore: '<circle cx="12" cy="12" r="8"/><path d="m6.5 6.5 11 11"/>',
  playFill: '<path d="M8 5.5v13l10.5-6.5z" fill="currentColor"/>',
  pauseFill: '<path d="M8.5 6v12M15.5 6v12" stroke-width="4"/>',
  search: '<circle cx="11" cy="11" r="6.5"/><path d="m16 16 4.5 4.5"/>',
  filter: '<path d="M4 7h16M7 12h10M10 17h4"/>',
  logout: '<path d="M10 4H5v16h5M15 8l4 4-4 4M19 12H9.5"/>',
} as const;

export type IconName = keyof typeof ICONS;

export const icon = (name: IconName, size = 22) =>
  `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${ICONS[name]}</svg>`;
