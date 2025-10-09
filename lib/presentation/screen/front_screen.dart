import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:password_manager/presentation/widget/custom_button.dart';

import 'main_screen.dart';

class FrontScreen extends StatefulWidget {
  const FrontScreen({super.key});

  @override
  State<FrontScreen> createState() => _FrontScreenState();
}

class _FrontScreenState extends State<FrontScreen> {
  final LocalAuthentication localAuth = LocalAuthentication();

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
    if (Platform.isWindows) {
    } else {
      bool isSupportedBioMetric = await localAuth.canCheckBiometrics;
      List<BiometricType> availableBiometrics = await localAuth
          .getAvailableBiometrics();
      if (availableBiometrics.isNotEmpty) {
        for (BiometricType type in availableBiometrics) {
          print(type);
          if (type == BiometricType.strong) {
            bool isAuthenticate = await localAuth.authenticate(
              localizedReason: "Tap finger to open lock",
              authMessages: [
                AndroidAuthMessages(
                  signInTitle: "X-Pass Login"
                )
              ],
              options: AuthenticationOptions(biometricOnly: true),
            );
            if (isAuthenticate) {
              context.go("/main");
            }
          }
        }
      }
    }
  }
}
