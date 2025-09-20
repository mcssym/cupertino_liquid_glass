import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// A clickable toolbar item that can optionally render with or without a border.
class ToolbarItem extends StatelessWidget {
  /// The widget content of the toolbar item.
  final Widget child;

  /// The callback triggered on tap.
  final VoidCallback? onPressed;

  /// The callback triggered on long press.
  final VoidCallback? onLongPress;

  /// Creates a toolbar item with the specified [child] and an optional [onPressed] callback.
  const ToolbarItem({
    required this.child,
    this.onPressed,
    this.onLongPress,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      onLongPress: onLongPress,
      child: child,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<Widget>('child', child));
    properties.add(
      DiagnosticsProperty<VoidCallback>(
        'onPressed',
        onPressed,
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
  }
}

enum ToolbarIconLabelPosition {
  /// Icon is displayed above the label.
  top,

  /// Icon is displayed below the label.
  bottom,

  /// Icon is displayed to the left of the label.
  left,

  /// Icon is displayed to the right of the label.
  right,
}

class ToolbarIconItem extends StatelessWidget {
  /// Creates a toolbar item with an icon and label.
  const ToolbarIconItem({
    super.key,
    this.icon,
    this.label,
    this.onPressed,
    this.color,
    this.iconSize,
    this.labelPosition = ToolbarIconLabelPosition.bottom,
  }) : assert(
         icon != null || label != null,
         'You must provide either an icon or a label.',
       );

  /// The icon to display in the toolbar item.
  ///
  /// Its theme is determined by the current [IconTheme] in the context.
  final IconData? icon;

  /// The label text to display alongside the icon.
  ///
  /// Its theme is determined by the current [TextTheme] in the context.
  final String? label;

  /// The color of the icon and label.
  final Color? color;

  final double? iconSize;

  /// The callback triggered when the item is pressed.
  final VoidCallback? onPressed;

  /// The position of the label relative to the icon.
  final ToolbarIconLabelPosition labelPosition;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final minSize = (iconSize ?? iconTheme.size ?? 24) * 2 + 8; // 8 for padding
    return ToolbarItem(
      onPressed: onPressed,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: minSize, minHeight: minSize),
        child: Wrap(
          alignment: _resolveAlignment(),
          crossAxisAlignment: WrapCrossAlignment.center,
          runAlignment: WrapAlignment.center,
          direction: _direction,
          children: [
            if (icon != null)
              Icon(
                icon,
                size: iconSize ?? iconTheme.size,
                color: color ?? iconTheme.color,
              ),
            if (icon != null && label?.isNotEmpty == true)
              const SizedBox(height: 4),
            if (label != null)
              Text(
                label!,
                style: (TextTheme.of(context).labelSmall ??
                        TextStyle(fontSize: 12))
                    .copyWith(color: color),
              ),
          ],
        ),
      ),
    );
  }

  WrapAlignment _resolveAlignment() {
    switch (labelPosition) {
      case ToolbarIconLabelPosition.top:
        return WrapAlignment.center;
      case ToolbarIconLabelPosition.bottom:
        return WrapAlignment.center;
      case ToolbarIconLabelPosition.left:
        return WrapAlignment.start;
      case ToolbarIconLabelPosition.right:
        return WrapAlignment.end;
    }
  }

  Axis get _direction {
    switch (labelPosition) {
      case ToolbarIconLabelPosition.top:
      case ToolbarIconLabelPosition.bottom:
        return Axis.vertical;
      case ToolbarIconLabelPosition.left:
      case ToolbarIconLabelPosition.right:
        return Axis.horizontal;
    }
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<IconData>('icon', icon, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<String>('label', label, defaultValue: null),
    );
    properties.add(
      DiagnosticsProperty<VoidCallback>(
        'onPressed',
        onPressed,
        defaultValue: null,
      ),
    );
    properties.add(
      EnumProperty<ToolbarIconLabelPosition>(
        'labelPosition',
        labelPosition,
        defaultValue: ToolbarIconLabelPosition.bottom,
      ),
    );
  }
}
