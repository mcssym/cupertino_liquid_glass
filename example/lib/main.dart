import 'package:cupertino_liquid_glass/cupertino_liquid_glass.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(title: 'Apple Liquid Glass', home: const _MyHomePage());
  }
}

const _images = [
  "https://images.hdqwalls.com/wallpapers/beautiful-scenery.jpg",
  "https://cdn.wallpapersafari.com/16/69/rcj6Cz.jpg",
  "https://i.pinimg.com/originals/54/03/09/540309aca45c69cab3f32757ce247577.jpg",
  "https://wallpapercave.com/wp/wp4600553.jpg",
  "https://i.pinimg.com/originals/55/92/a0/5592a01a19886f9efa1f06f87dbc7e1b.jpg",
];

class _MyHomePage extends StatelessWidget {
  const _MyHomePage();

  @override
  Widget build(BuildContext context) {
    final imageUrl = _images[DateTime.now().second % _images.length];
    return GlassEffectViewTheme(
      data: GlassEffectViewThemeData(tintColor: Colors.white),
      child: CupertinoPageScaffold(
        child: LayoutRegion(
          toolbar: PreferredSize(
            preferredSize: Size.fromHeight(80),
            child: _TopBar(),
          ),
          extendContentUnderToolbar: true,
          extendContentUnderNavigationBar: true,
          navigationBar: PreferredSize(
            preferredSize: Size.fromHeight(80),
            child: _BottomBar(),
          ),
          sidebarContent: _Sidebar(),
          content: BackgroundExtensionView(
            automaticallyAdjustsOnSidebar: true,
            background: Image.network(imageUrl, fit: BoxFit.cover),
            child: _Content(),
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 128)),
        SliverToBoxAdapter(
          child: ColoredBox(
            color: colorScheme.surface,
            child: SplitView(
              automaticallyAdjustsOnSidebar: isLandscape,
              useSafeArea: false,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text('Welcome ', style: TextStyle(fontSize: 32)),
                    SizedBox(height: 16),
                    Text(
                      'This is a demonstration of the Apple Liquid Glass effect'
                      ' using Flutter widgets.'
                      ' You can customize the sidebar, toolbar, and content.'
                      ' The background image changes every second.'
                      ' Enjoy the fluid and glassy UI!'
                      ' Swipe left to open the sidebar.'
                      ' Tap the icons below to interact with the app.'
                      ' This example showcases the use of Cupertino widgets,'
                      ' Liquid Glass effects, and custom layouts.'
                      ' The Liquid Glass widgets presented here are: \n'
                      ' - SplitView: to separate page content and sidebar \n'
                      ' - BackgroundExtensionView: to create a background effect \n'
                      ' - Sidebar: to create a floating sidebar \n'
                      ' - TopBar and BottomBar: to create a toolbar and navigation bar \n'
                      ' - GlassEffectView: to create the glass effect \n',
                      textAlign: TextAlign.start,
                      style: TextStyle(fontSize: 16),
                    ),
                    GlassButton(
                      tintColor: colorScheme.onSurface,
                      controlSize: ControlSize.small,
                      tintProminence: TintProminence.secondary,
                      onTap: () {
                        LayoutRegion.of(context)?.showSidebar();
                      },
                      label: Text('Show Sidebar'),
                    ),
                    SizedBox(height: 8),
                    GlassButton(
                      tintColor: colorScheme.onSurface,
                      controlSize: ControlSize.large,
                      onTap: () {
                        LayoutRegion.of(context)?.hideSidebar();
                      },
                      label: Text('Hide Sidebar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16.0),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isLandscape ? 3 : 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              return GlassEffectView(
                radius: Radius.circular(16),
                child: Center(
                  child: Text(
                    'Item ${index + 1}',
                    style: TextStyle(color: Colors.white70, fontSize: 24),
                  ),
                ),
              );
            }, childCount: 6),
          ),
        ),
      ],
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  LayoutRegion.of(context)?.hideSidebar();
                },
                icon: Icon(CupertinoIcons.arrow_left, size: 16),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              CupertinoListTile(
                leading: Icon(CupertinoIcons.person),
                title: Text('Profile'),
                onTap: () {
                  // Action when profile is tapped
                },
              ),
              CupertinoListTile(
                leading: Icon(CupertinoIcons.settings),
                title: Text('Settings'),
                onTap: () {
                  // Action when settings is tapped
                },
              ),
              CupertinoListTile(
                leading: Icon(CupertinoIcons.info),
                title: Text('About'),
                onTap: () {
                  // Action when about is tapped
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Toolbar(
        spacing: 12,
        radius: Radius.circular(32),
        children: [
          ToolbarGroup(
            flex: 0,
            children: [
              ToolbarIconItem(
                icon: CupertinoIcons.sidebar_left,
                iconSize: 16,
                onPressed: () {
                  LayoutRegion.of(context)?.toggleSidebar();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Toolbar(
        spacing: 12,
        radius: Radius.circular(32),
        children: [
          ToolbarGroup(
            flex: 1,
            children: [
              ToolbarIconItem(
                icon: CupertinoIcons.house_fill,
                label: 'Home',
                onPressed: () {
                  // Action when home button is pressed
                },
              ),
              ToolbarIconItem(
                icon: CupertinoIcons.square_grid_2x2_fill,
                label: 'News',
                onPressed: () {
                  // Action when search button is pressed
                },
              ),
              ToolbarIconItem(
                icon: CupertinoIcons.dot_radiowaves_left_right,
                label: 'Radio',
                onPressed: () {
                  // Action when settings button is pressed
                },
              ),
              ToolbarIconItem(
                icon: CupertinoIcons.music_albums,
                label: 'Albums',
                onPressed: () {
                  // Action when albums button is pressed
                },
              ),
            ],
          ),
          ToolbarGroup(
            flex: 0,
            children: [
              ToolbarIconItem(
                icon: CupertinoIcons.search,
                onPressed: () {
                  // Action when search button is pressed
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
