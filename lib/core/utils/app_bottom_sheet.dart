import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Shows [child] as a bottom sheet with the rounded-top, white-card
/// styling used by every confirmation sheet in the design (e.g.
/// "Cancel Request?").
void showAppBottomSheet(Widget child) {
  Get.bottomSheet(
    child,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
  );
}
