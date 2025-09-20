import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

import 'layout_region.dart';

/// A background visual that mirrors and blurs content behind the sidebar area
/// when it is shown, simulating the floating-glass overlay effect from macOS.
///
/// Must be placed inside a [LayoutRegion] subtree.
class BackgroundExtensionView extends StatefulWidget {
  /// The widget to display inside the background extension.
  final Widget child;

  /// Optional background widget to render behind the child.
  final Widget? background;

  /// Whether to automatically adjust the background when the sidebar visibility changes.
  final bool automaticallyAdjustsOnSidebar;

  const BackgroundExtensionView({
    required this.child,
    super.key,
    this.automaticallyAdjustsOnSidebar = true,
    this.background,
  });

  @override
  State<BackgroundExtensionView> createState() =>
      _BackgroundExtensionViewState();
}

class _BackgroundExtensionViewState extends State<BackgroundExtensionView> {
  bool _isSidebarVisible = false;
  Size _size = Size.zero;

  void _handleChange(LayoutChange change) {
    if (!widget.automaticallyAdjustsOnSidebar) {
      return;
    }

    if (change is SidebarShowLayoutChange) {
      setState(() {
        _isSidebarVisible = true;
        _size = change.size;
      });
    } else if (change is SidebarHideLayoutChange) {
      setState(() {
        _isSidebarVisible = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutRegionListener(
      onChange: _handleChange,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (widget.background != null)
            Positioned.fill(child: widget.background!),
          if (_isSidebarVisible)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: _size.width,
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
          widget.child,
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(
      DiagnosticsProperty<bool>(
        'automaticallyAdjustsOnSidebarChange',
        widget.automaticallyAdjustsOnSidebar,
        defaultValue: true,
      ),
    );
  }
}
