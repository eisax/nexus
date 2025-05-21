import 'package:flutter/material.dart';
import 'package:nexus/utils/my_color.dart';

class CustomBottomSheetPlus {
  final Widget child;

  final bool isNeedPadding;
  final VoidCallback? voidCallback;
  final Color bgColor;
  final bool enableDrag;
  final bool isScrollControlled;
  final double borderRadius;

  CustomBottomSheetPlus({
    required this.child,
    this.isNeedPadding = true,
    this.isScrollControlled = true,
    this.enableDrag = true,
    this.voidCallback,
    this.borderRadius = 25,
    this.bgColor = MyColor.colorWhite,
  });

  void show(BuildContext context) {
    showModalBottomSheet(
      barrierColor: const Color.from(alpha: 0.75, red: 0, green: 0, blue: 0),
      isScrollControlled: true,

      context: context,
      elevation: 0.0,
      enableDrag: true,
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.only(
          topEnd: Radius.circular(borderRadius),
          topStart: Radius.circular(borderRadius),
        ),
      ),
      builder: (context) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding:
              isNeedPadding == true
                  ? const EdgeInsetsDirectional.only(
                    start: 20,
                    end: 20,
                    bottom: 30,
                    top: 8,
                  )
                  : EdgeInsets.zero,
          child: AnimatedPadding(
            padding: EdgeInsetsDirectional.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            duration: const Duration(milliseconds: 500),
            curve: Curves.decelerate,
            child: IntrinsicHeight(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight:
                      MediaQuery.of(context).size.height *
                      0.8, // Maximum height
                ),
                child: child, // Your child widget goes here
              ),
            ),
          ),
        );
      },
    ).then((value) => voidCallback);
  }
}
