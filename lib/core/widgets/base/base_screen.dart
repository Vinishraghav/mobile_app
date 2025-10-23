import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/study_hub_theme.dart';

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
      backgroundColor: StudyHubColors.backgroundLight,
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
        backgroundColor: StudyHubColors.backgroundLight,
        appBar: widget.appBar,
        body: SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              gradient: StudyHubGradients.primaryGradient,
            ),
            child: Container(
              decoration: const BoxDecoration(
                color: StudyHubColors.surfaceColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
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
