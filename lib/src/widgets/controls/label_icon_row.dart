import 'package:flutter/src/foundation/diagnostics.dart';
import 'package:flutter/widgets.dart';

/// A row widget that displays an icon and a label, with customizable placement.
class LabelIconRow extends StatelessWidget {
  const LabelIconRow({
    super.key,
    this.icon,
    this.label,
    double? gap,
    this.iconPlacement,
  }) : gap = gap ?? 8.0,
       assert(
         icon != null || label != null,
         'You must provide either an icon or a label.',
       );

  /// The icon to display in the row.
  final Widget? icon;

  /// The label to display in the row.
  final Widget? label;

  /// The placement of the icon relative to the label.
  final IconPlacement? iconPlacement;

  /// The gap between the icon and label.
  final double gap;

  @override
  Widget build(BuildContext context) {
    // Determine system icon placement based on LTR or RTL
    final systemIconPlacement =
        Directionality.of(context) == TextDirection.ltr
            ? IconPlacement.left
            : IconPlacement.right;
    final effectiveIconPlacement = iconPlacement ?? systemIconPlacement;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: gap,
      children: [
        if (icon != null && effectiveIconPlacement == IconPlacement.left) icon!,
        if (label != null) label!,
        if (icon != null && effectiveIconPlacement == IconPlacement.right)
          icon!,
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<Widget>('icon', icon, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<Widget>('label', label, defaultValue: null),
    );
    properties.add(DoubleProperty('gap', gap, defaultValue: 8.0));
    properties.add(
      EnumProperty<IconPlacement>(
        'iconPlacement',
        iconPlacement,
        defaultValue: null,
      ),
    );
  }

  @override
  List<DiagnosticsNode> debugDescribeChildren() {
    final children = <DiagnosticsNode>[];
    if (icon != null) {
      children.add(DiagnosticsProperty<Widget>('icon', icon!));
    } else {
      children.add(DiagnosticsNode.message('No icon provided'));
    }
    if (label != null) {
      children.add(DiagnosticsProperty<Widget>('label', label!));
    } else {
      children.add(DiagnosticsNode.message('No label provided'));
    }
    return children;
  }
}

/// Defines the placement of the icon relative to the label.
enum IconPlacement {
  /// Icon is displayed to the left of the label.
  left,

  /// Icon is displayed to the right of the label.
  right,
}
