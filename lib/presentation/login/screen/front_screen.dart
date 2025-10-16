import 'dart:io';

import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:password_manager/presentation/widget/custom_button.dart';
import 'package:password_manager/presentation/widget/custom_pin_input.dart';

class FrontScreen extends StatefulWidget {
  const FrontScreen({super.key});

  @override
  State<FrontScreen> createState() => _FrontScreenState();
}

class _FrontScreenState extends State<FrontScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/images/icon_front_screen.png", width: 150),
            const SizedBox(height: 20),
            Text(
              "X-Pass",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 28,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "Your personal password manager",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 40),
            CustomButton(
              onTap: () {
                _openLock();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openLock() async {
    final LocalAuthentication localAuth = LocalAuthentication();

    bool isSupportedBioMetric = await localAuth.canCheckBiometrics;
    if (Platform.isWindows) {
      if (mounted) {
        CustomPinInput.show(context, onComplete: (value) {

      },);
      }
    } else if (isSupportedBioMetric) {

    } else {
          if (mounted) CustomPinInput.show(context);
    }
  }
}
