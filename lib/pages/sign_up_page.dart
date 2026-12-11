import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/login_page.dart';
import 'package:smart_electronics/widgets/my_button_widget.dart';
import 'package:smart_electronics/widgets/my_textformfield_widget.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

void signUp() {
  if (_formKey.currentState!.validate()) {
    if (_agreeToTerms == false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept Terms and Conditions'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account created successfully!'),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
      );
    }
  }
}

  @override
  Widget build(BuildContext context) {
    IconData passwordIcon;
    if (_obscurePassword == true) {
      passwordIcon = Icons.visibility_off_outlined;
    } else {
      passwordIcon = Icons.visibility_outlined;
    }

    IconData confirmPasswordIcon;
    if (_obscureConfirmPassword == true) {
      confirmPasswordIcon = Icons.visibility_off_outlined;
    } else {
      confirmPasswordIcon = Icons.visibility_outlined;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172033),
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'Join Everyday Commerce to track orders and save favorites',
                  style: TextStyle(fontSize: 13, color: Color(0xFF555B68)),
                ),

                const SizedBox(height: 15),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Full Name'),
                      const SizedBox(height: 8),

                      MyTextFormFieldWidget(
                        controller: nameController,
                        labelText: 'Enter your full name',
                        errorText: 'Please enter your name',
                      ),

                      const SizedBox(height: 16),
                      const Text('Email Address'),
                      const SizedBox(height: 8),

                      MyTextFormFieldWidget(
                        controller: emailController,
                        labelText: 'Enter your email address',
                        errorText: 'Please enter your email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          } else if (!value.contains('@') ||
                              !value.contains('.')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),
                      const Text('Phone Number'),
                      const SizedBox(height: 8),

                      MyTextFormFieldWidget(
                        controller: phoneController,
                        labelText: 'Enter your phone number',
                        errorText: 'Please enter your phone number',
                        keyboardType: TextInputType.phone,
                       
                      ),

                      const SizedBox(height: 16),
                      const Text('Password'),
                      const SizedBox(height: 8),

                      MyTextFormFieldWidget(
                        controller: passwordController,
                        labelText: 'Enter your password',
                        errorText: 'Please enter your password',
                        isObscure: _obscurePassword,
                        suffixIcon: passwordIcon,
                        onSuffixPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),
                      const Text('Confirm Password'),
                      const SizedBox(height: 8),

                      MyTextFormFieldWidget(
                        controller: confirmPasswordController,
                        labelText: 'Confirm your password',
                        errorText: 'Please confirm your password',
                        isObscure: _obscureConfirmPassword,
                        suffixIcon: confirmPasswordIcon,
                        onSuffixPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          } else if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 22,
                            width: 22,
                            child: Checkbox(
                              value: _agreeToTerms,
                              activeColor: const Color(0xFF2864E8),
                              onChanged: (value) {
                                setState(() {
                                  _agreeToTerms = value ?? false;
                                });
                              },
                            ),
                          ),

                          const SizedBox(width: 8),

                          const Expanded(
                            child: Text(
                              'I agree to the Terms of Service and Privacy Policy',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      MyButtonWidget(text: 'Sign Up', onPressed: signUp),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account?',
                        style: TextStyle(fontSize: 13),
                      ),
                      
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Color(0xFF2864E8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
