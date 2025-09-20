import 'package:cupertino_liquid_glass/src/helpers/ui_helpers.dart';
import 'package:flutter/src/foundation/diagnostics.dart';
import 'package:flutter/widgets.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../glass_effect_view.dart';

/// A container that groups multiple [GlassEffectView] widgets for unified rendering.
///
/// Ensures visual consistency and optimizes performance by sharing the same blur layer.
class GlassEffectContainerView extends StatelessWidget {
  /// The child widgets to group under the shared glass effect.
  final List<GlassEffectContainerViewItem> items;

  /// Horizontal spacing between grouped elements.
  final double spacing;

  /// Corner radius applied to each glass element.
  final Radius? radius;

  /// Shared tint color used across all elements.
  final Color? tintColor;

  /// Main axis alignment for the row of glass elements.
  final MainAxisAlignment? mainAxisAlignment;

  const GlassEffectContainerView({
    required this.items,
    double? spacing,
    this.radius,
    this.tintColor,
    this.mainAxisAlignment,
    super.key,
  }) : spacing = spacing ?? 8.0,
       assert(items.length > 0, 'children must not be empty');

  @override
  Widget build(BuildContext context) {
    final data = GlassEffectViewTheme.resolve(
      context,
      tintColor: tintColor,
      radius: radius,
    );
    return LiquidGlassLayer(
      settings: LiquidGlassSettings(
        glassColor: data.tintColor.withAlpha(data.opacity.alpha),
        blur: data.blurSigma,
      ),
      child: Row(
        spacing: spacing,
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
        children:
            items
                .map(
                  (item) => Flexible(
                    flex: item.flex,
                    fit: FlexFit.tight,
                    child: GlassEffectView(
                      radius: radius,
                      tintColor: tintColor,
                      inLayer: true,
                      child: item.child,
                    ),
                  ),
                )
                .toList(),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('spacing', spacing, defaultValue: 8.0));
    properties.add(
      DiagnosticsProperty<Radius>('radius', radius, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<Color>('tintColor', tintColor, defaultValue: null),
    );
  }

  @override
  List<DiagnosticsNode> debugDescribeChildren() {
    return items
        .map((item) => DiagnosticsProperty<Widget>('child', item.child))
        .toList();
  }
}

class GlassEffectContainerViewItem {
  final Widget child;
  final int flex;
  const GlassEffectContainerViewItem({required this.child, this.flex = 1});
}
