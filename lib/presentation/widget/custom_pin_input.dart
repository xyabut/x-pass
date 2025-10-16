import 'package:flutter/material.dart';
import 'package:password_manager/core/colors.dart';
import 'package:pinput/pinput.dart';

class CustomPinInput {
  static Future<void> show(BuildContext context, { ValueChanged<String>? onComplete } ) async {

    bool isLight = MediaQuery.platformBrightnessOf(context) == Brightness.light;

    PinTheme _lightPinTheme = PinTheme(
      height: 50,
      width: 50,
      textStyle: TextStyle(
          color: Theme.of(context).primaryColor,
          fontSize: 20,
          fontWeight: FontWeight.w600
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      )
    );

    PinTheme _darkPinTheme = PinTheme(
        height: 50,
        width: 50,
        textStyle: TextStyle(
          color: Theme.of(context).primaryColor,
          fontSize: 20,
          fontWeight: FontWeight.w600
        ),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(10),
        )
    );

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Theme.of(context).bottomSheetTheme.backgroundColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // handle Bottom Sheet
              Container(
                height: 10,
                width: 40,
                decoration: BoxDecoration(
                  color: CColor.bottomSheetDragHandleColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                "Enter your PIN",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 26),
              ),
              const SizedBox(
                height: 30,
              ),
              Pinput(
                onCompleted: (value) {
                  print(value);
                },
                defaultPinTheme: isLight ? _lightPinTheme : _darkPinTheme,
                length: 6,
                separatorBuilder: (index) => const SizedBox(width: 20,),
              )
            ],
          ),
        );
      },
    );
  }
}
