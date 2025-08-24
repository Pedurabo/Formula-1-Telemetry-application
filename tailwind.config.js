/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,svelte}",
  ],
  theme: {
    extend: {
      colors: {
        // Ferrari-inspired color palette
        ferrari: {
          50: '#fff5f5',
          100: '#ffe3e3',
          200: '#ffc9c9',
          300: '#ffa8a8',
          400: '#ff7878',
          500: '#ff3838', // Main Ferrari red
          600: '#e61e1e',
          700: '#c41e1e',
          800: '#a51e1e',
          900: '#8b1e1e',
        },
        // F1 cinematic colors
        f1: {
          dark: '#0a0a0a',
          darker: '#1a1a1a',
          gray: '#2a2a2a',
          'light-gray': '#949498',
          white: '#ffffff',
        },
        // Status colors
        status: {
          success: '#00ff88',
          warning: '#ffaa00',
          error: '#ff3838',
          info: '#00aaff',
        },
      },
      fontFamily: {
        cinematic: ['Orbitron', 'monospace'],
      },
      animation: {
        'glow': 'glow 2s ease-in-out infinite alternate',
        'scan': 'scan 3s linear infinite',
        'race': 'race 0.5s ease-in-out infinite',
        'engine': 'engine 0.1s ease-in-out infinite',
        'fadeIn': 'fadeIn 0.5s ease-in-out',
      },
      keyframes: {
        glow: {
          '0%': { boxShadow: '0 0 20px rgba(255, 56, 56, 0.5)' },
          '100%': { boxShadow: '0 0 40px rgba(255, 56, 56, 0.8)' },
        },
        scan: {
          '0%': { transform: 'translateX(-100%)' },
          '100%': { transform: 'translateX(100%)' },
        },
        race: {
          '0%, 100%': { transform: 'scale(1)' },
          '50%': { transform: 'scale(1.05)' },
        },
        engine: {
          '0%, 100%': { transform: 'translateY(0)' },
          '50%': { transform: 'translateY(-2px)' },
        },
        fadeIn: {
          '0%': { opacity: '0', transform: 'translateY(20px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
      },
      backgroundImage: {
        'ferrari-gradient': 'linear-gradient(135deg, #ff3838 0%, #e61e1e 50%, #ff3838 100%)',
        'carbon-fiber': 'repeating-linear-gradient(45deg, #1a1a1a, #1a1a1a 2px, #2a2a2a 2px, #2a2a2a 4px)',
        'grid': 'linear-gradient(rgba(255, 56, 56, 0.1) 1px, transparent 1px), linear-gradient(90deg, rgba(255, 56, 56, 0.1) 1px, transparent 1px)',
      },
      boxShadow: {
        'ferrari': '0 0 20px rgba(255, 56, 56, 0.3)',
        'ferrari-lg': '0 0 40px rgba(255, 56, 56, 0.5)',
        'glow': '0 0 30px rgba(255, 56, 56, 0.6)',
      },
      backdropBlur: {
        'xs': '2px',
      },
      textShadow: {
        'ferrari': '0 0 10px rgba(255, 56, 56, 0.5)',
      },
    },
  },
  plugins: [
    function({ addUtilities }) {
      const newUtilities = {
        '.text-shadow-ferrari': {
          'text-shadow': '0 0 10px rgba(255, 56, 56, 0.5)',
        },
        '.animate-delay-100': {
          'animation-delay': '100ms',
        },
        '.animate-delay-200': {
          'animation-delay': '200ms',
        },
        '.animate-delay-300': {
          'animation-delay': '300ms',
        },
      }
      addUtilities(newUtilities)
    }
  ],
}
