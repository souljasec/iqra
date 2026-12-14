// This device's own settings. Private mode may refuse them; everything then just starts as usual.
import { brand } from '../brand/brand';

export function recall(key: string): string | null {
  try {
    return localStorage.getItem(`${brand.storagePrefix}.${key}`);
  } catch {
    return null;
  }
}

export function remember(key: string, value: string | number) {
  try {
    localStorage.setItem(`${brand.storagePrefix}.${key}`, String(value));
  } catch {}
}
