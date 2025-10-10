import 'dart:async';

import 'package:auth_bloc/authentication/authentication_bloc.dart';
import 'package:auth_bloc/home/home.dart';
import 'package:auth_bloc/login/login.dart';
import 'package:auth_bloc/profile/profile.dart';
import 'package:auth_bloc/splash/splash_page.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class App extends StatelessWidget {
  const App({super.key, required this.authenticationRepository});

  final AuthenticationRepository authenticationRepository;
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: authenticationRepository,

      child: BlocProvider(
        create: (context) =>
            AuthenticationBloc(authRepository: authenticationRepository),
        child: AppView(),
      ),
    );
  }
}

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const SplashView()),
        GoRoute(path: '/login', builder: (context, state) => LoginPage()),
        GoRoute(path: '/home', builder: (context, state) => const HomePage()),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfilePage(),
        ),
      ],
      redirect: (context, state) {
        final authBloc = context.read<AuthenticationBloc>();
        final isAuthenticated = authBloc.state is Authenticated;
        final isUnauthenticated = authBloc.state is UnAuthenticated;

        final isOnLoginPage = state.matchedLocation == '/login';
        final isOnSplashPage = state.matchedLocation == '/';

        if (isUnauthenticated && !isOnLoginPage) {
          return '/login';
        }
        if (isAuthenticated && (isOnLoginPage || isOnSplashPage)) {
          return '/home';
        }

        if (isAuthenticated && !(isOnLoginPage || isOnSplashPage)) {
          return null;
        }
        return null;
      },
      refreshListenable: GoRouterRefreshStream(
        context.read<AuthenticationBloc>().stream,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Auth BLoC Example',
      routerConfig: _router,
    );
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
