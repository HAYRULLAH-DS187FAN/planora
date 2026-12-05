import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/calendar/calendar_page.dart';
import '../../presentation/create/create_page.dart';
import '../../presentation/dashboard/dashboard_page.dart';
import '../../presentation/settings/settings_page.dart';
import '../../presentation/shell/app_shell.dart';
import '../../presentation/templates/templates_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
              path: '/', builder: (context, state) => const DashboardPage()),
          GoRoute(
              path: '/calendar',
              builder: (context, state) => const CalendarPage()),
          GoRoute(
              path: '/create', builder: (context, state) => const CreatePage()),
          GoRoute(
              path: '/templates',
              builder: (context, state) => const TemplatesPage()),
          GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsPage()),
        ],
      ),
    ],
  );
});
