import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gp2_citycompass/screens/image_selection_page.dart';
import 'package:gp2_citycompass/screens/signup_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final ValueNotifier<bool> isGoogleLogin = ValueNotifier<bool>(false);

  final ValueNotifier<bool> isAnnoLogin = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   iconTheme: const IconThemeData(color: Colors.white),
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   actions: [
      //     ValueListenableBuilder(
      //       valueListenable: isAnnoLogin,
      //       builder: (context, value, child) {
      //         return AbsorbPointer(
      //           absorbing: value,
      //           child: TextButton(
      //             onPressed: () async {
      //               isAnnoLogin.value = true;
      //               await FirebaseAuth.instance.signInAnonymously();
      //               var user = FirebaseAuth.instance.currentUser;
      //               if (user != null && user.uid.isNotEmpty && context.mounted) {
      //                 isAnnoLogin.value = false;
      //                 debugPrint('User ==> $user');
      //                 Navigator.push(
      //                   context,
      //                   MaterialPageRoute(
      //                     builder: (context) {
      //                       return const ImageSelectionPage();
      //                     },
      //                   ),
      //                 );
      //               } else {
      //                 isAnnoLogin.value = false;
      //               }
      //             },
      //             child: value
      //                 ? const SpinKitCircle(
      //               color: Colors.blue,
      //             )
      //                 : const Text('Skip'),
      //           ),
      //         );
      //       },
      //     ),
      //   ],
      // ),
      body: StreamBuilder(
        stream: FirebaseAuth.instance.userChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            if (snapshot.data != null) {
              return const ImageSelectionPage();
            } else {
              return const SignUpScreen();
            }
          } else {
            return const SignUpScreen();
          }
        },
      ),
    );
  }
}
