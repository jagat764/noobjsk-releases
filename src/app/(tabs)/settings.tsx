import Ionicons from '@expo/vector-icons/Ionicons';
import Constants from 'expo-constants';
import { useCallback, useEffect, useState } from 'react';
import { Linking, Platform, StyleSheet, Switch, Text, View } from 'react-native';

import { FadeIn, PressableScale } from '@/components/motion';
import { Screen } from '@/components/screen';
import { Button, Card } from '@/components/ui';
import { radius, spacing, useColors } from '@/constants/theme';
import { useBrowserStore } from '@/hooks/use-browser-store';
import {
  cameraStatus,
  locationStatus,
  requestCamera,
  requestLocation,
  type PermissionResult,
} from '@/lib/permissions';
import { DEFAULT_SETTINGS, SEARCH_ENGINES, type Settings } from '@/lib/types';

export default function SettingsScreen() {
  const colors = useColors();
  const store = useBrowserStore();
  const settings = store.settings ?? DEFAULT_SETTINGS;

  const [camera, setCamera] = useState<PermissionResult | null>(null);
  const [location, setLocation] = useState<PermissionResult | null>(null);
  const [asking, setAsking] = useState(false);
  const [askingLocation, setAskingLocation] = useState(false);

  const refreshCamera = useCallback(async () => {
    setCamera(await cameraStatus());
  }, []);

  const refreshLocation = useCallback(async () => {
    setLocation(await locationStatus());
  }, []);

  useEffect(() => {
    refreshCamera();
    refreshLocation();
  }, [refreshCamera, refreshLocation]);

  const askCamera = useCallback(async () => {
    setAsking(true);
    try {
      setCamera(await requestCamera());
    } finally {
      setAsking(false);
    }
  }, []);

  const askLocation = useCallback(async () => {
    setAskingLocation(true);
    try {
      setLocation(await requestLocation());
    } finally {
      setAskingLocation(false);
    }
  }, []);

  const openSystemSettings = useCallback(() => {
    Linking.openSettings().catch(() => undefined);
  }, []);

  const set = <K extends keyof Settings>(key: K, value: Settings[K]) =>
    store.updateSettings({ [key]: value } as Partial<Settings>);

  return (
    <Screen>
      <View style={styles.head}>
        <Text style={[styles.title, { color: colors.text }]}>Settings</Text>
        <Text style={[styles.subtitle, { color: colors.muted }]}>
          Everything here is stored on this phone only.
        </Text>
      </View>

      <FadeIn delay={40}>
        <Card>
          <Text style={[styles.sectionTitle, { color: colors.text }]}>Search engine</Text>
          <View style={styles.engineGrid}>
            {(Object.keys(SEARCH_ENGINES) as Settings['searchEngine'][]).map((key) => {
              const selected = settings.searchEngine === key;
              return (
                <PressableScale
                  key={key}
                  onPress={() => set('searchEngine', key)}
                  style={[
                    styles.engineChip,
                    {
                      backgroundColor: selected ? colors.primarySoft : colors.cardAlt,
                      borderColor: selected ? colors.primary : colors.border,
                    },
                  ]}>
                  <Text
                    style={[styles.engineText, { color: selected ? colors.primary : colors.text }]}>
                    {SEARCH_ENGINES[key].label}
                  </Text>
                  {selected ? (
                    <Ionicons name="checkmark-circle" size={16} color={colors.primary} />
                  ) : null}
                </PressableScale>
              );
            })}
          </View>
        </Card>
      </FadeIn>

      <FadeIn delay={90}>
        <Card>
          <Text style={[styles.sectionTitle, { color: colors.text }]}>Browsing</Text>
          <ToggleRow
            icon="shield-checkmark-outline"
            label="Block ads"
            hint="Hides common ad slots on pages you open."
            value={settings.blockAds}
            onChange={(v) => set('blockAds', v)}
          />
          <ToggleRow
            icon="desktop-outline"
            label="Desktop site"
            hint="Ask sites for their desktop layout."
            value={settings.desktopMode}
            onChange={(v) => set('desktopMode', v)}
          />
          <ToggleRow
            icon="code-slash-outline"
            label="JavaScript"
            hint="Turn off to load pages without scripts. Some sites will break."
            value={settings.javaScript}
            onChange={(v) => set('javaScript', v)}
          />
          <ToggleRow
            icon="phone-portrait-outline"
            label="Haptic feedback"
            hint="A light tap when you save or open a tab."
            value={settings.haptics}
            onChange={(v) => set('haptics', v)}
          />
        </Card>
      </FadeIn>

      <FadeIn delay={140}>
        <Card>
          <Text style={[styles.sectionTitle, { color: colors.text }]}>Permissions</Text>
          <Text style={[styles.sectionHint, { color: colors.muted }]}>
            NoobJSK asks only when a feature needs it, and keeps working if you say no.
          </Text>

          <ToggleRow
            icon="location-outline"
            label="Location access"
            hint="Let websites ask for your position. Turn off to block location for every site."
            value={settings.locationEnabled}
            onChange={(v) => {
              set('locationEnabled', v);
              if (v) askLocation();
            }}
          />

          <View style={[styles.permRow, { borderTopColor: colors.border }]}>
            <View style={[styles.permIcon, { backgroundColor: colors.primarySoft }]}>
              <Ionicons name="camera-outline" size={20} color={colors.primary} />
            </View>
            <View style={styles.permText}>
              <Text style={[styles.permLabel, { color: colors.text }]}>Camera</Text>
              <Text style={[styles.permHint, { color: colors.muted }]}>
                {camera?.message ?? 'Checking…'}
              </Text>
            </View>
            <PermissionBadge state={camera?.state ?? 'unavailable'} />
          </View>

          <View style={styles.permActions}>
            {camera?.state === 'granted' ? (
              <Button
                title="Granted"
                variant="secondary"
                icon="checkmark"
                onPress={() => undefined}
              />
            ) : camera?.state === 'blocked' ? (
              <Button
                title="Open system settings"
                icon="open-outline"
                onPress={openSystemSettings}
              />
            ) : (
              <Button
                title={asking ? 'Asking…' : 'Allow camera'}
                icon="camera-outline"
                loading={asking}
                onPress={askCamera}
              />
            )}
            <Button title="Re-check" variant="ghost" onPress={refreshCamera} />
          </View>


          <View style={[styles.permRow, { borderTopColor: colors.border }]}>
            <View style={[styles.permIcon, { backgroundColor: colors.primarySoft }]}>
              <Ionicons name="location-outline" size={20} color={colors.primary} />
            </View>
            <View style={styles.permText}>
              <Text style={[styles.permLabel, { color: colors.text }]}>Location</Text>
              <Text style={[styles.permHint, { color: colors.muted }]}>
                {settings.locationEnabled
                  ? (location?.message ?? 'Checking\u2026')
                  : 'Location access is turned off in NoobJSK settings.'}
              </Text>
            </View>
            <PermissionBadge state={location?.state ?? 'unavailable'} />
          </View>

          <View style={styles.permActions}>
            {location?.state === 'granted' ? (
              <Button
                title="Granted"
                variant="secondary"
                icon="checkmark"
                onPress={() => undefined}
              />
            ) : location?.state === 'blocked' ? (
              <Button
                title="Open system settings"
                icon="open-outline"
                onPress={openSystemSettings}
              />
            ) : (
              <Button
                title={askingLocation ? 'Asking\u2026' : 'Allow location'}
                icon="location-outline"
                loading={askingLocation}
                onPress={askLocation}
              />
            )}
            <Button title="Re-check" variant="ghost" onPress={refreshLocation} />
          </View>

          {Platform.OS === 'web' ? (
            <Text style={[styles.sectionHint, { color: colors.muted }]}>
              Camera scanning is only available in the phone app.
            </Text>
          ) : null}
        </Card>
      </FadeIn>

      <FadeIn delay={190}>
        <Card>
          <Text style={[styles.sectionTitle, { color: colors.text }]}>Storage</Text>
          <Text style={[styles.sectionHint, { color: colors.muted }]}>
            {store.bookmarks.length} bookmarks · {store.history.length} history entries ·{' '}
            {store.tabs.length} open tab{store.tabs.length === 1 ? '' : 's'}
          </Text>
        </Card>
      </FadeIn>

      <Text style={[styles.version, { color: colors.muted }]}>
        NoobJSK {Constants.expoConfig?.version ?? '1.0.0'} · com.noobjsk.browser
      </Text>
    </Screen>
  );
}

