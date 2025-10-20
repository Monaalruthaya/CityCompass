import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gp2_citycompass/helper/auth_helper.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),
              Image.asset(
                'assets/images/image.png', // Replace with your image path
                width: 150,
                height: 150,
              ),
              const SizedBox(height: 80),
              const Text(
                "Forgot Your Password?",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xff048CBC), fontFamily: 'Roboto'),
              ),
              const SizedBox(height: 10),
              const Text(
                'Please enter your email to recover your password.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, fontFamily: 'Roboto', color: Colors.black),
              ),
              const SizedBox(height: 40),
              TextFormField(
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Enter Your Email';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  label: const Text('Email'),
                  hintText: 'Enter Email',
                  hintStyle: const TextStyle(color: Colors.black26, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.black12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.black12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 25.0),
              ValueListenableBuilder(
                valueListenable: isLoading,
                builder: (context, value, child) {
                  return AbsorbPointer(
                    absorbing: value,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff003189),
                        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          isLoading.value = true;
                          var result = await AuthHelper.resetPassword(email: _emailController.text);
                          if (context.mounted) {
                            if (result) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                  content: Text('Password reset email sent successfully to your email')));
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(content: Text('Failed to send password reset email')));
                            }
                          }
                          isLoading.value = false;
                        }
                      },
                      child: value ? const SpinKitCircle(color: Colors.white, size: 25) : const Text('Submit'),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20.0),
            ],
          ),
        ),
      ),
    );
  }
}
