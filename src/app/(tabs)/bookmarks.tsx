import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useMemo, useState } from 'react';
import { ActivityIndicator, FlatList, StyleSheet, Text, View } from 'react-native';

import { FadeIn, PressableScale } from '@/components/motion';
import { Screen } from '@/components/screen';
import { Button, ConfirmDialog, EmptyState, TextField } from '@/components/ui';
import { radius, spacing, useColors } from '@/constants/theme';
import { useBrowserStore } from '@/hooks/use-browser-store';
import { colorForHost, hostOf, initialsFor, timeAgo, toUrl } from '@/lib/url';

export default function BookmarksScreen() {
  const colors = useColors();
  const store = useBrowserStore();
  const [query, setQuery] = useState('');
  const [pendingDelete, setPendingDelete] = useState<string | null>(null);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return store.bookmarks;
    return store.bookmarks.filter(
      (b) => b.title.toLowerCase().includes(q) || b.url.toLowerCase().includes(q),
    );
  }, [query, store.bookmarks]);

  const open = (url: string) => {
    if (store.activeTab) store.navigate(store.activeTab.id, url);
    router.push('/');
  };

  if (store.status === 'loading') {
    return (
      <Screen>
        <View style={styles.center}>
          <ActivityIndicator color={colors.primary} />
        </View>
      </Screen>
    );
  }

  return (
    <Screen scroll={false}>
      <View style={styles.head}>
        <Text style={[styles.title, { color: colors.text }]}>Saved</Text>
        <Text style={[styles.subtitle, { color: colors.muted }]}>
          {store.bookmarks.length === 0
            ? 'Nothing saved yet'
            : `${store.bookmarks.length} bookmark${store.bookmarks.length === 1 ? '' : 's'}`}
        </Text>
      </View>

      {store.bookmarks.length > 0 ? (
        <TextField
          label="Search bookmarks"
          value={query}
          onChangeText={setQuery}
          placeholder="Filter by name or address"
          autoCapitalize="none"
          autoCorrect={false}
        />
      ) : null}

      <FlatList
        data={filtered}
        keyExtractor={(item) => item.id}
        contentContainerStyle={styles.list}
        keyboardShouldPersistTaps="handled"
        ListEmptyComponent={
          store.bookmarks.length === 0 ? (
            <EmptyState
              icon="bookmark-outline"
              title="No bookmarks yet"
              message="Tap the star in the browser toolbar to save the page you are on."
              actionTitle="Go to the browser"
              onAction={() => router.push('/')}
            />
          ) : (
            <EmptyState
              icon="search-outline"
              title="No matches"
              message="No bookmark matches that search."
              actionTitle="Clear search"
              onAction={() => setQuery('')}
            />
          )
        }
        renderItem={({ item, index }) => {
          const host = hostOf(item.url);
          return (
            <FadeIn delay={Math.min(index, 8) * 45}>
              <PressableScale
                onPress={() => open(item.url)}
                style={[styles.row, { backgroundColor: colors.card, borderColor: colors.border }]}>
                <View style={[styles.chip, { backgroundColor: colorForHost(host) }]}>
                  <Text style={styles.chipText}>{initialsFor(host)}</Text>
                </View>
                <View style={styles.rowText}>
                  <Text numberOfLines={1} style={[styles.rowTitle, { color: colors.text }]}>
                    {item.title}
                  </Text>
                  <Text numberOfLines={1} style={[styles.rowUrl, { color: colors.muted }]}>
                    {host} · saved {timeAgo(item.createdAt)}
                  </Text>
                </View>
                <PressableScale
                  accessibilityLabel={`Remove ${item.title}`}
                  onPress={() => setPendingDelete(item.id)}
                  style={styles.deleteButton}>
                  <Ionicons name="trash-outline" size={18} color={colors.danger} />
                </PressableScale>
              </PressableScale>
            </FadeIn>
          );
        }}
      />

      <ConfirmDialog
        visible={pendingDelete !== null}
        title="Remove bookmark?"
        message="The page stays in your history; only the saved shortcut is removed."
        confirmTitle="Remove"
        cancelTitle="Keep"
        destructive
        onCancel={() => setPendingDelete(null)}
        onConfirm={() => {
          if (pendingDelete) store.removeBookmark(pendingDelete);
          setPendingDelete(null);
        }}
      />
    </Screen>
  );
}

const styles = StyleSheet.create({
  head: { gap: 2 },
  title: { fontSize: 28, fontWeight: '800', letterSpacing: -0.5 },
  subtitle: { fontSize: 14 },
  center: { flex: 1, alignItems: 'center', justifyContent: 'center' },
  list: { gap: spacing.sm, paddingBottom: spacing.xl, flexGrow: 1 },
  row: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    padding: spacing.md,
    borderRadius: radius.md,
    borderWidth: StyleSheet.hairlineWidth,
  },
  chip: { width: 40, height: 40, borderRadius: radius.sm, alignItems: 'center', justifyContent: 'center' },
  chipText: { color: '#FFFFFF', fontSize: 14, fontWeight: '800' },
  rowText: { flex: 1, gap: 2 },
  rowTitle: { fontSize: 15, fontWeight: '600' },
  rowUrl: { fontSize: 12 },
  deleteButton: { padding: spacing.xs },
});
