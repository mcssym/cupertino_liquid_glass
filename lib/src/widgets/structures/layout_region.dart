import 'package:cupertino_liquid_glass/cupertino_liquid_glass.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

/// A region that contains a main content area, optional sidebar, toolbar, and navigation bar.
class LayoutRegion extends StatefulWidget {
  /// Main content of the region.
  final Widget content;

  /// Whether to extend the content under the toolbar.
  final bool extendContentUnderToolbar;

  /// Whether to extend the content under the navigation bar.
  final bool extendContentUnderNavigationBar;

  /// Optional sidebar widget to render (floating panel).
  final Widget? sidebarContent;

  /// Controls whether the sidebar is visible.
  final bool isSidebarVisible;

  /// Width of the sidebar panel.
  final double sidebarWidth;

  final EdgeInsetsGeometry sidebarPadding;

  /// Optional toolbar widget to render at the top of the region.
  final PreferredSizeWidget? toolbar;

  /// Optional navigation bar widget to render at the bottom of the region.
  final PreferredSizeWidget? navigationBar;

  /// Optional custom controller.
  final LayoutRegionController? controller;

  const LayoutRegion({
    required this.content,
    this.sidebarContent,
    this.isSidebarVisible = false,
    this.sidebarWidth = 280,
    this.sidebarPadding = const EdgeInsets.all(12.0),
    this.controller,
    this.toolbar,
    this.navigationBar,
    this.extendContentUnderToolbar = false,
    this.extendContentUnderNavigationBar = false,
    super.key,
  });

  static LayoutRegionController? of(BuildContext context) {
    final _LayoutRegionInherited? inherited =
        context.dependOnInheritedWidgetOfExactType<_LayoutRegionInherited>();
    return inherited?.controller;
  }

  @override
  State<LayoutRegion> createState() => _LayoutRegionState();

  @override
  List<DiagnosticsNode> debugDescribeChildren() {
    final List<DiagnosticsNode> children = <DiagnosticsNode>[
      DiagnosticsProperty<Widget>('child', content),
    ];
    if (sidebarContent != null) {
      children.add(
        DiagnosticsProperty<Widget>('sidebarContent', sidebarContent),
      );
    } else {
      children.add(DiagnosticsNode.message('No sidebar provided'));
    }
    return children;
  }
}

