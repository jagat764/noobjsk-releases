import Ionicons from '@expo/vector-icons/Ionicons';
import { CameraView, useCameraPermissions } from 'expo-camera';
import { router } from 'expo-router';
import { useCallback, useState } from 'react';
import { Platform, StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';

import { FadeIn, PressableScale } from '@/components/motion';
import { Button, EmptyState } from '@/components/ui';
import { radius, spacing, useColors } from '@/constants/theme';
import { useBrowserStore } from '@/hooks/use-browser-store';
import { toUrl } from '@/lib/url';

/**
 * QR scanner. The permission is requested here, at the moment of use, and every
 * outcome is handled: granted shows the camera, denied shows a retry, blocked shows a
 * link to system settings. Nothing here can crash the app.
 */
export default function ScanScreen() {
  const colors = useColors();
  const store = useBrowserStore();
  const [permission, requestPermission] = useCameraPermissions();
  const [handled, setHandled] = useState(false);

  const onScanned = useCallback(
    (data: string) => {
      if (handled) return;
      setHandled(true);
      const url = toUrl(data, store.settings?.searchEngine ?? 'duckduckgo');
      if (url && store.activeTab) {
        store.navigate(store.activeTab.id, url);
      }
      router.back();
    },
    [handled, store],
  );

  if (Platform.OS === 'web') {
    return (
      <SafeAreaView style={[styles.root, { backgroundColor: colors.background }]}>
        <EmptyState
          icon="camera-outline"
          title="Scanning needs the phone app"
          message="Open NoobJSK on your phone to scan a QR code."
          actionTitle="Go back"
          onAction={() => router.back()}
        />
      </SafeAreaView>
    );
  }

  if (!permission) {
    return (
      <SafeAreaView style={[styles.root, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <Text style={{ color: colors.muted }}>Checking camera…</Text>
        </View>
      </SafeAreaView>
    );
  }

  if (!permission.granted) {
    const blocked = !permission.canAskAgain;
    return (
      <SafeAreaView style={[styles.root, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <EmptyState
            icon={blocked ? 'lock-closed-outline' : 'camera-outline'}
            title={blocked ? 'Camera is turned off' : 'Camera access needed'}
            message={
              blocked
                ? 'Camera access is off for NoobJSK. You can turn it on in your phone settings, or paste a link in the address bar instead.'
                : 'NoobJSK uses the camera only to read QR codes. You can say no and still paste links.'
            }
            actionTitle={blocked ? 'Open settings' : 'Allow camera'}
            onAction={() => {
              if (blocked) {
                // Linking.openSettings is the only way back from a permanent denial.
                import('react-native').then(({ Linking }) =>
                  Linking.openSettings().catch(() => undefined),
                );
              } else {
                requestPermission().catch(() => undefined);
              }
            }}
          />
          <Button title="Go back" variant="ghost" onPress={() => router.back()} />
        </View>
      </SafeAreaView>
    );
  }

  return (
    <View style={styles.root}>
      <CameraView
        style={StyleSheet.absoluteFill}
        facing="back"
        barcodeScannerSettings={{ barcodeTypes: ['qr'] }}
        onBarcodeScanned={({ data }) => onScanned(data)}
      />
      <SafeAreaView style={styles.overlay} edges={['top', 'bottom']}>
        <View style={styles.topBar}>
          <PressableScale
            onPress={() => router.back()}
            style={styles.closeButton}
            accessibilityLabel="Close scanner">
            <Ionicons name="close" size={22} color="#FFFFFF" />
          </PressableScale>
          <Text style={styles.title}>Scan a QR code</Text>
          <View style={styles.closeButton} />
        </View>

        <View style={styles.frameWrap} pointerEvents="none">
          <FadeIn offset={0}>
            <View style={styles.frame}>
              <View style={[styles.corner, styles.tl]} />
              <View style={[styles.corner, styles.tr]} />
              <View style={[styles.corner, styles.bl]} />
              <View style={[styles.corner, styles.br]} />
            </View>
          </FadeIn>
          <Text style={styles.hint}>Point the camera at a QR code</Text>
        </View>
      </SafeAreaView>
    </View>
  );
}

const styles = StyleSheet.create({
  root: { flex: 1, backgroundColor: '#000' },
  center: { flex: 1, alignItems: 'center', justifyContent: 'center', gap: spacing.md },
  overlay: { flex: 1, justifyContent: 'space-between' },
  topBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: spacing.md,
    paddingTop: spacing.sm,
  },
  closeButton: {
    width: 40,
    height: 40,
    borderRadius: 20,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: 'rgba(0,0,0,0.45)',
  },
  title: { color: '#FFFFFF', fontSize: 16, fontWeight: '700' },
  frameWrap: { alignItems: 'center', gap: spacing.md, paddingBottom: 80 },
  frame: { width: 240, height: 240 },
  corner: { position: 'absolute', width: 34, height: 34, borderColor: '#FFFFFF' },
  tl: { top: 0, left: 0, borderTopWidth: 4, borderLeftWidth: 4, borderTopLeftRadius: radius.md },
  tr: { top: 0, right: 0, borderTopWidth: 4, borderRightWidth: 4, borderTopRightRadius: radius.md },
  bl: { bottom: 0, left: 0, borderBottomWidth: 4, borderLeftWidth: 4, borderBottomLeftRadius: radius.md },
  br: {
    bottom: 0,
    right: 0,
    borderBottomWidth: 4,
    borderRightWidth: 4,
    borderBottomRightRadius: radius.md,
  },
  hint: { color: 'rgba(255,255,255,0.85)', fontSize: 14 },
});
