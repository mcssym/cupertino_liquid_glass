import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../glass_effect_view.dart';

/// A floating glass-style sidebar, designed to be placed inside [LayoutRegion].
///
/// This widget is intended to be rendered as an overlay aligned to the left,
/// and can be shown/hidden dynamically with animation from [LayoutRegion].
class Sidebar extends StatelessWidget {
  /// Content inside the sidebar.
  final Widget child;

  /// Optional width (defaults to 280).
  final double width;

  /// Whether to wrap the child in a [SafeArea] for padding.
  final bool useSafeArea;

  /// Optional tint color for the background glass.
  final Color? tintColor;

  /// Optional blur sigma for the background glass effect.
  final double? blurSigma;

  /// Visual intensity of the background tint.
  final TintProminence tintProminence;

  /// Creates a [Sidebar] with the specified properties.
  const Sidebar({
    required this.child,
    this.width = 280,
    this.useSafeArea = true,
    this.tintColor,
    this.blurSigma,
    this.tintProminence = TintProminence.automatic,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final Widget content = GlassEffectView(
      blurSigma: blurSigma ?? 10,
      tintColor: tintColor,
      tintProminence: tintProminence,
      child: useSafeArea ? SafeArea(child: child) : child,
    );

    return SizedBox(width: width, child: content);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DoubleProperty('width', width, defaultValue: 280.0));
    properties.add(
      DiagnosticsProperty<bool>('useSafeArea', useSafeArea, defaultValue: true),
    );
    properties.add(
      DiagnosticsProperty<Color>('tintColor', tintColor, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<TintProminence>(
        'tintProminence',
        tintProminence,
        defaultValue: TintProminence.automatic,
      ),
    );
  }
}
