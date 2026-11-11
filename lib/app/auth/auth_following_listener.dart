import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthFollowingListener extends StatefulWidget {
  const AuthFollowingListener({super.key, required this.child});

  final Widget child;

  @override
  State<AuthFollowingListener> createState() => _AuthFollowingListenerState();
}

class _AuthFollowingListenerState extends State<AuthFollowingListener> {
  String? _lastRequestedUserId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _handleAuthState(context.read<AuthBloc>().state);
      }
    });
  }

  void _handleAuthState(AuthState state) {
    final followingBloc = context.read<FollowingBloc>();

    if (state is AuthAuthenticated) {
      final userId = state.user.id;

      if (_lastRequestedUserId == userId) return;

      _lastRequestedUserId = userId;

      followingBloc.add(LoadFollowingPreferences(userId: userId));
    } else if (state is AuthUnauthenticated || state is AuthAccountDeleted) {
      _lastRequestedUserId = null;
      followingBloc.add(const ClearFollowingPreferences());
    } else if (state is AuthFailure) {
      _lastRequestedUserId = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        _handleAuthState(state);
      },
      child: widget.child,
    );
  }
}
