import 'package:flutter/material.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/main.dart';
import 'package:hospital_app/widgets/dialog/app_dialog.dart';
import 'package:hospital_app/widgets/dialog/app_fullscreen_bottom_sheet.dart';
import 'package:hospital_app/widgets/dialog/loading_dialog.dart';
import 'package:provider/provider.dart';

class AppNavigator {
  AppNavigator(this.context);

  final BuildContext context;

  Future<T?> navigateToScreen<T extends Object?>({
    required Widget screen,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  void navigateReplaceToScreen({
    required Widget screen,
  }) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  Future<T?> showAppDialog<T>({
    required String title,
    String? actionText,
    VoidCallback? onActionPressed,
    required Widget content,
  }) {
    return showDialog(
      context: context,
      builder: (context) {
        return AppDialog(
          title: title,
          content: content,
          actionText: actionText,
          onActionPressed: onActionPressed,
        );
      },
    );
  }

  Future<T?> showNativeDialog<T>({
    required Widget dialogWidget,
  }) {
    return showDialog(
      context: context,
      builder: (context) => dialogWidget,
    );
  }

  Future<void> showFullScreenBottomSheet({
    required String title,
    required Widget child,
    bool isDismissible = true,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: isDismissible,
      backgroundColor: Colors.white,
      builder: (context) {
        return AppFullscreenBottomSheet(
          title: title,
          content: child,
        );
      },
    );
  }

  void showAppLoading() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return LoadingDialog();
      },
    );
  }

  void popBackVal<T>(T returnValue) {
    Navigator.of(context).pop(returnValue);
  }

  void popToRoot() {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void popBack() {
    Navigator.of(context).pop();
  }

  static void logoutExpiredRefreshTokenUser() {
    final context = navigatorKey.currentContext;

    if (context != null) {
      context.read<UserStore>().logout(isSessionOut: true);
    }
  }
}
