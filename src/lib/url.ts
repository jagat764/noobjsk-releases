import { SEARCH_ENGINES, type Settings } from './types';

/**
 * Turns whatever the user typed in the address bar into a URL.
 *
 * - `example.com`            -> https://example.com
 * - `example.com/a b`        -> https://example.com/a%20b
 * - `localhost:3000`         -> plain http on the loopback host
 * - `how tall is everest`    -> the chosen search engine's results page
 * - `javascript:...`         -> rejected (returns null); we never run typed script
 */
export function toUrl(input: string, engine: Settings['searchEngine']): string | null {
  const raw = input.trim();
  if (!raw) return null;

  // Never let a typed string become a script: URL, not code.
  if (/^(javascript|data|file|content|about):/i.test(raw)) return null;

  if (/^https?:\/\//i.test(raw)) return normalize(raw);

  // A bare host with an optional port and path, e.g. "example.com", "10.0.0.2:8080/x".
  const looksLikeHost =
    /^[a-z0-9-]+(\.[a-z0-9-]+)+(:\d{1,5})?([/?#].*)?$/i.test(raw) ||
    /^localhost(:\d{1,5})?([/?#].*)?$/i.test(raw) ||
    /^\d{1,3}(\.\d{1,3}){3}(:\d{1,5})?([/?#].*)?$/.test(raw);

  if (looksLikeHost) {
    const scheme = /^localhost|^\d{1,3}\./.test(raw) ? 'http://' : 'https://';
    return normalize(scheme + raw);
  }

  return SEARCH_ENGINES[engine].url + encodeURIComponent(raw);
}

function normalize(url: string): string | null {
  try {
    const parsed = new URL(url);
    if (parsed.protocol !== 'http:' && parsed.protocol !== 'https:') return null;
    return parsed.toString();
  } catch {
    return null;
  }
}

/** `https://www.example.com/a/b?x=1` -> `example.com` */
export function hostOf(url: string): string {
  try {
    return new URL(url).hostname.replace(/^www\./, '');
  } catch {
    return url;
  }
}

/** A short, human label for a URL, used when the page gives us no title. */
export function labelFor(url: string): string {
  try {
    const parsed = new URL(url);
    const path = parsed.pathname === '/' ? '' : parsed.pathname;
    return hostOf(url) + path;
  } catch {
    return url;
  }
}

/** A stable colour per host, so each site's chip looks the same every time. */
export function colorForHost(host: string): string {
  const hues = [258, 190, 330, 20, 150, 280, 45, 210];
  let sum = 0;
  for (let i = 0; i < host.length; i += 1) sum = (sum + host.charCodeAt(i) * (i + 1)) % 9973;
  return `hsl(${hues[sum % hues.length]}, 62%, 52%)`;
}

/** First letter(s) for a site chip. */
export function initialsFor(host: string): string {
  const clean = host.replace(/^www\./, '');
  const parts = clean.split('.').filter(Boolean);
  if (parts.length === 0) return '?';
  return parts[0].slice(0, 2).toUpperCase();
}

/** `1234567` -> `1.2 MB` */
export function formatBytes(bytes: number): string {
  if (!bytes || bytes < 0) return '—';
  const units = ['B', 'KB', 'MB', 'GB'];
  let value = bytes;
  let unit = 0;
  while (value >= 1024 && unit < units.length - 1) {
    value /= 1024;
    unit += 1;
  }
  return `${value >= 10 || unit === 0 ? Math.round(value) : value.toFixed(1)} ${units[unit]}`;
}

/** "just now", "4m ago", "3d ago", or a date for anything older than a week. */
export function timeAgo(timestamp: number): string {
  const diff = Date.now() - timestamp;
  const mins = Math.floor(diff / 60000);
  if (mins < 1) return 'just now';
  if (mins < 60) return `${mins}m ago`;
  const hours = Math.floor(mins / 60);
  if (hours < 24) return `${hours}h ago`;
  const days = Math.floor(hours / 24);
  if (days < 7) return `${days}d ago`;
  return new Date(timestamp).toLocaleDateString();
}

/** A filename from a URL, for downloads. */
export function filenameFrom(url: string, fallback = 'download'): string {
  try {
    const last = new URL(url).pathname.split('/').filter(Boolean).pop();
    if (!last) return fallback;
    return decodeURIComponent(last).slice(0, 120);
  } catch {
    return fallback;
  }
}
