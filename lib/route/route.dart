import 'package:flutter/material.dart';
import 'package:fluttter_simple_workspace/features/splash/pages/splash_page.dart';
import 'package:fluttter_simple_workspace/route/scaffold_with_nav.dart';
import 'package:fluttter_simple_workspace/util/fkey.dart';
import 'package:go_router/go_router.dart';

/// 라우트 타입
/// [root] : 루트 라우트
/// [branch] : 브랜치 라우트
enum RouteType { root, branch }

enum AppRoute {
  splash(routeType: RouteType.root),
  home(routeType: RouteType.root),
  detail(),
  my(routeType: RouteType.root);

  final RouteType routeType;

  const AppRoute({this.routeType = RouteType.branch});

  String get path {
    if (routeType == RouteType.root) return '/$name';
    return name;
  }
}

class AppRouter {
  static final List<RouteBase> _routes = [_splashRoute, _shellRoute];

  /// 라우트
  static final GoRouter routerConfig = GoRouter(
    initialLocation: AppRoute.splash.path,
    navigatorKey: FKey.rootNavigatorKey,
    observers: [],
    debugLogDiagnostics: true,
    redirect: null,
    routes: _routes,
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );

  /// 라우트 생성 함수
  static GoRoute _goRoute(
    AppRoute route, {
    required Widget Function(BuildContext, GoRouterState) builder,
    List<RouteBase> routes = const [],
    GlobalKey<NavigatorState>? parentNavigatorKey,
  }) {
    return GoRoute(
      parentNavigatorKey: parentNavigatorKey,
      path: route.path,
      name: route.name,
      pageBuilder: (context, state) {
        return MaterialPage(key: state.pageKey, child: builder(context, state));
      },
      routes: routes,
    );
  }

  /// splash
  static final GoRoute _splashRoute = _goRoute(
    AppRoute.splash,
    builder: (context, state) {
      return const SplashPage();
    },
  );

  /// shellroute
  static final StatefulShellRoute _shellRoute = StatefulShellRoute.indexedStack(
    branches: <StatefulShellBranch>[_homeBranch, _myBranch],
    builder: (context, state, navigationShell) =>
        ScaffoldWithNav(navigationShell: navigationShell),
  );

  /// home
  static final StatefulShellBranch _homeBranch = StatefulShellBranch(
    navigatorKey: FKey.getShellNavigatorKey(0),
    routes: [
      _goRoute(
        AppRoute.home,
        builder: (context, state) {
          return const SizedBox.shrink();
        },
        routes: [
          _goRoute(
            AppRoute.detail,
            builder: (context, state) {
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    ],
  );

  /// my
  static final StatefulShellBranch _myBranch = StatefulShellBranch(
    navigatorKey: FKey.getShellNavigatorKey(1),
    routes: [
      _goRoute(
        AppRoute.my,
        builder: (context, state) {
          return const SizedBox.shrink();
        },
      ),
    ],
  );
}
