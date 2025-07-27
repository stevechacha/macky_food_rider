import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final String title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final bool showAppBar;

  const AppScaffold({
    super.key,
    required this.body,
    this.title = '',
    this.actions,
    this.floatingActionButton,
    this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: showAppBar
            ? AppBar(
                title: Text(title),
                actions: actions,
                elevation: 0,
                backgroundColor: AppTheme.surface,
                foregroundColor: AppTheme.textPrimary,
              )
            : null,
        body: SafeArea(
          child: body,
        ),
        floatingActionButton: floatingActionButton,

      ),
    );
  }
} 