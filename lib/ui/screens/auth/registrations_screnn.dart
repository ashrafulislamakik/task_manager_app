import 'package:flutter/material.dart';

import '../../../applications/urls.dart';
import '../../../data/services/network_caller.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState
    extends State<RegistrationScreen> {

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController firstNameController =
  TextEditingController();

  final TextEditingController lastNameController =
  TextEditingController();

  final TextEditingController mobileController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  bool _inProgress = false;

  Future<void> _registration() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _inProgress = true;
    });

    final response =
    await NetworkCaller.postRequest(
      url: Urls.registration,
      body: {
        "email":
        emailController.text.trim(),

        "firstName":
        firstNameController.text.trim(),

        "lastName":
        lastNameController.text.trim(),

        "mobile":
        mobileController.text.trim(),

        "password":
        passwordController.text,

        "photo": "",
      },
    );

    print(response);

    setState(() {
      _inProgress = false;
    });

    if (response['isSuccess']) {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              'Registration Successful',
            ),
          ),
        );

        Navigator.pop(context);
      }

    } else {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              response['data'].toString(),
            ),
          ),
        );

      }

    }

  }

  @override
  void dispose() {

    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    mobileController.dispose();
    passwordController.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Registration',
        ),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(16),

        child: Form(

          key: _formKey,

          child: ListView(

            children: [

              TextFormField(

                controller:
                emailController,

                decoration:
                const InputDecoration(
                  labelText: 'Email',
                  border:
                  OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {
                    return 'Enter email';
                  }

                  return null;
                },

              ),

              const SizedBox(height: 16),

              TextFormField(

                controller:
                firstNameController,

                decoration:
                const InputDecoration(
                  labelText:
                  'First Name',
                  border:
                  OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {
                    return 'Enter first name';
                  }

                  return null;
                },

              ),

              const SizedBox(height: 16),

              TextFormField(

                controller:
                lastNameController,

                decoration:
                const InputDecoration(
                  labelText:
                  'Last Name',
                  border:
                  OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {
                    return 'Enter last name';
                  }

                  return null;
                },

              ),

              const SizedBox(height: 16),

              TextFormField(

                controller:
                mobileController,

                decoration:
                const InputDecoration(
                  labelText: 'Mobile',
                  border:
                  OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {
                    return 'Enter mobile';
                  }

                  return null;
                },

              ),

              const SizedBox(height: 16),

              TextFormField(

                controller:
                passwordController,

                obscureText: true,

                decoration:
                const InputDecoration(
                  labelText:
                  'Password',
                  border:
                  OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.length < 3) {
                    return 'Minimum 3 characters';
                  }

                  return null;
                },

              ),

              const SizedBox(height: 24),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed:
                  _inProgress
                      ? null
                      : _registration,

                  child:
                  _inProgress

                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child:
                    CircularProgressIndicator(
                      strokeWidth: 2,
                      color:
                      Colors.white,
                    ),
                  )

                      : const Text(
                    'Register',
                  ),

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}