# Formula 1 Team Engineer Tool 🏎️

An immersive, cinematic Formula 1 team engineer tool built with **Svelte**, **Three.js**, and Ferrari-inspired design. Experience real-time car management, pit strategy, and race operations with stunning 3D visualizations.

## 🚀 Features

### 🎮 Immersive 3D Experience
- **Three.js-powered 3D car visualization** with real-time telemetry
- **Ferrari-inspired red interface** with cinematic effects
- **Interactive camera controls** for detailed car inspection
- **Particle effects and dynamic lighting** for movie-like atmosphere

### 📊 Real-time Telemetry
- **Live speed, RPM, temperature, and pressure monitoring**
- **G-force and performance metrics**
- **Status-based color coding** (optimal/warning/critical)
- **Animated progress bars and gauges**

### 🏁 Race Operations
- **Live race timer** with lap counting
- **Pit strategy recommendations** based on fuel and tire wear
- **Team communication system**
- **Emergency controls and quick actions**

### 🎨 Ferrari-Inspired Design
- **Cinematic color palette** with Ferrari red (#ff3838)
- **Orbitron font** for futuristic typography
- **Glass morphism effects** and backdrop blur
- **Smooth animations** and hover effects
- **Responsive design** for all devices

## 🛠️ Technology Stack

### Frontend
- **Svelte 5** - Modern reactive framework
- **Three.js** - 3D graphics and visualization
- **GSAP** - Advanced animations
- **Tailwind CSS** - Utility-first styling
- **TypeScript** - Type safety

### Development Tools
- **Vite** - Fast build tool
- **SvelteKit** - Full-stack framework
- **ESLint + Prettier** - Code quality
- **Vitest** - Testing framework

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ 
- npm or yarn

### Installation
```bash
# Clone the repository
git clone <repository-url>
cd formula-1-tool

# Install dependencies
npm install

# Start development server
npm run dev

# Open http://localhost:3000
```

### Build for Production
```bash
npm run build
npm run preview
```

## 🎯 Key Components

### 3D Car Scene (`Car3DScene.svelte`)
- **Ferrari-inspired car model** with realistic proportions
- **Dynamic lighting** with Ferrari red accents
- **Real-time animation** based on telemetry data
- **Interactive camera controls** (drag to rotate, scroll to zoom)
- **Particle effects** for atmospheric immersion

### Dashboard (`+page.svelte`)
- **Split-screen layout** with 3D scene and data panels
- **Real-time data simulation** for demonstration
- **HUD overlays** with race progress and car status
- **Team communication** interface

### Telemetry Panel (`TelemetryPanel.svelte`)
- **Live data display** with status indicators
- **Formatted values** (km/h, RPM, °C, PSI, G)
- **Color-coded status** based on thresholds
- **Interactive hover effects**

## 🎨 Design System

### Color Palette
```css
/* Ferrari Red */
--ferrari-500: #ff3838;
--ferrari-600: #e61e1e;
--ferrari-700: #c11414;

/* F1 Dark Theme */
--f1-dark: #0a0a0a;
--f1-darker: #050505;
--f1-gray: #1a1a1a;

/* Status Colors */
--status-success: #00ff88;
--status-warning: #ffaa00;
--status-error: #ff3838;
--status-info: #00aaff;
```

### Typography
- **Primary Font**: Orbitron (futuristic, cinematic)
- **Font Weights**: 400, 500, 600, 700, 800, 900
- **Tracking**: Wide letter spacing for F1 aesthetic

### Animations
- **Glow effects** for Ferrari branding
- **Scan animations** for data updates
- **Engine vibration** based on RPM
- **Smooth transitions** throughout the interface

## 🔧 Development

### Project Structure
```
src/
├── lib/
│   ├── components/          # Svelte components
│   │   ├── Car3DScene.svelte
│   │   ├── TelemetryPanel.svelte
│   │   ├── RaceTimer.svelte
│   │   ├── PerformanceMetrics.svelte
│   │   └── PitStrategy.svelte
│   ├── stores/             # Svelte stores
│   ├── utils/              # Utility functions
│   ├── types/              # TypeScript types
│   ├── services/           # API services
│   └── assets/             # Static assets
├── routes/                 # SvelteKit routes
│   ├── +layout.svelte      # Main layout
│   └── +page.svelte        # Dashboard page
└── app.css                 # Global styles
```

### Key Features Implementation

#### 3D Car Visualization
```typescript
// Real-time car animation based on telemetry
if (car && telemetryData) {
  // Engine vibration based on RPM
  const vibrationIntensity = (telemetryData.rpm - 8000) / 2000;
  car.position.y = Math.sin(Date.now() * 0.01) * vibrationIntensity * 0.1;
  
  // Car rotation based on speed
  const rotationSpeed = telemetryData.speed / 1000;
  car.rotation.y += rotationSpeed;
}
```

#### Status-Based Effects
```typescript
// Dynamic car appearance based on status
switch (carStatus) {
  case 'optimal':
    body.material.color.setHex(0xff3838); // Ferrari red
    break;
  case 'warning':
    body.material.color.setHex(0xffaa00); // Warning orange
    break;
  case 'critical':
    body.material.color.setHex(0xff0000); // Critical red
    break;
}
```

## 🎬 Cinematic Experience

### Visual Effects
- **Backdrop blur** for glass morphism
- **Particle systems** for atmosphere
- **Dynamic lighting** with Ferrari red accents
- **Smooth camera transitions**

### Audio Integration
- **Engine sound effects** on hover
- **Cinematic feedback** for interactions
- **Status-based audio cues**

### Performance Optimizations
- **Efficient Three.js rendering**
- **Optimized particle systems**
- **Smooth 60fps animations**
- **Responsive design** for all screen sizes

## 🔮 Future Enhancements

### Planned Features
- **Multi-car visualization** for team comparison
- **Advanced pit strategy algorithms**
- **Weather integration** with track conditions
- **Driver biometrics** monitoring
- **AI-powered** race predictions
- **VR/AR support** for immersive experience

### Technical Improvements
- **WebGL optimizations** for better performance
- **Real-time multiplayer** collaboration
- **Advanced 3D models** with detailed car parts
- **Machine learning** for predictive analytics

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Ferrari** for inspiration and brand colors
- **Formula 1** for the racing context
- **Three.js** community for 3D graphics
- **Svelte** team for the amazing framework

---

**Experience the future of Formula 1 engineering with this immersive, cinematic tool! 🏎️✨**
