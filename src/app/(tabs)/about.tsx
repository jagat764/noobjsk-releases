import Ionicons from '@expo/vector-icons/Ionicons';
import Constants from 'expo-constants';
import { useCallback, useState } from 'react';
import { Linking, StyleSheet, Text, View } from 'react-native';

import { Counter, FadeIn, PressableScale, Pulse } from '@/components/motion';
import { Screen } from '@/components/screen';
import { Button, Card } from '@/components/ui';
import { gradient, radius, spacing, useColors } from '@/constants/theme';
import { useBrowserStore } from '@/hooks/use-browser-store';
import { tapFeedback, writeClipboard } from '@/lib/permissions';

const TELEGRAM_URL = 'https://t.me/noob_jsk';
const TELEGRAM_HANDLE = '@noob_jsk';

export default function AboutScreen() {
  const colors = useColors();
  const store = useBrowserStore();
  const [copied, setCopied] = useState(false);

  const openTelegram = useCallback(async () => {
    tapFeedback(store.settings?.haptics ?? true);
    try {
      await Linking.openURL(TELEGRAM_URL);
    } catch {
      // No Telegram app and no browser: fall back to copying the link.
      const ok = await writeClipboard(TELEGRAM_URL);
      setCopied(ok);
    }
  }, [store.settings?.haptics]);

  const copyLink = useCallback(async () => {
    const ok = await writeClipboard(TELEGRAM_URL);
    setCopied(ok);
    setTimeout(() => setCopied(false), 2000);
  }, []);

  return (
    <Screen>
      {/* Hero */}
      <FadeIn offset={20}>
        <View style={[styles.hero, { backgroundColor: colors.card, borderColor: colors.border }]}>
          <View style={styles.heroGlow} pointerEvents="none">
            <Pulse to={0.25} duration={2200} style={styles.glowA}>
              <View />
            </Pulse>
            <Pulse to={0.2} duration={2800} style={styles.glowB}>
              <View />
            </Pulse>
          </View>

          <View style={[styles.logo, { backgroundColor: colors.primary }]}>
            <Text style={styles.logoText}>N</Text>
          </View>

          <Text style={[styles.appName, { color: colors.text }]}>NoobJSK</Text>
          <Text style={[styles.tagline, { color: colors.muted }]}>
            A fast, private browser with tabs, ad blocking and a clean dark look.
          </Text>

          <View style={styles.statRow}>
            <Stat label="Bookmarks" value={store.bookmarks.length} />
            <View style={[styles.divider, { backgroundColor: colors.border }]} />
            <Stat label="Visited" value={store.history.length} />
            <View style={[styles.divider, { backgroundColor: colors.border }]} />
            <Stat label="Tabs" value={store.tabs.length} />
          </View>
        </View>
      </FadeIn>

      {/* Credits */}
      <FadeIn delay={80}>
        <Card>
          <View style={styles.cardHead}>
            <Ionicons name="ribbon-outline" size={20} color={colors.primary} />
            <Text style={[styles.cardTitle, { color: colors.text }]}>Credits</Text>
          </View>
          <View style={styles.creditRow}>
            <View style={[styles.creditBadge, { backgroundColor: colors.primarySoft }]}>
              <Text style={[styles.creditBadgeText, { color: colors.primary }]}>N</Text>
            </View>
            <View style={styles.creditText}>
              <Text style={[styles.creditName, { color: colors.text }]}>NoobJSK</Text>
              <Text style={[styles.creditRole, { color: colors.muted }]}>
                Design, build and maintenance
              </Text>
            </View>
          </View>
        </Card>
      </FadeIn>

      {/* Telegram */}
      <FadeIn delay={140}>
        <PressableScale onPress={openTelegram}>
          <View style={[styles.telegram, { borderColor: colors.border }]}>
            <View style={styles.telegramIcon}>
              <Ionicons name="paper-plane" size={22} color="#FFFFFF" />
            </View>
            <View style={styles.telegramText}>
              <Text style={styles.telegramLabel}>Telegram channel</Text>
              <Text style={styles.telegramHandle}>{TELEGRAM_HANDLE}</Text>
            </View>
            <Ionicons name="open-outline" size={20} color="rgba(255,255,255,0.9)" />
          </View>
        </PressableScale>
      </FadeIn>

      <FadeIn delay={180}>
        <View style={styles.copyRow}>
          <Button
            title={copied ? 'Link copied' : 'Copy channel link'}
            variant="secondary"
            icon={copied ? 'checkmark' : 'link-outline'}
            onPress={copyLink}
          />
        </View>
      </FadeIn>

      {/* What's inside */}
      <FadeIn delay={220}>
        <Card>
          <View style={styles.cardHead}>
            <Ionicons name="sparkles-outline" size={20} color={colors.primary} />
            <Text style={[styles.cardTitle, { color: colors.text }]}>What is inside</Text>
          </View>
          <Feature icon="copy-outline" text="Real tabs with a switcher and per-tab history" />
          <Feature icon="shield-checkmark-outline" text="Ad-slot blocking and a desktop-site switch" />
          <Feature icon="bookmark-outline" text="Bookmarks and history, searchable, stored on device" />
          <Feature icon="download-outline" text="Download tracking handed to the system downloader" />
          <Feature icon="color-palette-outline" text="Light and dark themes that follow your phone" />
          <Feature icon="lock-closed-outline" text="No account, no analytics, no data leaves the app" />
        </Card>
      </FadeIn>

      <FadeIn delay={260}>
        <Card>
          <View style={styles.cardHead}>
            <Ionicons name="information-circle-outline" size={20} color={colors.primary} />
            <Text style={[styles.cardTitle, { color: colors.text }]}>Build</Text>
          </View>
          <InfoRow label="Version" value={Constants.expoConfig?.version ?? '1.0.0'} />
          <InfoRow label="Package" value="com.noobjsk.browser" />
          <InfoRow label="Platform" value="Expo / React Native" />
        </Card>
      </FadeIn>

      <Text style={[styles.footer, { color: colors.muted }]}>
        Made with care. Thanks for using NoobJSK.
      </Text>
    </Screen>
  );
}

