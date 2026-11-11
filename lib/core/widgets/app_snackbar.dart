import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:flutter/material.dart';

class AppSnackbar implements SnackbarService {
  const AppSnackbar();

  static OverlayEntry? _currentEntry;

  @override
  Future<void> showSuccess(BuildContext context, String message) {
    return _show(
      context: context,
      message: message,
      backgroundColor: context.colors.surfaceDefault,
      icon: Icon(AppIcons.task, color: context.colors.primary),
    );
  }

  @override
  Future<void> showError(BuildContext context, String message) {
    return _show(
      context: context,
      message: message,
      backgroundColor: context.colors.surfaceDefault,
      icon: Icon(AppIcons.errorOutline, color: context.colors.statusError),
    );
  }

  Future<void> _show({
    required BuildContext context,
    required String message,
    required Color backgroundColor,
    required Icon icon,
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);

    final visibleCompleter = Completer<void>();

    _currentEntry?.remove();

    late final OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) => _TopSnackbar(
        message: message,
        icon: icon,
        backgroundColor: backgroundColor,
        onVisible: () {
          if (!visibleCompleter.isCompleted) {
            visibleCompleter.complete();
          }
        },
        onDismissed: () {
          if (_currentEntry == entry) {
            _currentEntry = null;
          }
          entry.remove();
        },
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);

    return visibleCompleter.future;
  }
}

class _TopSnackbar extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final VoidCallback onVisible;
  final VoidCallback onDismissed;
  final Icon icon;

  const _TopSnackbar({
    required this.message,
    required this.backgroundColor,
    required this.onVisible,
    required this.onDismissed,
    required this.icon,
  });

  @override
  State<_TopSnackbar> createState() => __TopSnackbarState();
}

class __TopSnackbarState extends State<_TopSnackbar> {
  bool _isVisible = false;
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _isVisible = true);
        widget.onVisible();
      }
    });
    _dismissTimer = Timer(const Duration(seconds: 3), () async {
      if (!mounted) return;
      setState(() => _isVisible = false);
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (mounted) {
        widget.onDismissed();
      }
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Positioned(
      top: mediaQuery.padding.top + AppSpacing.sm,
      left: AppSpacing.md,
      right: AppSpacing.md,
      child: SafeArea(
        top: false,
        bottom: false,
        child: AnimatedSlide(
          offset: _isVisible ? Offset.zero : const Offset(0, -0.35),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: _isVisible ? 1 : 0,
            duration: const Duration(milliseconds: 220),
            child: Material(
              color: widget.backgroundColor,
              elevation: 8,
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.s14),
                child: Row(
                  spacing: AppSpacing.s12,
                  children: [
                    widget.icon,
                    Expanded(
                      child: Text(
                        widget.message,
                        style: AppFontStyle.bodySmall.copyWith(color: context.colors.contentPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
