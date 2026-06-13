import 'package:flutter/material.dart';
import 'package:task_manager_app/ui/screens/auth/registrations_screnn.dart';
import '../../../applications/auth_utility.dart';
import '../../../applications/urls.dart';
import '../../../data/services/network_caller.dart';
import '../task/main_nav_holder.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController _emailTEController =
  TextEditingController();

  final TextEditingController _passwordTEController =
  TextEditingController();

  bool _loginInProgress = false;

  Future<void> _login() async {

    setState(() {
      _loginInProgress = true;
    });

    final response =
    await NetworkCaller.postRequest(
      url: Urls.login,
      body: {
        "email":
        _emailTEController.text.trim(),
        "password":
        _passwordTEController.text,
      },
    );

    setState(() {
      _loginInProgress = false;
    });

    print(response);

    if (response['isSuccess']) {

      String token =
      response['data']['token'];

      await AuthUtility.saveToken(token);

      if (mounted) {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
            const MainBottomNavScreen(),
          ),
        );

      }

    } else {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text('Login Failed'),
          ),
        );

      }

    }
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Padding(

          padding:
          const EdgeInsets.all(24),

          child: Form(

            key: _formKey,

            child: Center(

              child: SingleChildScrollView(

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    const Icon(
                      Icons.menu_book,
                      size: 80,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Please sign in',
                    ),

                    const SizedBox(height: 32),

                    TextFormField(
                      controller:
                      _emailTEController,

                      keyboardType:
                      TextInputType.emailAddress,

                      decoration:
                      const InputDecoration(
                        labelText:
                        'Email',
                        border:
                        OutlineInputBorder(),
                      ),

                      validator: (value) {

                        if (value == null ||
                            value
                                .trim()
                                .isEmpty) {
                          return 'Enter email';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller:
                      _passwordTEController,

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
                            value.isEmpty) {
                          return 'Enter password';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(

                        onPressed:
                        _loginInProgress
                            ? null
                            : () {

                          if (_formKey
                              .currentState!
                              .validate()) {

                            _login();

                          }

                        },

                        child:
                        _loginInProgress

                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child:
                          CircularProgressIndicator(
                            strokeWidth:
                            2,
                            color:
                            Colors.white,
                          ),
                        )

                            : const Text(
                          'Login',
                        ),

                      ),
                    ),

                    Align(

                      alignment:
                      Alignment.centerRight,

                      child: TextButton(

                        onPressed: () {

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Forgot Password coming soon'),
                            ),
                          );

                        },

                        child: const Text(
                          'Forgot Password?',
                        ),

                      ),

                    ),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: [

                        const Text(
                          "Don't have an account?",
                        ),

                        TextButton(

                          onPressed: () {

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const RegistrationScreen(),
                              ),
                            );

                          },

                          child: const Text(
                            'Sign Up',
                          ),

                        ),

                      ],

                    ),

                  ],

                ),

              ),

            ),

          ),

        ),

      ),

    );

  }

}