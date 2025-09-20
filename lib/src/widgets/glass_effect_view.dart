import 'package:cupertino_liquid_glass/src/helpers/ui_helpers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

/// A container that renders its child within a translucent, blurred glass effect.
///
/// This widget simulates the Liquid Glass material introduced in macOS Tahoe.
/// It supports adaptive tint color and configurable corner radius.
class GlassEffectView extends StatelessWidget {
  /// The widget to display inside the glass effect.
  final Widget child;

  /// The blur radius applied to the glass effect. Default is 3.0.
  final double? blurSigma;

  /// The opacity of the glass effect. Default is 0.075.
  final double? opacity;

  /// The base tint color for the glass. Ignored if [tintProminence] is [TintProminence.none].
  ///
  /// If null, defaults to white.
  final Color? tintColor;

  /// The corner radius applied to the glass surface.
  /// If null, defaults to a circular radius of 20.
  final Radius? radius;

  /// Defines the visual weight of the tint color.
  ///
  /// If null, defaults to [TintProminence.automatic].
  final TintProminence tintProminence;

  /// The size of the glass effect. If null, the size will be determined by the child.
  final Size? size;

  /// Whether this glass effect is part of a shared [LiquidGlassLayer].
  final bool inLayer;

  const GlassEffectView({
    super.key,
    required this.child,
    this.blurSigma,
    this.opacity,
    this.tintColor,
    this.radius,
    TintProminence? tintProminence,
    this.size,
    this.inLayer = false,
  }) : tintProminence = tintProminence ?? TintProminence.automatic;

  @override
  Widget build(BuildContext context) {
    final data = GlassEffectViewTheme.resolve(
      context,
      blurSigma: this.blurSigma,
      opacity: this.opacity,
      tintColor: this.tintColor,
      radius: this.radius,
    );
    final blurSigma = data.blurSigma;
    final opacity = data.opacity;
    final tintColor = data.tintColor;
    final radius = data.radius;

    const padding = EdgeInsets.all(2.0);

    final effectiveTintColor = _resolveProminentTint(context, tintColor);
    final effectiveTextColor = _resolveProminentOnTint(
      context,
      effectiveTintColor,
    );

    final theme = Theme.of(context);
    final textTheme = theme.textTheme.apply(
      bodyColor: effectiveTextColor,
      displayColor: effectiveTextColor,
      decorationColor: effectiveTextColor,
    );

    late final widget;
    if (inLayer) {
      widget = LiquidGlass.inLayer(
        glassContainsChild: false,
        shape: LiquidRoundedSuperellipse(borderRadius: radius),
        child: child,
      );
    } else {
      widget = LiquidGlass(
        glassContainsChild: false,
        settings: LiquidGlassSettings(
          glassColor: effectiveTintColor.withAlpha(opacity.alpha),
          blur: blurSigma,
        ),
        shape: LiquidRoundedSuperellipse(borderRadius: radius),
        child: child,
      );
    }

    return Theme(
      data: theme.copyWith(textTheme: textTheme),
      child: IconTheme(
        data: IconThemeData(color: effectiveTextColor),
        child: Padding(padding: padding, child: widget),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('blurSigma', blurSigma, defaultValue: 3.0));
    properties.add(DoubleProperty('opacity', opacity, defaultValue: 0.075));
    properties.add(
      DiagnosticsProperty<Color>(
        'tintColor',
        tintColor,
        defaultValue: Colors.white,
      ),
    );
    properties.add(
      DiagnosticsProperty<Radius>(
        'radius',
        radius,
        defaultValue: const Radius.circular(20),
      ),
    );
    properties.add(
      EnumProperty<TintProminence>(
        'tintProminence',
        tintProminence,
        defaultValue: TintProminence.automatic,
      ),
    );
    properties.add(DiagnosticsProperty<Size>('size', size, defaultValue: null));
  }

  Color _resolveProminentTint(BuildContext context, Color tintColor) {
    switch (tintProminence) {
      case TintProminence.none:
        return Colors.transparent;
      case TintProminence.secondary:
        return Theme.of(context).colorScheme.secondary;
      case TintProminence.primary:
        return Theme.of(context).colorScheme.primary;
      case TintProminence.automatic:
        return tintColor;
    }
  }

  Color _resolveProminentOnTint(BuildContext context, Color tintColor) {
    switch (tintProminence) {
      case TintProminence.none:
        return Colors.transparent;
      case TintProminence.secondary:
        return Theme.of(context).colorScheme.onSecondary;
      case TintProminence.primary:
        return Theme.of(context).colorScheme.onPrimary;
      case TintProminence.automatic:
        return _getBestTextColor(tintColor);
    }
  }

  Color _getBestTextColor(Color backgroundColor) {
    // Calculate luminance (0.0 - dark, 1.0 - light)
    final luminance = backgroundColor.computeLuminance();

    // Return black or white based on contrast threshold
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

/// Controls the intensity of tint color applied to controls using Liquid Glass.
///
/// Based on macOS Tahoe’s NSTintProminence, this helps signal visual hierarchy.
enum TintProminence {
  /// Automatically determine prominence based on platform context.
  automatic,

  /// No tint – completely transparent or minimal background.
  none,

  /// Subtle tint used for secondary or less important actions.
  secondary,

  /// Strongest tint, for primary or default actions.
  primary,
}

/// Theme data for the [GlassEffectView] widget.
class GlassEffectViewThemeData {
  /// The default blur sigma for the glass effect.
  final double blurSigma;

  /// The default opacity of the glass effect.
  final double opacity;

  /// The default tint color for the glass effect.
  final Color tintColor;

  /// The default corner radius for the glass effect.
  final Radius radius;

  const GlassEffectViewThemeData({
    this.blurSigma = 3.0,
    this.opacity = 0.075,
    this.tintColor = Colors.white,
    this.radius = const Radius.circular(20),
  });
}

/// Widget that provides a theme for [GlassEffectView].
class GlassEffectViewTheme extends InheritedWidget {
  /// The theme data for the glass effect view.
  final GlassEffectViewThemeData data;

  /// Creates a [GlassEffectViewTheme] with the given [data].
  const GlassEffectViewTheme({
    required this.data,
    required super.child,
    super.key,
  });

  @override
  bool updateShouldNotify(GlassEffectViewTheme oldWidget) =>
      oldWidget.data != data;

  /// Retrieves the current theme data from the nearest [GlassEffectViewTheme].
  static GlassEffectViewThemeData of(BuildContext context) {
    final theme =
        context.dependOnInheritedWidgetOfExactType<GlassEffectViewTheme>();
    return theme?.data ?? const GlassEffectViewThemeData();
  }

  /// Retrieves the current theme data from the nearest [GlassEffectViewTheme].
  static GlassEffectViewThemeData resolve(
    BuildContext context, {
    double? blurSigma,
    double? opacity,
    Color? tintColor,
    Radius? radius,
  }) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final theme =
        context.dependOnInheritedWidgetOfExactType<GlassEffectViewTheme>();
    final defaultTintColor =
        brightness == Brightness.light ? Colors.black12 : Colors.white;

    return GlassEffectViewThemeData(
      blurSigma: blurSigma ?? theme?.data.blurSigma ?? 3.0,
      opacity: opacity ?? theme?.data.opacity ?? 0.075,
      tintColor: tintColor ?? theme?.data.tintColor ?? defaultTintColor,
      radius: radius ?? theme?.data.radius ?? const Radius.circular(20),
    );
  }
}
