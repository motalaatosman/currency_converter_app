
import 'package:flutter/material.dart';
import '../../theme/colors_manager.dart';
import 'once_future_builder.dart';

class BaseWidget extends StatelessWidget {
  final Function? initFunction;
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? bottomWidget;
  final Color? backgroundColor;

  const BaseWidget(
      {super.key,
      this.initFunction,
      this.appBar,
      this.body,
      this.bottomWidget,
      this.backgroundColor,
      });

  @override
  Widget build(BuildContext context) {
    return OnceFutureBuilder(future: () async {
      if (initFunction != null) {
        initFunction!();
      }
    }, builder: (context, snapshot) {
      return SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: backgroundColor ?? ColorsManager.backgroundColor,
          extendBody: true,
          appBar: appBar,
          body: body,
          bottomNavigationBar: bottomWidget,
        ),
      );
    });
  }
}
