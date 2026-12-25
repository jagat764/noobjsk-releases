import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useCallback, useMemo, useRef, useState } from 'react';
import {
  ActivityIndicator,
  Linking,
  Modal,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { WebView } from 'react-native-webview';

import { FadeIn, PressableScale, ProgressBar } from '@/components/motion';
import { Button, ConfirmDialog, EmptyState } from '@/components/ui';
import { radius, shadow, spacing, useColors } from '@/constants/theme';
import { useBrowserStore } from '@/hooks/use-browser-store';
import { usePersistentState } from '@/hooks/use-persistent-state';
import { locationHelperScript } from '@/lib/location';
import { tapFeedback, writeClipboard } from '@/lib/permissions';
import { DEFAULT_SETTINGS, HOME_URL, type DownloadItem } from '@/lib/types';
import {
  colorForHost,
  filenameFrom,
  formatBytes,
  hostOf,
  initialsFor,
  labelFor,
  timeAgo,
  toUrl,
} from '@/lib/url';

type NavState = {
  canGoBack: boolean;
  canGoForward: boolean;
  loading: boolean;
  progress: number;
  error: string | null;
};

const EMPTY_NAV: NavState = {
  canGoBack: false,
  canGoForward: false,
  loading: false,
  progress: 0,
  error: null,
};

const DESKTOP_UA =
  'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36 NoobJSK/1.0';

/** Hides the most common ad slots. Cheap, and it never breaks a page's layout. */
const AD_BLOCK_CSS = `
  [id^="google_ads"], [id^="div-gpt-ad"], [class*="ad-slot"], [class*="advert"],
  [data-ad-slot], ins.adsbygoogle, iframe[src*="doubleclick.net"],
  iframe[src*="googlesyndication"], .adsbygoogle { display: none !important; }
`;

export default function BrowserScreen() {
  const colors = useColors();
  const store = useBrowserStore();
  const [downloads, setDownloads] = usePersistentState<DownloadItem[]>('downloads', []);

  const webviews = useRef<Record<string, WebView | null>>({});
  const [nav, setNav] = useState<Record<string, NavState>>({});
  const [focused, setFocused] = useState(false);
  const [tabsOpen, setTabsOpen] = useState(false);
  const [menuOpen, setMenuOpen] = useState(false);
  const [downloadsOpen, setDownloadsOpen] = useState(false);
  const [confirmClear, setConfirmClear] = useState(false);
  const [toast, setToast] = useState<string | null>(null);

  const settings = store.settings ?? DEFAULT_SETTINGS;
  const active = store.activeTab;
  const activeNav = (active && nav[active.id]) || EMPTY_NAV;

  const flash = useCallback((message: string) => {
    setToast(message);
    setTimeout(() => setToast(null), 1800);
  }, []);

  const go = useCallback(
    (input: string) => {
      if (!active) return;
      const url = toUrl(input, settings.searchEngine);
      if (!url) {
        flash('That does not look like a web address');
        return;
      }
      store.navigate(active.id, url);
      setFocused(false);
    },
    [active, flash, settings.searchEngine, store],
  );

  const onNavChange = useCallback(
    (
      id: string,
      state: { url: string; title: string; canGoBack: boolean; canGoForward: boolean; loading: boolean },
    ) => {
      setNav((prev) => ({
        ...prev,
        [id]: {
          ...(prev[id] ?? EMPTY_NAV),
          canGoBack: state.canGoBack,
          canGoForward: state.canGoForward,
          loading: state.loading,
          error: null,
        },
      }));
      if (state.url && state.url !== 'about:blank') {
        store.navigate(id, state.url, state.title || undefined);
      }
    },
    [store],
  );

  const onProgress = useCallback((id: string, progress: number) => {
    setNav((prev) => ({
      ...prev,
      [id]: { ...(prev[id] ?? EMPTY_NAV), progress, loading: progress < 1 },
    }));
  }, []);

  const onError = useCallback((id: string, description: string) => {
    setNav((prev) => ({
      ...prev,
      [id]: { ...(prev[id] ?? EMPTY_NAV), loading: false, error: description },
    }));
  }, []);

  const reload = useCallback(() => {
    if (!active) return;
    setNav((prev) => ({ ...prev, [active.id]: { ...(prev[active.id] ?? EMPTY_NAV), error: null } }));
    webviews.current[active.id]?.reload();
  }, [active]);

  const openNewTab = useCallback(() => {
    store.openTab(HOME_URL);
    setTabsOpen(false);
    tapFeedback(settings.haptics);
  }, [settings.haptics, store]);

  const sharePage = useCallback(async () => {
    if (!active?.url) return;
    const ok = await writeClipboard(active.url);
    flash(ok ? 'Link copied' : 'Could not copy the link');
    setMenuOpen(false);
  }, [active, flash]);

  const onDownload = useCallback(
    (url: string) => {
      const item: DownloadItem = {
        id: `d${Date.now().toString(36)}`,
        url,
        filename: filenameFrom(url),
        mimeType: 'application/octet-stream',
        bytes: 0,
        startedAt: Date.now(),
        status: 'running',
      };
      setDownloads((prev) => [item, ...prev].slice(0, 100));
      flash('Download started');
      // Hand the file to the system downloader, which owns the actual transfer.
      Linking.openURL(url).catch(() => {
        setDownloads((prev) =>
          prev.map((d) => (d.id === item.id ? { ...d, status: 'failed' as const } : d)),
        );
      });
    },
    [flash, setDownloads],
  );

  const tabCount = store.tabs.length;

  const header = useMemo(
    () => (
      <View style={[styles.header, { borderBottomColor: colors.border }]}>
        <View style={styles.addressRow}>
          <PressableScale
            accessibilityLabel="Open tabs"
            onPress={() => setTabsOpen(true)}
            style={[styles.tabPill, { backgroundColor: colors.cardAlt, borderColor: colors.border }]}>
            <Text style={[styles.tabPillText, { color: colors.text }]}>{tabCount}</Text>
            <Ionicons name="copy-outline" size={15} color={colors.muted} />
          </PressableScale>

          <View
            style={[
              styles.addressBar,
              {
                backgroundColor: colors.card,
                borderColor: focused ? colors.primary : colors.border,
              },
            ]}>
            <Ionicons
              name={active?.url?.startsWith('https://') ? 'lock-closed' : 'globe-outline'}
              size={14}
              color={active?.url?.startsWith('https://') ? colors.success : colors.muted}
            />
            <TextInput
              value={active?.draft ?? ''}
              onChangeText={(text) => active && store.setDraft(active.id, text)}
              onFocus={() => setFocused(true)}
              onBlur={() => setFocused(false)}
              onSubmitEditing={() => go(active?.draft ?? '')}
              placeholder="Search or enter address"
              placeholderTextColor={colors.muted}
              autoCapitalize="none"
              autoCorrect={false}
              keyboardType="url"
              returnKeyType="go"
              selectTextOnFocus
              style={[styles.addressInput, { color: colors.text }]}
            />
            {activeNav.loading ? (
              <ActivityIndicator size="small" color={colors.primary} />
            ) : (
              <Pressable onPress={reload} hitSlop={10} accessibilityLabel="Reload page">
                <Ionicons name="refresh" size={17} color={colors.muted} />
              </Pressable>
            )}
          </View>

          <PressableScale
            accessibilityLabel="Menu"
            onPress={() => setMenuOpen(true)}
            style={styles.iconButton}>
            <Ionicons name="ellipsis-vertical" size={19} color={colors.text} />
          </PressableScale>
        </View>

        <View style={styles.progressTrack}>
          {activeNav.loading ? <ProgressBar value={activeNav.progress} height={2} /> : null}
        </View>
      </View>
    ),
    [active, activeNav.loading, activeNav.progress, colors, focused, go, reload, store, tabCount],
  );

  if (store.status === 'loading') {
    return (
      <SafeAreaView style={[styles.root, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <ActivityIndicator color={colors.primary} />
        </View>
      </SafeAreaView>
    );
  }

  if (store.status === 'error') {
    return (
      <SafeAreaView style={[styles.root, { backgroundColor: colors.background }]}>
        <EmptyState
          icon="warning-outline"
          title="Could not read your saved data"
          message="NoobJSK will not overwrite it. Restart the app to try again."
        />
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView
      style={[styles.root, { backgroundColor: colors.background }]}
      edges={['top', 'left', 'right']}>
      {header}

      <View style={styles.viewport}>
        {store.tabs.map((tab) => {
          const isActive = tab.id === active?.id;
          const state = nav[tab.id] ?? EMPTY_NAV;
          return (
            <View
              key={tab.id}
              style={[StyleSheet.absoluteFill, { opacity: isActive ? 1 : 0 }]}
              pointerEvents={isActive ? 'auto' : 'none'}>
              {tab.url ? (
                <WebView
                  ref={(ref) => {
                    webviews.current[tab.id] = ref;
                  }}
                  source={{ uri: tab.url }}
                  originWhitelist={['http://*', 'https://*']}
                  javaScriptEnabled={settings.javaScript}
                  geolocationEnabled={settings.locationEnabled}
                  domStorageEnabled
                  setSupportMultipleWindows
                  onOpenWindow={({ nativeEvent }) => {
                    if (nativeEvent.targetUrl) store.openTab(nativeEvent.targetUrl);
                  }}
                  onNavigationStateChange={(s) => onNavChange(tab.id, s)}
                  onLoadProgress={({ nativeEvent }) => onProgress(tab.id, nativeEvent.progress)}
                  onError={({ nativeEvent }) => onError(tab.id, nativeEvent.description)}
                  onHttpError={({ nativeEvent }) =>
                    onError(tab.id, `The site answered ${nativeEvent.statusCode}`)
                  }
                  onFileDownload={({ nativeEvent }) => onDownload(nativeEvent.downloadUrl)}
                  onShouldStartLoadWithRequest={(request) => {
                    if (/^(https?|about):/i.test(request.url)) return true;
                    Linking.openURL(request.url).catch(() => undefined);
                    return false;
                  }}
                  userAgent={settings.desktopMode ? DESKTOP_UA : undefined}
                  injectedJavaScript={[
                    settings.blockAds
                      ? `(function(){var s=document.createElement('style');s.textContent=${JSON.stringify(
                          AD_BLOCK_CSS,
                        )};document.documentElement.appendChild(s);})();true;`
                      : '',
                    locationHelperScript(settings.locationEnabled),
                  ]
                    .filter(Boolean)
                    .join('\n')}
                  style={{ backgroundColor: colors.background }}
                />
              ) : (
                <View style={styles.center}>
                  <EmptyState
                    icon="compass-outline"
                    title="Where to?"
                    message="Type an address above, or open a bookmark."
                    actionTitle="Open bookmarks"
                    onAction={() => router.push('/bookmarks')}
                  />
                </View>
              )}

              {state.error ? (
                <View style={[styles.errorOverlay, { backgroundColor: colors.background }]}>
                  <EmptyState
                    icon="cloud-offline-outline"
                    title="This page did not load"
                    message={state.error}
                    actionTitle="Try again"
                    onAction={reload}
                  />
                </View>
              ) : null}
            </View>
          );
        })}
      </View>

      <View style={[styles.toolbar, { backgroundColor: colors.card, borderTopColor: colors.border }]}>
        <ToolButton
          icon="chevron-back"
          label="Back"
          disabled={!activeNav.canGoBack}
          onPress={() => active && webviews.current[active.id]?.goBack()}
        />
        <ToolButton
          icon="chevron-forward"
          label="Forward"
          disabled={!activeNav.canGoForward}
          onPress={() => active && webviews.current[active.id]?.goForward()}
        />
        <ToolButton
          icon="home-outline"
          label="Home"
          onPress={() => active && store.navigate(active.id, HOME_URL)}
        />
        <ToolButton icon="scan-outline" label="Scan QR code" onPress={() => router.push('/scan')} />
        <ToolButton
          icon={active && store.isBookmarked(active.url) ? 'star' : 'star-outline'}
          label="Bookmark"
          onPress={() => {
            if (!active?.url) return;
            const wasSaved = store.isBookmarked(active.url);
            store.toggleBookmark(active.url, active.title || labelFor(active.url));
            tapFeedback(settings.haptics);
            flash(wasSaved ? 'Bookmark removed' : 'Bookmarked');
          }}
        />
        <ToolButton icon="add" label="New tab" onPress={openNewTab} />
      </View>

      {toast ? (
        <FadeIn offset={8} style={styles.toastWrap}>
          <View style={[styles.toast, { backgroundColor: colors.text }]}>
            <Text style={[styles.toastText, { color: colors.background }]}>{toast}</Text>
          </View>
        </FadeIn>
      ) : null}

      {/* Tabs sheet */}
      <Modal
        visible={tabsOpen}
        transparent
        animationType="slide"
        onRequestClose={() => setTabsOpen(false)}>
        <Pressable style={styles.backdrop} onPress={() => setTabsOpen(false)}>
          <Pressable
            style={[styles.sheet, { backgroundColor: colors.background }]}
            onPress={() => undefined}>
            <View style={styles.sheetHandle} />
            <View style={styles.sheetHeader}>
              <Text style={[styles.sheetTitle, { color: colors.text }]}>Tabs</Text>
              <Button title="New tab" icon="add" onPress={openNewTab} />
            </View>
            <ScrollView contentContainerStyle={styles.tabList}>
              {store.tabs.map((tab, index) => {
                const host = tab.url ? hostOf(tab.url) : 'New tab';
                return (
                  <FadeIn key={tab.id} delay={index * 40}>
                    <PressableScale
                      onPress={() => {
                        store.selectTab(tab.id);
                        setTabsOpen(false);
                      }}
                      style={[
                        styles.tabCard,
                        {
                          backgroundColor: colors.card,
                          borderColor: tab.id === active?.id ? colors.primary : colors.border,
                        },
                      ]}>
                      <View style={[styles.siteChip, { backgroundColor: colorForHost(host) }]}>
                        <Text style={styles.siteChipText}>{initialsFor(host)}</Text>
                      </View>
                      <View style={styles.tabText}>
                        <Text numberOfLines={1} style={[styles.tabTitle, { color: colors.text }]}>
                          {tab.title || host}
                        </Text>
                        <Text numberOfLines={1} style={[styles.tabUrl, { color: colors.muted }]}>
                          {tab.url || 'Blank tab'}
                        </Text>
                      </View>
                      <Pressable
                        hitSlop={12}
                        accessibilityLabel="Close tab"
                        onPress={() => store.closeTab(tab.id)}>
                        <Ionicons name="close" size={18} color={colors.muted} />
                      </Pressable>
                    </PressableScale>
                  </FadeIn>
                );
              })}
            </ScrollView>
          </Pressable>
        </Pressable>
      </Modal>

      {/* Menu sheet */}
      <Modal
        visible={menuOpen}
        transparent
        animationType="fade"
        onRequestClose={() => setMenuOpen(false)}>
        <Pressable style={styles.backdrop} onPress={() => setMenuOpen(false)}>
          <Pressable
            style={[styles.sheet, { backgroundColor: colors.background }]}
            onPress={() => undefined}>
            <View style={styles.sheetHandle} />
            <Text style={[styles.sheetTitle, { color: colors.text }]}>Menu</Text>
            <View style={styles.menuList}>
              <MenuRow
                icon="bookmark-outline"
                label="Bookmarks"
                onPress={() => {
                  setMenuOpen(false);
                  router.push('/bookmarks');
                }}
              />
              <MenuRow
                icon="time-outline"
                label="History"
                onPress={() => {
                  setMenuOpen(false);
                  router.push('/history');
                }}
              />
              <MenuRow
                icon="download-outline"
                label="Downloads"
                onPress={() => {
                  setMenuOpen(false);
                  setDownloadsOpen(true);
                }}
              />
              <MenuRow icon="share-outline" label="Copy page link" onPress={sharePage} />
              <MenuRow
                icon="desktop-outline"
                label={settings.desktopMode ? 'Desktop site: on' : 'Desktop site: off'}
                onPress={() => {
                  store.updateSettings({ desktopMode: !settings.desktopMode });
                  setMenuOpen(false);
                  flash(settings.desktopMode ? 'Desktop site off' : 'Desktop site on');
                }}
              />
              <MenuRow
                icon="settings-outline"
                label="Settings"
                onPress={() => {
                  setMenuOpen(false);
                  router.push('/settings');
                }}
              />
              <MenuRow
                icon="information-circle-outline"
                label="About NoobJSK"
                onPress={() => {
                  setMenuOpen(false);
                  router.push('/about');
                }}
              />
            </View>
          </Pressable>
        </Pressable>
      </Modal>

      {/* Downloads sheet */}
      <Modal
        visible={downloadsOpen}
        transparent
        animationType="slide"
        onRequestClose={() => setDownloadsOpen(false)}>
        <Pressable style={styles.backdrop} onPress={() => setDownloadsOpen(false)}>
          <Pressable
            style={[styles.sheet, { backgroundColor: colors.background }]}
            onPress={() => undefined}>
            <View style={styles.sheetHandle} />
            <View style={styles.sheetHeader}>
              <Text style={[styles.sheetTitle, { color: colors.text }]}>Downloads</Text>
              {downloads.length > 0 ? (
                <Button title="Clear" variant="secondary" onPress={() => setConfirmClear(true)} />
              ) : null}
            </View>
            <ScrollView contentContainerStyle={styles.tabList}>
              {downloads.length === 0 ? (
                <EmptyState
                  icon="download-outline"
                  title="No downloads yet"
                  message="Files you download from a page show up here."
                />
              ) : (
                downloads.map((item, index) => (
                  <FadeIn key={item.id} delay={index * 40}>
                    <View
                      style={[
                        styles.tabCard,
                        { backgroundColor: colors.card, borderColor: colors.border },
                      ]}>
                      <View style={[styles.siteChip, { backgroundColor: colors.primarySoft }]}>
                        <Ionicons name="document-outline" size={18} color={colors.primary} />
                      </View>
                      <View style={styles.tabText}>
                        <Text numberOfLines={1} style={[styles.tabTitle, { color: colors.text }]}>
                          {item.filename}
                        </Text>
                        <Text style={[styles.tabUrl, { color: colors.muted }]}>
                          {item.status === 'failed'
                            ? 'Failed'
                            : `${formatBytes(item.bytes)} · ${timeAgo(item.startedAt)}`}
                        </Text>
                      </View>
                    </View>
                  </FadeIn>
                ))
              )}
            </ScrollView>
          </Pressable>
        </Pressable>
      </Modal>

      <ConfirmDialog
        visible={confirmClear}
        title="Clear download list?"
        message="This only clears the list. Files already saved on your phone stay where they are."
        confirmTitle="Clear"
        cancelTitle="Cancel"
        destructive
        onCancel={() => setConfirmClear(false)}
        onConfirm={() => {
          setDownloads([]);
          setConfirmClear(false);
        }}
      />
    </SafeAreaView>
  );
}

function ToolButton({
  icon,
  label,
  onPress,
  disabled,
}: {
  icon: React.ComponentProps<typeof Ionicons>['name'];
  label: string;
  onPress: () => void;
  disabled?: boolean;
}) {
  const colors = useColors();
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={label}
      accessibilityState={{ disabled: !!disabled }}
      disabled={disabled}
      onPress={onPress}
      hitSlop={8}
      style={({ pressed }) => [styles.toolButton, pressed && { opacity: 0.5 }]}>
      <Ionicons name={icon} size={22} color={disabled ? colors.border : colors.text} />
    </Pressable>
  );
}

function MenuRow({
  icon,
  label,
  onPress,
}: {
  icon: React.ComponentProps<typeof Ionicons>['name'];
  label: string;
  onPress: () => void;
}) {
  const colors = useColors();
  return (
    <Pressable
      accessibilityRole="button"
      onPress={onPress}
      style={({ pressed }) => [
        styles.menuRow,
        { borderBottomColor: colors.border },
        pressed && { backgroundColor: colors.cardAlt },
      ]}>
      <Ionicons name={icon} size={20} color={colors.primary} />
      <Text style={[styles.menuLabel, { color: colors.text }]}>{label}</Text>
      <Ionicons name="chevron-forward" size={16} color={colors.muted} />
    </Pressable>
  );
}

const styles = StyleSheet.create({
  root: { flex: 1 },
  center: { flex: 1, alignItems: 'center', justifyContent: 'center' },
  header: {
    paddingHorizontal: spacing.sm,
    paddingTop: spacing.xs,
    borderBottomWidth: StyleSheet.hairlineWidth,
  },
  addressRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.sm },
  tabPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 3,
    paddingHorizontal: spacing.sm,
    height: 34,
    borderRadius: radius.sm,
    borderWidth: StyleSheet.hairlineWidth,
  },
  tabPillText: { fontSize: 13, fontWeight: '700' },
  addressBar: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.sm,
    height: 40,
    borderRadius: radius.pill,
    borderWidth: 1.5,
    paddingHorizontal: spacing.md,
  },
  addressInput: { flex: 1, fontSize: 15, paddingVertical: 0 },
  iconButton: { width: 34, height: 34, alignItems: 'center', justifyContent: 'center' },
  progressTrack: { height: 2, marginTop: 2 },
  viewport: { flex: 1 },
  errorOverlay: { ...StyleSheet.absoluteFill },
  toolbar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-around',
    paddingVertical: spacing.sm,
    borderTopWidth: StyleSheet.hairlineWidth,
  },
  toolButton: { width: 48, height: 40, alignItems: 'center', justifyContent: 'center' },
  toastWrap: { position: 'absolute', left: 0, right: 0, bottom: 84, alignItems: 'center' },
  toast: { paddingHorizontal: spacing.md, paddingVertical: spacing.sm, borderRadius: radius.pill },
  toastText: { fontSize: 13, fontWeight: '600' },
  backdrop: { flex: 1, backgroundColor: 'rgba(0,0,0,0.45)', justifyContent: 'flex-end' },
  sheet: {
    maxHeight: '78%',
    borderTopLeftRadius: radius.xl,
    borderTopRightRadius: radius.xl,
    padding: spacing.md,
    gap: spacing.sm,
    ...shadow.card,
  },
  sheetHandle: {
    alignSelf: 'center',
    width: 40,
    height: 4,
    borderRadius: 2,
    backgroundColor: 'rgba(128,128,128,0.4)',
    marginBottom: spacing.xs,
  },
  sheetHeader: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  sheetTitle: { fontSize: 20, fontWeight: '800' },
  tabList: { gap: spacing.sm, paddingBottom: spacing.lg },
  tabCard: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    padding: spacing.md,
    borderRadius: radius.md,
    borderWidth: 1.5,
  },
  siteChip: {
    width: 36,
    height: 36,
    borderRadius: radius.sm,
    alignItems: 'center',
    justifyContent: 'center',
  },
  siteChipText: { color: '#FFFFFF', fontSize: 13, fontWeight: '800' },
  tabText: { flex: 1, gap: 2 },
  tabTitle: { fontSize: 15, fontWeight: '600' },
  tabUrl: { fontSize: 12 },
  menuList: { gap: 0 },
  menuRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    paddingVertical: spacing.md,
    borderBottomWidth: StyleSheet.hairlineWidth,
  },
  menuLabel: { flex: 1, fontSize: 16 },
});
