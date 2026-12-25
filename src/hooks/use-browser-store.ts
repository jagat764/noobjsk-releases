import { useCallback, useMemo } from 'react';

import { usePersistentState } from '@/hooks/use-persistent-state';
import { DEFAULT_SETTINGS, HOME_URL, type Bookmark, type HistoryEntry, type Settings, type Tab } from '@/lib/types';

/**
 * The browser's state, kept on the phone.
 *
 * Tabs, bookmarks, history and settings each live under their own storage key, so a
 * screen that only shows bookmarks does not re-render when a tab navigates. The active
 * tab id is stored too, so reopening the app returns you to the tab you were on.
 */

function newTab(url = ''): Tab {
  return {
    id: `t${Date.now().toString(36)}${Math.random().toString(36).slice(2, 7)}`,
    url,
    title: url ? '' : 'New tab',
    draft: url,
    createdAt: Date.now(),
  };
}

export function useBrowserStore() {
  const [tabs, setTabs, tabsStatus] = usePersistentState<Tab[]>('tabs', [newTab(HOME_URL)]);
  const [activeId, setActiveId, activeStatus] = usePersistentState<string>('activeTab', '');
  const [bookmarks, setBookmarks, bookmarksStatus] = usePersistentState<Bookmark[]>('bookmarks', []);
  const [history, setHistory, historyStatus] = usePersistentState<HistoryEntry[]>('history', []);
  const [settings, setSettings, settingsStatus] = usePersistentState<Settings>('settings', DEFAULT_SETTINGS);

  // The stored active id can point at a tab that was closed on another screen, or be
  // empty on first run: fall back to the first tab rather than showing nothing.
  const activeTab = useMemo(() => {
    const found = tabs.find((t) => t.id === activeId);
    return found ?? tabs[0] ?? null;
  }, [activeId, tabs]);

  const status =
    tabsStatus === 'error' ||
    activeStatus === 'error' ||
    bookmarksStatus === 'error' ||
    historyStatus === 'error' ||
    settingsStatus === 'error'
      ? 'error'
      : tabsStatus === 'loading' || activeStatus === 'loading'
        ? 'loading'
        : 'ready';

  const openTab = useCallback(
    (url = '') => {
      const tab = newTab(url);
      setTabs((prev) => [...prev, tab]);
      setActiveId(tab.id);
      return tab.id;
    },
    [setActiveId, setTabs],
  );

  const closeTab = useCallback(
    (id: string) => {
      setTabs((prev) => {
        const next = prev.filter((t) => t.id !== id);
        // Never leave the browser with zero tabs.
        if (next.length === 0) {
          const fresh = newTab(HOME_URL);
          setActiveId(fresh.id);
          return [fresh];
        }
        if (id === activeId) {
          const index = prev.findIndex((t) => t.id === id);
          const neighbour = next[Math.min(index, next.length - 1)];
          setActiveId(neighbour.id);
        }
        return next;
      });
    },
    [activeId, setActiveId, setTabs],
  );

  const selectTab = useCallback((id: string) => setActiveId(id), [setActiveId]);

  /** Commit a navigation: update the tab's url/title and record history. */
  const navigate = useCallback(
    (id: string, url: string, title?: string) => {
      setTabs((prev) =>
        prev.map((t) => (t.id === id ? { ...t, url, draft: url, title: title ?? t.title } : t)),
      );
      setHistory((prev) => {
        const entry: HistoryEntry = {
          id: `h${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`,
          url,
          title: title ?? '',
          visitedAt: Date.now(),
        };
        // Collapse an immediate repeat of the same URL, and cap the list.
        const deduped = prev.filter((h) => h.url !== url || Date.now() - h.visitedAt > 60_000);
        return [entry, ...deduped].slice(0, 500);
      });
    },
    [setHistory, setTabs],
  );

  /** Update the address bar text without navigating. */
  const setDraft = useCallback(
    (id: string, draft: string) => {
      setTabs((prev) => prev.map((t) => (t.id === id ? { ...t, draft } : t)));
    },
    [setTabs],
  );

  const setTitle = useCallback(
    (id: string, title: string) => {
      setTabs((prev) => prev.map((t) => (t.id === id ? { ...t, title } : t)));
    },
    [setTabs],
  );

  const isBookmarked = useCallback(
    (url: string) => bookmarks.some((b) => b.url === url),
    [bookmarks],
  );

  const toggleBookmark = useCallback(
    (url: string, title: string) => {
      setBookmarks((prev) => {
        if (prev.some((b) => b.url === url)) return prev.filter((b) => b.url !== url);
        return [
          {
            id: `b${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`,
            url,
            title: title || url,
            createdAt: Date.now(),
          },
          ...prev,
        ];
      });
    },
    [setBookmarks],
  );

  const removeBookmark = useCallback(
    (id: string) => setBookmarks((prev) => prev.filter((b) => b.id !== id)),
    [setBookmarks],
  );

  const clearHistory = useCallback(() => setHistory([]), [setHistory]);

  const removeHistoryEntry = useCallback(
    (id: string) => setHistory((prev) => prev.filter((h) => h.id !== id)),
    [setHistory],
  );

  const updateSettings = useCallback(
    (patch: Partial<Settings>) => setSettings((prev) => ({ ...prev, ...patch })),
    [setSettings],
  );

  return {
    status,
    tabs,
    activeTab,
    activeId: activeTab?.id ?? '',
    bookmarks,
    history,
    settings,
    openTab,
    closeTab,
    selectTab,
    navigate,
    setDraft,
    setTitle,
    isBookmarked,
    toggleBookmark,
    removeBookmark,
    clearHistory,
    removeHistoryEntry,
    updateSettings,
  };
}