function ToggleRow({
  icon,
  label,
  hint,
  value,
  onChange,
}: {
  icon: React.ComponentProps<typeof Ionicons>['name'];
  label: string;
  hint: string;
  value: boolean;
  onChange: (next: boolean) => void;
}) {
  const colors = useColors();
  return (
    <View style={[styles.toggleRow, { borderTopColor: colors.border }]}>
      <Ionicons name={icon} size={20} color={colors.primary} />
      <View style={styles.toggleText}>
        <Text style={[styles.toggleLabel, { color: colors.text }]}>{label}</Text>
        <Text style={[styles.toggleHint, { color: colors.muted }]}>{hint}</Text>
      </View>
      <Switch
        value={value}
        onValueChange={onChange}
        trackColor={{ true: colors.primary, false: colors.border }}
        thumbColor={Platform.OS === 'android' ? colors.card : undefined}
      />
    </View>
  );
}

function PermissionBadge({ state }: { state: PermissionResult['state'] }) {
  const colors = useColors();
  const map = {
    granted: { label: 'On', color: colors.success },
    denied: { label: 'Off', color: colors.warning },
    blocked: { label: 'Blocked', color: colors.danger },
    unavailable: { label: 'N/A', color: colors.muted },
  } as const;
  const entry = map[state];
  return (
    <View style={[styles.badge, { backgroundColor: `${entry.color}22` }]}>
      <Text style={[styles.badgeText, { color: entry.color }]}>{entry.label}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  head: { gap: 2 },
  title: { fontSize: 28, fontWeight: '800', letterSpacing: -0.5 },
  subtitle: { fontSize: 14 },
  sectionTitle: { fontSize: 16, fontWeight: '700' },
  sectionHint: { fontSize: 13, lineHeight: 19 },
  engineGrid: { flexDirection: 'row', flexWrap: 'wrap', gap: spacing.sm },
  engineChip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.xs,
    paddingHorizontal: spacing.md,
    paddingVertical: spacing.sm,
    borderRadius: radius.pill,
    borderWidth: 1.5,
  },
  engineText: { fontSize: 14, fontWeight: '600' },
  toggleRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    paddingTop: spacing.md,
    borderTopWidth: StyleSheet.hairlineWidth,
  },
  toggleText: { flex: 1, gap: 2 },
  toggleLabel: { fontSize: 15, fontWeight: '600' },
  toggleHint: { fontSize: 12, lineHeight: 17 },
  permRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    paddingTop: spacing.md,
    borderTopWidth: StyleSheet.hairlineWidth,
  },
  permIcon: {
    width: 40,
    height: 40,
    borderRadius: radius.sm,
    alignItems: 'center',
    justifyContent: 'center',
  },
  permText: { flex: 1, gap: 2 },
  permLabel: { fontSize: 15, fontWeight: '600' },
  permHint: { fontSize: 12, lineHeight: 17 },
  permActions: { flexDirection: 'row', gap: spacing.sm, flexWrap: 'wrap' },
  badge: { paddingHorizontal: spacing.sm, paddingVertical: 3, borderRadius: radius.pill },
  badgeText: { fontSize: 12, fontWeight: '700' },
  version: { fontSize: 12, textAlign: 'center', paddingVertical: spacing.md },
});
