import type { ReactNode } from 'react';
import { useEffect, useRef, useState } from 'react';
import {
  Animated,
  Easing,
  Pressable,
  StyleSheet,
  View,
  type StyleProp,
  type ViewStyle,
} from 'react-native';

import { useColors } from '@/constants/theme';

/**
 * Motion primitives. Everything here animates only `opacity` and `transform`, so it runs
 * on the native driver and stays smooth on a cheap phone. Nothing loops forever except
 * `Pulse`, which is used sparingly.
 */

type FadeInProps = {
  children: ReactNode;
  /** Stagger a list by passing index * 60. */
  delay?: number;
  /** Distance in px the content travels up as it fades in. */
  offset?: number;
  style?: StyleProp<ViewStyle>;
};

/** Fade + rise into place once, on mount. */
export function FadeIn({ children, delay = 0, offset = 14, style }: FadeInProps) {
  const progress = useRef(new Animated.Value(0)).current;

  useEffect(() => {
    const anim = Animated.timing(progress, {
      toValue: 1,
      duration: 420,
      delay,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: true,
    });
    anim.start();
    return () => anim.stop();
  }, [delay, progress]);

  return (
    <Animated.View
      style={[
        style,
        {
          opacity: progress,
          transform: [
            {
              translateY: progress.interpolate({
                inputRange: [0, 1],
                outputRange: [offset, 0],
              }),
            },
          ],
        },
      ]}>
      {children}
    </Animated.View>
  );
}

type PressableScaleProps = {
  children: ReactNode;
  onPress?: () => void;
  onLongPress?: () => void;
  disabled?: boolean;
  style?: StyleProp<ViewStyle>;
  /** How far it shrinks while held. 0.96 is a good default. */
  scaleTo?: number;
  accessibilityLabel?: string;
};

/** A pressable that springs down while held and back on release. */
export function PressableScale({
  children,
  onPress,
  onLongPress,
  disabled,
  style,
  scaleTo = 0.96,
  accessibilityLabel,
}: PressableScaleProps) {
  const scale = useRef(new Animated.Value(1)).current;

  const spring = (to: number) =>
    Animated.spring(scale, {
      toValue: to,
      useNativeDriver: true,
      speed: 40,
      bounciness: 6,
    }).start();

  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={accessibilityLabel}
      disabled={disabled}
      onPress={onPress}
      onLongPress={onLongPress}
      onPressIn={() => spring(scaleTo)}
      onPressOut={() => spring(1)}>
      <Animated.View style={[style, { transform: [{ scale }] }]}>{children}</Animated.View>
    </Pressable>
  );
}

type PulseProps = {
  children: ReactNode;
  /** Peak opacity of the glow. */
  to?: number;
  duration?: number;
  style?: StyleProp<ViewStyle>;
};

/** A slow breathing opacity, for the "live" dot and the hero glow. */
export function Pulse({ children, to = 0.45, duration = 1600, style }: PulseProps) {
  const value = useRef(new Animated.Value(1)).current;

  useEffect(() => {
    const loop = Animated.loop(
      Animated.sequence([
        Animated.timing(value, {
          toValue: to,
          duration,
          easing: Easing.inOut(Easing.quad),
          useNativeDriver: true,
        }),
        Animated.timing(value, {
          toValue: 1,
          duration,
          easing: Easing.inOut(Easing.quad),
          useNativeDriver: true,
        }),
      ]),
    );
    loop.start();
    return () => loop.stop();
  }, [duration, to, value]);

  return <Animated.View style={[style, { opacity: value }]}>{children}</Animated.View>;
}

type CounterProps = {
  value: number;
  duration?: number;
  style?: StyleProp<ViewStyle>;
  /** Renders the animated number; receives the current integer. */
  render: (n: number) => ReactNode;
};

/** Counts up to `value` on mount and whenever it changes. */
export function Counter({ value, duration = 700, style, render }: CounterProps) {
  const [shown, setShown] = useState(0);
  const from = useRef(0);

  useEffect(() => {
    const start = from.current;
    const delta = value - start;
    if (delta === 0) {
      setShown(value);
      return;
    }
    const startedAt = Date.now();
    let frame: ReturnType<typeof setInterval> | null = null;

    frame = setInterval(() => {
      const t = Math.min(1, (Date.now() - startedAt) / duration);
      // easeOutCubic
      const eased = 1 - Math.pow(1 - t, 3);
      setShown(Math.round(start + delta * eased));
      if (t >= 1) {
        from.current = value;
        if (frame) clearInterval(frame);
      }
    }, 16);

    return () => {
      if (frame) clearInterval(frame);
    };
  }, [duration, value]);

  return <View style={style}>{render(shown)}</View>;
}

type ShimmerProps = {
  width?: number | `${number}%`;
  height?: number;
  radius?: number;
  style?: StyleProp<ViewStyle>;
};

/** A skeleton block that sweeps a highlight across itself. */
export function Shimmer({ width = '100%', height = 16, radius = 8, style }: ShimmerProps) {
  const colors = useColors();
  const sweep = useRef(new Animated.Value(0)).current;

  useEffect(() => {
    const loop = Animated.loop(
      Animated.timing(sweep, {
        toValue: 1,
        duration: 1200,
        easing: Easing.inOut(Easing.ease),
        useNativeDriver: true,
      }),
    );
    loop.start();
    return () => loop.stop();
  }, [sweep]);

  return (
    <View
      style={[
        { width, height, borderRadius: radius, backgroundColor: colors.cardAlt, overflow: 'hidden' },
        style,
      ]}>
      <Animated.View
        style={[
          StyleSheet.absoluteFill,
          {
            backgroundColor: colors.border,
            opacity: 0.6,
            transform: [
              {
                translateX: sweep.interpolate({
                  inputRange: [0, 1],
                  outputRange: [-220, 220],
                }),
              },
            ],
          },
        ]}
      />
    </View>
  );
}

/** A thin animated progress bar; `value` is 0..1. */
export function ProgressBar({ value, height = 6 }: { value: number; height?: number }) {
  const colors = useColors();
  const width = useRef(new Animated.Value(0)).current;

  useEffect(() => {
    Animated.timing(width, {
      toValue: Math.max(0, Math.min(1, value)),
      duration: 500,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: false,
    }).start();
  }, [value, width]);

  return (
    <View style={{ height, borderRadius: height, backgroundColor: colors.cardAlt, overflow: 'hidden' }}>
      <Animated.View
        style={{
          height,
          borderRadius: height,
          backgroundColor: colors.primary,
          width: width.interpolate({ inputRange: [0, 1], outputRange: ['0%', '100%'] }),
        }}
      />
    </View>
  );
}
