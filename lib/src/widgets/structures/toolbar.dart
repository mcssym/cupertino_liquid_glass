import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'glass_effect_container_view.dart';
import 'toolbar_item.dart';

/// A toolbar component that displays grouped [ToolbarItem]s with shared glass effects.
class Toolbar extends StatelessWidget {
  /// List of toolbar items to render.
  final List<ToolbarGroup> children;

  /// Horizontal spacing between items.
  final double? spacing;

  /// Corner radius for each item background.
  final Radius? radius;

  /// Shared tint color for toolbar background.
  final Color? tintColor;

  /// Main axis alignment for the row of glass elements.
  final MainAxisAlignment? mainAxisAlignment;

  const Toolbar({
    required this.children,
    this.spacing,
    this.radius,
    this.tintColor,
    this.mainAxisAlignment,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GlassEffectContainerView(
      spacing: spacing,
      radius: radius,
      tintColor: tintColor,
      mainAxisAlignment: mainAxisAlignment,
      items:
          children
              .map(
                (group) => GlassEffectContainerViewItem(
                  child: group,
                  flex: group.flex,
                ),
              )
              .toList(),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DoubleProperty('spacing', spacing, defaultValue: null));
    properties.add(
      DiagnosticsProperty<Radius>('radius', radius, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<Color>('tintColor', tintColor, defaultValue: null),
    );
  }

  @override
  List<DiagnosticsNode> debugDescribeChildren() {
    return children
        .map((child) => DiagnosticsProperty<ToolbarGroup>('child', child))
        .toList();
  }
}

class ToolbarGroup extends StatelessWidget {
  /// List of toolbar items to render.
  final List<Widget> children;

  /// Horizontal spacing between items.
  final double spacing;

  /// Flex factor for each item in the group.
  final int flex;

  const ToolbarGroup({
    required this.children,
    this.flex = 0,
    this.spacing = 0,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          children.length > 1
              ? const EdgeInsets.symmetric(horizontal: 8.0)
              : EdgeInsets.zero,
      child: Wrap(
        spacing: spacing,
        runSpacing: spacing,
        alignment: WrapAlignment.spaceEvenly,
        runAlignment: WrapAlignment.start,
        children: children,
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DoubleProperty('spacing', spacing, defaultValue: 0.0));
  }

  @override
  List<DiagnosticsNode> debugDescribeChildren() {
    return children
        .map((child) => DiagnosticsProperty<Widget>('child', child))
        .toList();
  }
}
