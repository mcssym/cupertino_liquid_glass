import 'package:cupertino_liquid_glass/src/widgets/controls/label_icon_row.dart';
import 'package:cupertino_liquid_glass/src/widgets/glass_effect_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/diagnostics.dart';

/// A button widget that displays a glass effect with an optional icon and label.
class GlassButton extends StatelessWidget {
  /// Creates a [GlassButton] with the specified properties.
  ///
  /// You can provide either an [icon] or a [label] or both.
  const GlassButton({
    super.key,
    this.icon,
    this.label,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.controlSize = ControlSize.medium,
    this.tintProminence,
    this.tintColor,
    this.iconPlacement,
    this.iconGap,
  }) : assert(
         (icon == null && label != null),
         'Either icon or label must be provided, but not both.',
       );

  /// The icon to display in the button.
  final Widget? icon;

  /// The label to display in the button.
  final Widget? label;

  /// Callback triggered when the button is tapped.
  final VoidCallback? onTap;

  /// Callback triggered when the button is double tapped.
  final VoidCallback? onDoubleTap;

  /// Callback triggered when the button is long pressed.
  final VoidCallback? onLongPress;

  /// The size of the button, which determines its height and border shape.
  final ControlSize controlSize;

  /// The prominence of the tint color applied to the glass effect.
  final TintProminence? tintProminence;

  /// The tint color applied to the glass effect.
  final Color? tintColor;

  /// The placement of the icon relative to the label.
  final IconPlacement? iconPlacement;

  /// The gap between the icon and label, if both are provided.
  final double? iconGap;

  @override
  Widget build(BuildContext context) {
    final shape = _shapeForControlSize(controlSize);
    final height = _heightForControlSize(controlSize);
    final radius =
        shape == BorderShape.capsule
            ? Radius.circular(height / 2)
            : const Radius.circular(8);

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      onDoubleTap: onDoubleTap,
      child: GlassEffectView(
        radius: radius,
        tintColor: tintColor,
        tintProminence: tintProminence,
        child: SizedBox(
          height: height,
          child: Center(
            child: LabelIconRow(
              icon: icon,
              label: label,
              iconPlacement: iconPlacement,
              gap: iconGap,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(
      DiagnosticsProperty<VoidCallback>('onTap', onTap, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<VoidCallback>(
        'onDoubleTap',
        onDoubleTap,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<VoidCallback>(
        'onLongPress',
        onLongPress,
        defaultValue: null,
      ),
    );
    properties.add(
      EnumProperty<ControlSize>(
        'controlSize',
        controlSize,
        defaultValue: ControlSize.medium,
      ),
    );
    properties.add(
      EnumProperty<TintProminence>(
        'tintProminence',
        tintProminence,
        defaultValue: null,
      ),
    );
    properties.add(
      DiagnosticsProperty<Color>('tintColor', tintColor, defaultValue: null),
    );
    properties.add(
      EnumProperty<IconPlacement>(
        'iconPlacement',
        iconPlacement,
        defaultValue: null,
      ),
    );
    properties.add(
      DoubleProperty('iconGap', iconGap ?? 8.0, defaultValue: 8.0),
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

/// Defines the border shape used in controls based on size or design intent.
enum BorderShape { capsule, rounded }

/// Represents the standard control sizes used in Liquid Glass.
enum ControlSize { mini, small, medium, large, extraLarge }

BorderShape _shapeForControlSize(ControlSize size) {
  switch (size) {
    case ControlSize.large:
    case ControlSize.extraLarge:
      return BorderShape.capsule;
    default:
      return BorderShape.rounded;
  }
}

double _heightForControlSize(ControlSize size) {
  switch (size) {
    case ControlSize.mini:
      return 28;
    case ControlSize.small:
      return 32;
    case ControlSize.medium:
      return 38;
    case ControlSize.large:
      return 44;
    case ControlSize.extraLarge:
      return 52;
  }
}
