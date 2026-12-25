import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useMemo, useState } from 'react';
import { ActivityIndicator, FlatList, StyleSheet, Text, View } from 'react-native';

import { FadeIn, PressableScale } from '@/components/motion';
import { Screen } from '@/components/screen';
import { Button, ConfirmDialog, EmptyState, TextField } from '@/components/ui';
import { radius, spacing, useColors } from '@/constants/theme';
import { useBrowserStore } from '@/hooks/use-browser-store';
import { colorForHost, hostOf, initialsFor, timeAgo } from '@/lib/url';

export default function HistoryScreen() {
  const colors = useColors();
  const store = useBrowserStore();
  const [query, setQuery] = useState('');
  const [confirmClear, setConfirmClear] = useState(false);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return store.history;
    return store.history.filter(
      (h) => h.url.toLowerCase().includes(q) || h.title.toLowerCase().includes(q),
    );
  }, [query, store.history]);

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
        <View style={styles.headRow}>
          <View style={styles.headText}>
            <Text style={[styles.title, { color: colors.text }]}>History</Text>
            <Text style={[styles.subtitle, { color: colors.muted }]}>
              {store.history.length === 0
                ? 'Nothing visited yet'
                : `${store.history.length} page${store.history.length === 1 ? '' : 's'} visited`}
            </Text>
          </View>
          {store.history.length > 0 ? (
            <Button
              title="Clear"
              variant="secondary"
              icon="trash-outline"
              onPress={() => setConfirmClear(true)}
            />
          ) : null}
        </View>
      </View>

      {store.history.length > 0 ? (
        <TextField
          label="Search history"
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
          store.history.length === 0 ? (
            <EmptyState
              icon="time-outline"
              title="No history yet"
              message="Pages you visit appear here, newest first."
              actionTitle="Start browsing"
              onAction={() => router.push('/')}
            />
          ) : (
            <EmptyState
              icon="search-outline"
              title="No matches"
              message="No visited page matches that search."
              actionTitle="Clear search"
              onAction={() => setQuery('')}
            />
          )
        }
        renderItem={({ item, index }) => {
          const host = hostOf(item.url);
          return (
            <FadeIn delay={Math.min(index, 8) * 40}>
              <PressableScale
                onPress={() => open(item.url)}
                style={[styles.row, { backgroundColor: colors.card, borderColor: colors.border }]}>
                <View style={[styles.chip, { backgroundColor: colorForHost(host) }]}>
                  <Text style={styles.chipText}>{initialsFor(host)}</Text>
                </View>
                <View style={styles.rowText}>
                  <Text numberOfLines={1} style={[styles.rowTitle, { color: colors.text }]}>
                    {item.title || host}
                  </Text>
                  <Text numberOfLines={1} style={[styles.rowUrl, { color: colors.muted }]}>
                    {host} · {timeAgo(item.visitedAt)}
                  </Text>
                </View>
                <PressableScale
                  accessibilityLabel="Remove from history"
                  onPress={() => store.removeHistoryEntry(item.id)}
                  style={styles.deleteButton}>
                  <Ionicons name="close" size={18} color={colors.muted} />
                </PressableScale>
              </PressableScale>
            </FadeIn>
          );
        }}
      />

      <ConfirmDialog
        visible={confirmClear}
        title="Clear all history?"
        message="Every visited page is removed from this phone. Bookmarks are not affected."
        confirmTitle="Clear history"
        cancelTitle="Cancel"
        destructive
        onCancel={() => setConfirmClear(false)}
        onConfirm={() => {
          store.clearHistory();
          setConfirmClear(false);
        }}
      />
    </Screen>
  );
}

const styles = StyleSheet.create({
  head: { gap: spacing.sm },
  headRow: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  headText: { gap: 2, flex: 1 },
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
