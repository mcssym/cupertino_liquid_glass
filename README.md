# Apple Liquid Glass

A Flutter UI package providing a collection of components inspired by the Apple Liquid Glass design system. Effortlessly build beautiful, fluid, and modern interfaces with ready-to-use widgets that follow Apple's latest design trends.

![cupertino_liquid_glass example on tablet](./assets/tablet_home.png)
![cupertino_liquid_glass example on mobile](./assets/mobile_home.jpg)

## Getting Started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
    cupertino_liquid_glass: [last_version]
```

Import it in your Dart code:

```dart
import 'package:cupertino_liquid_glass/cupertino_liquid_glass.dart';
```

## Components

### GlassEffectView

A container that renders its child within a translucent, blurred glass effect.

```dart
GlassEffectView(
  blurSigma: 10,
  opacity: 0.15,
  radius: Radius.circular(24),
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Glass Effect!'),
  ),
)
```

---

### GlassButton

A button widget that displays a glass effect with an optional icon and label.

```dart
GlassButton(
  label: Text('Glass Button'),
  onTap: () {},
)
```

---

### LabelIconRow

A row widget that displays an icon and a label, with customizable placement.

```dart
LabelIconRow(
  icon: Icon(Icons.star),
  label: Text('Starred'),
  iconPlacement: IconPlacement.left,
)
```

---

### GlassEffectContainerView

Groups multiple glass effect items for unified rendering and shared blur.

```dart
GlassEffectContainerView(
  items: [
    GlassEffectContainerViewItem(child: Text('Item 1')),
    GlassEffectContainerViewItem(child: Text('Item 2')),
  ],
  spacing: 12,
)
```

---

### LayoutRegion

A region that contains a main content area, optional sidebar, toolbar, and navigation bar.

```dart
LayoutRegion(
  content: Center(child: Text('Main Content')),
  sidebarContent: ListView(children: [Text('Sidebar')]),
  toolbar: Toolbar(children: [
    ToolbarGroup(children: [
      ToolbarItem(child: Icon(Icons.menu), onPressed: () {}),
    ]),
  ]),
)
```

---

### Sidebar

A floating glass-style sidebar, designed to be placed inside a `LayoutRegion`.

```dart
Sidebar(
  child: ListView(children: [Text('Sidebar Item')]),
)
```

---

### SplitView

A background visual that mirrors and blurs content behind the sidebar area.

```dart
SplitView(
  child: Center(child: Text('Split View Content')),
)
```

---

### Toolbar

A toolbar component that displays grouped toolbar items with shared glass effects.

```dart
Toolbar(
  children: [
    ToolbarGroup(children: [
      ToolbarItem(child: Icon(Icons.save), onPressed: () {}),
      ToolbarItem(child: Icon(Icons.delete), onPressed: () {}),
    ]),
  ],
)
```

---

### ToolbarItem

A clickable toolbar item that can optionally render with or without a border.

```dart
ToolbarItem(
  child: Icon(Icons.settings),
  onPressed: () {},
)
```

---

### BackgroundExtensionView

A background visual that mirrors and blurs content behind the sidebar area, simulating the floating-glass overlay effect.

```dart
BackgroundExtensionView(
  child: Center(child: Text('Background Extension')),
)
```

## Customization

Each component exposes properties to fine-tune the glass effect:

```dart
LiquidGlassCard(
    blur: 20.0,
    opacity: 0.7,
    borderRadius: BorderRadius.circular(16),
    child: ...
)
```

## Screenshots

<!-- Add screenshots here -->

## Roadmap & TODO

- [ ] Add more components (e.g., tabs, navigation bars)
- [ ] Improve accessibility support
- [ ] Provide more customization options

---

Contributions are welcome! Please open issues or submit pull requests.