class _LayoutRegionState extends State<LayoutRegion>
    with SingleTickerProviderStateMixin {
  late final LayoutRegionController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ??
        LayoutRegionController(
          sidebarSize: Size.fromWidth(
            widget.sidebarWidth + widget.sidebarPadding.horizontal,
          ),
          initiallyVisible: widget.isSidebarVisible,
        );
  }

  @override
  void didUpdateWidget(covariant LayoutRegion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSidebarVisible != oldWidget.isSidebarVisible) {
      if (widget.isSidebarVisible) {
        _controller.showSidebar();
      } else {
        _controller.hideSidebar();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final toolbar = widget.toolbar;
    final navigationBar = widget.navigationBar;

    var content = widget.content;
    if (widget.extendContentUnderToolbar == false && toolbar != null) {
      content = Padding(
        padding: EdgeInsets.only(top: toolbar.preferredSize.height),
        child: content,
      );
    }
    if (widget.extendContentUnderNavigationBar == false &&
        navigationBar != null) {
      content = Padding(
        padding: EdgeInsets.only(bottom: navigationBar.preferredSize.height),
        child: content,
      );
    }

    final statusBarHeight = MediaQuery.of(context).padding.top;
    final maxSidebarHeight = MediaQuery.of(context).size.height;

    return _LayoutRegionInherited(
      controller: _controller,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(child: content),
          if (toolbar != null)
            Positioned(top: statusBarHeight, left: 0, right: 0, child: toolbar),
          if (navigationBar != null)
            Positioned(bottom: 0, left: 0, right: 0, child: navigationBar),
          if (widget.sidebarContent != null)
            Positioned(
              top: 0,
              bottom: 0,
              left: 0,
              child: ValueListenableBuilder<bool>(
                valueListenable: _controller.isSidebarVisible,
                builder: (context, isVisible, child) {
                  if (!isVisible) {
                    return SizedBox.shrink();
                  }
                  return AnimatedOpacity(
                    opacity: isVisible ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    child: child,
                  );
                },
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: maxSidebarHeight,
                    minHeight: 200,
                  ),
                  child: Padding(
                    padding: widget.sidebarPadding.add(
                      EdgeInsets.only(top: statusBarHeight),
                    ),
                    child: Sidebar(
                      useSafeArea: false,
                      width: widget.sidebarWidth,
                      child: widget.sidebarContent!,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(
      DiagnosticsProperty<LayoutRegionController>(
        'controller',
        _controller,
        defaultValue: widget.controller,
      ),
    );
    properties.add(
      DoubleProperty('sidebarWidth', widget.sidebarWidth, defaultValue: 280.0),
    );
    properties.add(
      DiagnosticsProperty<bool>(
        'isSidebarVisible',
        widget.isSidebarVisible,
        defaultValue: false,
      ),
    );
  }
}

/// Internal widget that provides access to the layout controller via context.
class _LayoutRegionInherited extends InheritedWidget {
  final LayoutRegionController controller;

  const _LayoutRegionInherited({
    required this.controller,
    required super.child,
  });

  @override
  bool updateShouldNotify(covariant _LayoutRegionInherited oldWidget) {
    return controller != oldWidget.controller;
  }
}

/// Controller used by [LayoutRegion] to manage layout state and notify listeners.
class LayoutRegionController extends ChangeNotifier {
  final ValueNotifier<bool> _sidebarVisible = ValueNotifier(false);

  /// Current visibility state of the sidebar.
  ValueListenable<bool> get isSidebarVisible => _sidebarVisible;

  /// The static sidebar size. Can be overridden in [LayoutRegion].
  final Size sidebarSize;

  /// Position in global coordinates (used by [BackgroundExtensionView]).
  Offset _sidebarOffset = Offset.zero;

  /// Current position of the sidebar in global coordinates.
  Offset get sidebarPosition => _sidebarOffset;

  final List<void Function(LayoutChange)> _listeners = [];

  LayoutRegionController({
    required this.sidebarSize,
    bool initiallyVisible = true,
  }) {
    _sidebarVisible.value = initiallyVisible;
  }

  /// Show the sidebar.
  void showSidebar() {
    if (!_sidebarVisible.value) {
      _sidebarVisible.value = true;
      _notifyListeners(
        SidebarShowLayoutChange(size: sidebarSize, position: _sidebarOffset),
      );
      notifyListeners();
    }
  }

  /// Hide the sidebar.
  void hideSidebar() {
    if (_sidebarVisible.value) {
      _sidebarVisible.value = false;
      _notifyListeners(SidebarHideLayoutChange());
      notifyListeners();
    }
  }

  /// Toggle the sidebar visibility.
  void toggleSidebar() {
    if (_sidebarVisible.value) {
      hideSidebar();
    } else {
      showSidebar();
    }
  }

  void _addLayoutListener(void Function(LayoutChange) listener) {
    _listeners.add(listener);
  }

  void _removeLayoutListener(void Function(LayoutChange) listener) {
    _listeners.remove(listener);
  }

  void _notifyListeners(LayoutChange change) {
    for (final listener in _listeners) {
      listener(change);
    }
  }
}

/// Base class for layout changes triggered by a [LayoutRegion].
sealed class LayoutChange {}

/// Emitted when the sidebar is shown.
class SidebarShowLayoutChange extends LayoutChange {
  final Size size;
  final Offset position;

  SidebarShowLayoutChange({required this.size, required this.position});
}

/// Emitted when the sidebar is hidden.
class SidebarHideLayoutChange extends LayoutChange {}

/// A widget that listens to layout state changes from [LayoutRegion].
///
/// You can use this to adapt visuals based on sidebar visibility.
class LayoutRegionListener extends StatefulWidget {
  final Widget child;
  final void Function(LayoutChange change) onChange;

  const LayoutRegionListener({
    required this.child,
    required this.onChange,
    super.key,
  });

  @override
  State<LayoutRegionListener> createState() => _LayoutRegionListenerState();
}

class _LayoutRegionListenerState extends State<LayoutRegionListener> {
  LayoutRegionController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller?._removeLayoutListener(widget.onChange);

    _controller = LayoutRegion.of(context);
    _controller?._addLayoutListener(widget.onChange);
  }

  @override
  void dispose() {
    _controller?._removeLayoutListener(widget.onChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
