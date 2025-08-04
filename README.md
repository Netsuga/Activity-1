# 3D Map Flutter App

A responsive Flutter application featuring a 3D interactive map with category navigation for Filipino stories.

## Features

- **3D Interactive Map**: Built with Three.js integration showing a floating island with navigation buttons
- **Category Navigation**: Three main categories accessible from the 3D map:
  - 🏠 **Alamat** - Traditional Filipino legends and folklore
  - ⚔️ **Epiko** - Epic tales and heroic adventures  
  - 📚 **Pabula** - Fables and moral stories
- **Responsive Design**: Optimized for mobile, tablet, and desktop devices
- **Content Cards**: Each category displays 4 interactive content cards with video and story options

## Project Structure

```
lib/
├── main.dart                 # App entry point with routing
├── screens/
│   ├── map_screen.dart      # 3D map display with WebView
│   ├── alamat_category.dart # Alamat stories category
│   ├── epiko_category.dart  # Epiko tales category
│   └── pabula_category.dart # Pabula fables category
├── widgets/
│   └── content_card.dart    # Reusable content card widget
assets/
├── html/
│   └── 3d_map.html         # Three.js 3D map implementation
└── images/                 # App images and assets
```

## Setup Instructions

1. **Install Flutter Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the Application**:
   ```bash
   flutter run
   ```

## Dependencies

- `webview_flutter`: For Three.js 3D map integration
- `responsive_framework`: For responsive design across devices
- `cupertino_icons`: iOS-style icons

## 3D Map Features

The 3D map includes:
- Interactive floating island terrain
- Trees, rocks, river, and volcano elements
- Orbit controls for mouse/touch navigation
- Three category buttons positioned on the map:
  - **Alamat** (Pink) - Top left
  - **Epiko** (Blue) - Top right  
  - **Pabula** (Green) - Bottom left

## Category Content

### Alamat Category
- Alamat ng Pinya
- Alamat ng Ampalaya
- Alamat ng Baguio
- Alamat ng Mayon

### Epiko Category
- Biag ni Lam-ang
- Ibalong
- Hudhud ni Aliguyon
- Darangen

### Pabula Category
- Ang Kuneho at Pagong
- Ang Leon at Daga
- Ang Langgam at Tipaklong
- Ang Matsing at Pagong

## Device Responsiveness

The app automatically adapts to different screen sizes:
- **Mobile** (0-450px): 2-column grid layout
- **Tablet** (451-800px): 3-column grid layout
- **Desktop** (801px+): 4-column grid layout

## Navigation Flow

1. User starts at the 3D map screen
2. User explores the interactive 3D island
3. User clicks on category buttons (Alamat, Epiko, or Pabula)
4. App navigates to the selected category page
5. Category page displays 4 content cards in responsive grid
6. Each card offers Video and Story interaction options

## Technical Implementation

- **3D Rendering**: Three.js with WebGL for smooth 3D graphics
- **Platform Integration**: Flutter WebView for seamless native/web integration
- **State Management**: Built-in Flutter state management
- **Responsive Layout**: ResponsiveFramework for adaptive UI

## Browser Support

The 3D map requires WebGL support and works best on:
- Chrome 80+
- Safari 14+
- Firefox 78+
- Edge 80+

## Future Enhancements

- Add actual video content integration
- Implement audio narration for stories
- Add more interactive 3D elements
- Include user progress tracking
- Add offline content caching