import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'layout_region.dart';

/// A background visual that mirrors and blurs content behind the sidebar area
/// when it is shown, simulating the floating-glass overlay effect from macOS.
///
/// Must be placed inside a [LayoutRegion] subtree.
class SplitView extends StatefulWidget {
  /// The widget to display inside the background extension.
  final Widget child;

  /// Whether to automatically adjust the background when the sidebar visibility changes.
  final bool automaticallyAdjustsOnSidebar;

  /// Whether to use a [SafeArea] to adjust the padding.
  final bool useSafeArea;

  const SplitView({
    required this.child,
    super.key,
    this.automaticallyAdjustsOnSidebar = true,
    this.useSafeArea = true,
  });

  @override
  State<SplitView> createState() => _SplitViewState();
}

class _SplitViewState extends State<SplitView> {
  Size _size = Size.zero;

  void _handleChange(LayoutChange change) {
    if (!widget.automaticallyAdjustsOnSidebar) {
      return;
    }

    if (change is SidebarShowLayoutChange) {
      setState(() {
        _size = change.size;
      });
    } else if (change is SidebarHideLayoutChange) {
      setState(() {
        _size = Size.zero;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = AnimatedPadding(
      padding: EdgeInsets.only(left: _size.width),
      duration: Durations.medium1,
      child: widget.child,
    );
    final child = widget.useSafeArea ? SafeArea(child: content) : content;
    return LayoutRegionListener(onChange: _handleChange, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(
      DiagnosticsProperty<bool>(
        'automaticallyAdjustsOnSidebar',
        widget.automaticallyAdjustsOnSidebar,
        defaultValue: true,
      ),
    );
  }
}
