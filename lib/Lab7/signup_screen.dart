import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool isCheckingEmail = false;
  bool acceptTerms = false;

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    if (!value.contains('@') || !value.contains('.')) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Minimum 8 characters';
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Must contain at least 1 digit';
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {

    if (value == null || value.isEmpty) {
      return 'Confirm password';
    }

    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  Future<void> _submit() async {

    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!acceptTerms) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please accept Terms & Conditions',
          ),
        ),
      );

      return;
    }

    setState(() {
      isCheckingEmail = true;
    });

    await Future.delayed(
      const Duration(seconds: 2),
    );

    final email =
    _emailController.text.trim().toLowerCase();

    if (email.startsWith('taken')) {

      setState(() {
        isCheckingEmail = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'This email is already taken',
          ),
        ),
      );

      return;
    }

    setState(() {
      isCheckingEmail = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Registration Successful!',
        ),
      ),
    );
  }

  @override
  void dispose() {

    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();

    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: () {
        FocusScope.of(context).unfocus();
      },

      child: Scaffold(

        appBar: AppBar(
          title: const Text(
            'Lab 7 - Signup Form',
          ),
        ),

        body: SafeArea(

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),

            child: Form(

              key: _formKey,

              autovalidateMode:
              AutovalidateMode.onUserInteraction,

              child: Column(

                children: [

                  const Icon(
                    Icons.person_add,
                    size: 100,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 20),

                  TextFormField(

                    controller: _nameController,
                    focusNode: _nameFocus,

                    textInputAction:
                    TextInputAction.next,

                    validator: validateName,

                    onFieldSubmitted: (_) {
                      FocusScope.of(context)
                          .requestFocus(_emailFocus);
                    },

                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(

                    controller: _emailController,
                    focusNode: _emailFocus,

                    keyboardType:
                    TextInputType.emailAddress,

                    textInputAction:
                    TextInputAction.next,

                    validator: validateEmail,

                    onFieldSubmitted: (_) {
                      FocusScope.of(context)
                          .requestFocus(
                        _passwordFocus,
                      );
                    },

                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(

                    controller: _passwordController,
                    focusNode: _passwordFocus,

                    obscureText: obscurePassword,

                    validator: validatePassword,

                    textInputAction:
                    TextInputAction.next,

                    onFieldSubmitted: (_) {
                      FocusScope.of(context)
                          .requestFocus(
                        _confirmFocus,
                      );
                    },

                    decoration: InputDecoration(
                      labelText: 'Password',

                      prefixIcon:
                      const Icon(Icons.lock),

                      border:
                      const OutlineInputBorder(),

                      suffixIcon: IconButton(
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {

                          setState(() {
                            obscurePassword =
                            !obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(

                    controller: _confirmController,
                    focusNode: _confirmFocus,

                    obscureText: obscureConfirm,

                    validator:
                    validateConfirmPassword,

                    textInputAction:
                    TextInputAction.done,

                    onFieldSubmitted: (_) {
                      _submit();
                    },

                    decoration: InputDecoration(
                      labelText:
                      'Confirm Password',

                      prefixIcon:
                      const Icon(Icons.lock),

                      border:
                      const OutlineInputBorder(),

                      suffixIcon: IconButton(
                        icon: Icon(
                          obscureConfirm
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {

                          setState(() {
                            obscureConfirm =
                            !obscureConfirm;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  CheckboxListTile(

                    value: acceptTerms,

                    title: const Text(
                      'Accept Terms & Conditions',
                    ),

                    onChanged: (value) {

                      setState(() {
                        acceptTerms =
                            value ?? false;
                      });
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(

                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(

                      onPressed:
                      isCheckingEmail
                          ? null
                          : _submit,

                      child:
                      isCheckingEmail
                          ? const SizedBox(
                        width: 24,
                        height: 24,
                        child:
                        CircularProgressIndicator(
                          strokeWidth: 3,
                        ),
                      )
                          : const Text(
                        'Create Account',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}