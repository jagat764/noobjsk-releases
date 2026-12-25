import { useColorScheme } from 'react-native';

/**
 * NoobJSK palette. The brand is a violet-to-cyan gradient on a deep navy base, with a
 * warm amber accent for highlights. Both schemes keep the same accent hues so the app
 * looks like itself in light and dark.
 */
const palette = {
  light: {
    primary: '#6D4AFF',
    primarySoft: '#EDE8FF',
    accent: '#00B8D9',
    accentSoft: '#DFF7FC',
    onPrimary: '#FFFFFF',
    background: '#F5F6FA',
    card: '#FFFFFF',
    cardAlt: '#F0F1F7',
    text: '#0E1220',
    muted: '#6B7280',
    border: '#E2E5EF',
    danger: '#D93F3F',
    success: '#12A150',
    warning: '#C77700',
    overlay: 'rgba(10,14,26,0.45)',
  },
  dark: {
    primary: '#9B85FF',
    primarySoft: '#241C4A',
    accent: '#3DDCFF',
    accentSoft: '#0E2E38',
    onPrimary: '#0B0F1A',
    background: '#0B0F1A',
    card: '#151A28',
    cardAlt: '#1D2334',
    text: '#F3F5FA',
    muted: '#98A2B8',
    border: '#262D40',
    danger: '#FF6B6B',
    success: '#3DD68C',
    warning: '#FFB84D',
    overlay: 'rgba(0,0,0,0.6)',
  },
};

export type Colors = typeof palette.light;

export function useColors(): Colors {
  return useColorScheme() === 'dark' ? palette.dark : palette.light;
}

/** Brand gradient stops, used by the hero and the tab bar glow. */
export const gradient = {
  brand: ['#6D4AFF', '#00B8D9'] as const,
  brandDark: ['#9B85FF', '#3DDCFF'] as const,
  warm: ['#FF8A3D', '#FF4D8D'] as const,
};

export const spacing = { xs: 4, sm: 8, md: 16, lg: 24, xl: 32, xxl: 48 };

export const radius = { sm: 10, md: 14, lg: 20, xl: 28, pill: 999 };

/** Shared elevation so cards feel layered without hard shadows. */
export const shadow = {
  card: {
    shadowColor: '#000',
    shadowOpacity: 0.08,
    shadowRadius: 12,
    shadowOffset: { width: 0, height: 4 },
    elevation: 3,
  },
};