function Stat({ label, value }: { label: string; value: number }) {
  const colors = useColors();
  return (
    <View style={styles.stat}>
      <Counter
        value={value}
        render={(n) => <Text style={[styles.statValue, { color: colors.text }]}>{n}</Text>}
      />
      <Text style={[styles.statLabel, { color: colors.muted }]}>{label}</Text>
    </View>
  );
}

function Feature({
  icon,
  text,
}: {
  icon: React.ComponentProps<typeof Ionicons>['name'];
  text: string;
}) {
  const colors = useColors();
  return (
    <View style={styles.feature}>
      <Ionicons name={icon} size={17} color={colors.accent} />
      <Text style={[styles.featureText, { color: colors.muted }]}>{text}</Text>
    </View>
  );
}

function InfoRow({ label, value }: { label: string; value: string }) {
  const colors = useColors();
  return (
    <View style={[styles.infoRow, { borderTopColor: colors.border }]}>
      <Text style={[styles.infoLabel, { color: colors.muted }]}>{label}</Text>
      <Text style={[styles.infoValue, { color: colors.text }]}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  hero: {
    borderRadius: radius.xl,
    borderWidth: StyleSheet.hairlineWidth,
    padding: spacing.lg,
    alignItems: 'center',
    gap: spacing.sm,
    overflow: 'hidden',
  },
  heroGlow: { ...StyleSheet.absoluteFill },
  glowA: {
    position: 'absolute',
    top: -60,
    left: -40,
    width: 180,
    height: 180,
    borderRadius: 90,
    backgroundColor: gradient.brand[0],
  },
  glowB: {
    position: 'absolute',
    bottom: -70,
    right: -50,
    width: 200,
    height: 200,
    borderRadius: 100,
    backgroundColor: gradient.brand[1],
  },
  logo: {
    width: 72,
    height: 72,
    borderRadius: 22,
    alignItems: 'center',
    justifyContent: 'center',
  },
  logoText: { color: '#FFFFFF', fontSize: 36, fontWeight: '900' },
  appName: { fontSize: 26, fontWeight: '800', letterSpacing: -0.5 },
  tagline: { fontSize: 14, lineHeight: 20, textAlign: 'center', maxWidth: 300 },
  statRow: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: spacing.sm,
    gap: spacing.md,
  },
  stat: { alignItems: 'center', minWidth: 64 },
  statValue: { fontSize: 20, fontWeight: '800' },
  statLabel: { fontSize: 11, fontWeight: '600' },
  divider: { width: StyleSheet.hairlineWidth, height: 28 },
  cardHead: { flexDirection: 'row', alignItems: 'center', gap: spacing.sm },
  cardTitle: { fontSize: 16, fontWeight: '700' },
  creditRow: { flexDirection: 'row', alignItems: 'center', gap: spacing.md },
  creditBadge: {
    width: 44,
    height: 44,
    borderRadius: radius.md,
    alignItems: 'center',
    justifyContent: 'center',
  },
  creditBadgeText: { fontSize: 20, fontWeight: '900' },
  creditText: { flex: 1, gap: 2 },
  creditName: { fontSize: 16, fontWeight: '700' },
  creditRole: { fontSize: 13 },
  telegram: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    padding: spacing.md,
    borderRadius: radius.lg,
    borderWidth: StyleSheet.hairlineWidth,
    backgroundColor: '#229ED9',
  },
  telegramIcon: {
    width: 44,
    height: 44,
    borderRadius: radius.md,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: 'rgba(255,255,255,0.18)',
  },
  telegramText: { flex: 1, gap: 1 },
  telegramLabel: { color: 'rgba(255,255,255,0.85)', fontSize: 12, fontWeight: '600' },
  telegramHandle: { color: '#FFFFFF', fontSize: 17, fontWeight: '800' },
  copyRow: { flexDirection: 'row' },
  feature: { flexDirection: 'row', alignItems: 'flex-start', gap: spacing.sm },
  featureText: { flex: 1, fontSize: 13, lineHeight: 19 },
  infoRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    paddingTop: spacing.sm,
    borderTopWidth: StyleSheet.hairlineWidth,
  },
  infoLabel: { fontSize: 13 },
  infoValue: { fontSize: 13, fontWeight: '600' },
  footer: { fontSize: 12, textAlign: 'center', paddingVertical: spacing.md },
});
