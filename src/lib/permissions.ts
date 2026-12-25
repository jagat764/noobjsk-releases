import { PermissionsAndroid, Platform } from 'react-native';

/**
 * Permission helpers.
 *
 * Every function here follows the same contract: it never throws, it never shows a
 * system dialog twice for the same answer, and it returns a plain result the UI can
 * render. A denial is a normal outcome, not an error — the caller shows a friendly
 * explanation and a button that opens the system settings.
 */

export type PermissionState = 'granted' | 'denied' | 'blocked' | 'unavailable';

export type PermissionResult = {
  state: PermissionState;
  /** True only when the user can be asked again (i.e. not permanently blocked). */
  canAskAgain: boolean;
  /** A sentence to show the user, already written for them. */
  message: string;
};

const UNAVAILABLE: PermissionResult = {
  state: 'unavailable',
  canAskAgain: false,
  message: 'This feature is not available on this device.',
};


/**
 * Location, used by websites that call navigator.geolocation.
 *
 * The WebView's own chrome client asks Android for ACCESS_FINE_LOCATION when a page
 * requests geolocation, but we also expose this helper so the app can pre-flight the
 * permission and show a friendly message when the user has turned it off.
 */
export async function requestLocation(): Promise<PermissionResult> {
  if (Platform.OS !== 'android') {
    return Platform.OS === 'web' ? UNAVAILABLE : {
      state: 'granted',
      canAskAgain: true,
      message: 'Location access is on.',
    };
  }
  try {
    const fine = PermissionsAndroid.PERMISSIONS.ACCESS_FINE_LOCATION;
    const coarse = PermissionsAndroid.PERMISSIONS.ACCESS_COARSE_LOCATION;
    const hasFine = await PermissionsAndroid.check(fine);
    if (hasFine) {
      return { state: 'granted', canAskAgain: true, message: 'Location access is on.' };
    }
    const result = await PermissionsAndroid.requestMultiple([fine, coarse]);
    const granted =
      result[fine] === PermissionsAndroid.RESULTS.GRANTED ||
      result[coarse] === PermissionsAndroid.RESULTS.GRANTED;
    if (granted) {
      return { state: 'granted', canAskAgain: true, message: 'Location access is on.' };
    }
    const blocked = result[fine] === PermissionsAndroid.RESULTS.NEVER_ASK_AGAIN;
    return {
      state: blocked ? 'blocked' : 'denied',
      canAskAgain: !blocked,
      message: blocked
        ? 'Location access is turned off for NoobJSK. Turn it on in Settings to let sites use your location.'
        : 'Location access was denied \u2014 sites that need it will not get your position.',
    };
  } catch {
    return UNAVAILABLE;
  }
}

/** Reads the current location permission state without prompting. */
export async function locationStatus(): Promise<PermissionResult> {
  if (Platform.OS !== 'android') {
    return Platform.OS === 'web' ? UNAVAILABLE : {
      state: 'granted',
      canAskAgain: true,
      message: 'Location access is on.',
    };
  }
  try {
    const fine = await PermissionsAndroid.check(PermissionsAndroid.PERMISSIONS.ACCESS_FINE_LOCATION);
    const coarse = await PermissionsAndroid.check(PermissionsAndroid.PERMISSIONS.ACCESS_COARSE_LOCATION);
    if (fine || coarse) {
      return { state: 'granted', canAskAgain: true, message: 'Location access is on.' };
    }
    return {
      state: 'denied',
      canAskAgain: true,
      message: 'Location access has not been granted yet.',
    };
  } catch {
    return UNAVAILABLE;
  }
}

/**
 * Camera, used for QR scanning. On the web there is no native permission object, so we
 * report `unavailable` and the UI hides the scanner instead of crashing.
 */
export async function requestCamera(): Promise<PermissionResult> {
  if (Platform.OS === 'web') return UNAVAILABLE;
  try {
    const Camera = (await import('expo-camera')).Camera;
    const current = await Camera.getCameraPermissionsAsync();
    if (current.granted) {
      return { state: 'granted', canAskAgain: true, message: 'Camera access is on.' };
    }
    if (!current.canAskAgain) {
      return {
        state: 'blocked',
        canAskAgain: false,
        message: 'Camera access is turned off for NoobJSK. Turn it on in Settings to scan QR codes.',
      };
    }
    const asked = await Camera.requestCameraPermissionsAsync();
    if (asked.granted) {
      return { state: 'granted', canAskAgain: true, message: 'Camera access is on.' };
    }
    return {
      state: 'denied',
      canAskAgain: asked.canAskAgain,
      message: asked.canAskAgain
        ? 'No camera access — you can still paste a link instead.'
        : 'Camera access is turned off for NoobJSK. Turn it on in Settings to scan QR codes.',
    };
  } catch {
    // A missing native module must not take the app down.
    return UNAVAILABLE;
  }
}

/** Reads the current camera state without prompting. */
export async function cameraStatus(): Promise<PermissionResult> {
  if (Platform.OS === 'web') return UNAVAILABLE;
  try {
    const Camera = (await import('expo-camera')).Camera;
    const current = await Camera.getCameraPermissionsAsync();
    if (current.granted) {
      return { state: 'granted', canAskAgain: true, message: 'Camera access is on.' };
    }
    return {
      state: current.canAskAgain ? 'denied' : 'blocked',
      canAskAgain: current.canAskAgain,
      message: current.canAskAgain
        ? 'Camera access has not been granted yet.'
        : 'Camera access is turned off for NoobJSK. Turn it on in Settings to scan QR codes.',
    };
  } catch {
    return UNAVAILABLE;
  }
}

/** Clipboard read, used by "paste and go". Returns null when unavailable or empty. */
export async function readClipboard(): Promise<string | null> {
  try {
    const Clipboard = await import('expo-clipboard');
    const has = await Clipboard.hasStringAsync();
    if (!has) return null;
    const text = await Clipboard.getStringAsync();
    return text?.trim() ? text.trim() : null;
  } catch {
    return null;
  }
}

/** Clipboard write. Returns false instead of throwing when the platform refuses. */
export async function writeClipboard(text: string): Promise<boolean> {
  try {
    const Clipboard = await import('expo-clipboard');
    await Clipboard.setStringAsync(text);
    return true;
  } catch {
    return false;
  }
}

/** True when the device can share files (used to gate the "share" button). */
export async function canShare(): Promise<boolean> {
  try {
    const Sharing = await import('expo-sharing');
    return await Sharing.isAvailableAsync();
  } catch {
    return false;
  }
}

/** A short haptic tap, silently ignored where unsupported. */
export async function tapFeedback(enabled: boolean): Promise<void> {
  if (!enabled || Platform.OS === 'web') return;
  try {
    const Haptics = await import('expo-haptics');
    await Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light);
  } catch {
    // Haptics are a nicety; never let them break an interaction.
  }
}
