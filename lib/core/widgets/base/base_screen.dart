import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../constants/app_colors.dart';

abstract class BaseScreen extends StatelessWidget {
  const BaseScreen({super.key});

  String get screenName;

  PreferredSizeWidget? get appBar => null;
  Widget? get bottomNavigationBar => null;
  Widget? get floatingActionButton => null;
  List<Widget>? get persistentFooterButtons => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: appBar,
      body: SafeArea(
        child: buildBody(context),
      ),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      persistentFooterButtons: persistentFooterButtons,
    );
  }

  Widget buildBody(BuildContext context);
}

abstract class BaseStatefulScreen extends StatefulWidget {
  const BaseStatefulScreen({super.key});

  String get screenName;

  PreferredSizeWidget? get appBar => null;
  Widget? get bottomNavigationBar => null;
  Widget? get floatingActionButton => null;
  List<Widget>? get persistentFooterButtons => null;

  @override
  BaseStatefulScreenState createState();
}

abstract class BaseStatefulScreenState<T extends BaseStatefulScreen> extends State<T> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: widget.appBar,
        body: SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppTheme.radiusXLarge),
                  topRight: Radius.circular(AppTheme.radiusXLarge),
                ),
              ),
              child: buildBody(context),
            ),
          ),
        ),
        bottomNavigationBar: widget.bottomNavigationBar,
        floatingActionButton: widget.floatingActionButton,
        persistentFooterButtons: widget.persistentFooterButtons,
      ),
    );
  }

  Widget buildBody(BuildContext context);
}
