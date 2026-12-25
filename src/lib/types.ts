/** Shared types for NoobJSK. */

export type Tab = {
  id: string;
  /** Last committed URL, or '' for a fresh tab. */
  url: string;
  title: string;
  /** Set while the user is typing in the address bar. */
  draft: string;
  createdAt: number;
};

export type Bookmark = {
  id: string;
  url: string;
  title: string;
  createdAt: number;
};

export type HistoryEntry = {
  id: string;
  url: string;
  title: string;
  visitedAt: number;
};

export type DownloadItem = {
  id: string;
  url: string;
  filename: string;
  mimeType: string;
  bytes: number;
  startedAt: number;
  status: 'running' | 'done' | 'failed';
};

export type Settings = {
  searchEngine: 'duckduckgo' | 'google' | 'bing' | 'brave';
  blockAds: boolean;
  desktopMode: boolean;
  javaScript: boolean;
  darkPages: boolean;
  haptics: boolean;
  /** When false, sites never receive the device position. */
  locationEnabled: boolean;
};

export const DEFAULT_SETTINGS: Settings = {
  searchEngine: 'duckduckgo',
  blockAds: true,
  desktopMode: false,
  javaScript: true,
  darkPages: false,
  haptics: true,
  locationEnabled: true,
};

export const SEARCH_ENGINES: Record<Settings['searchEngine'], { label: string; url: string }> = {
  duckduckgo: { label: 'DuckDuckGo', url: 'https://duckduckgo.com/?q=' },
  google: { label: 'Google', url: 'https://www.google.com/search?q=' },
  bing: { label: 'Bing', url: 'https://www.bing.com/search?q=' },
  brave: { label: 'Brave', url: 'https://search.brave.com/search?q=' },
};

export const HOME_URL = 'https://duckduckgo.com/';
