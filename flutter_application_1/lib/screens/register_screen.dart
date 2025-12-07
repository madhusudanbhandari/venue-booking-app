// lib/screens/register_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../models/user.dart';
import 'home_screen.dart';
import '../widgets/gradient_button.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameCtl = TextEditingController();
  final emailCtl = TextEditingController();
  final passCtl = TextEditingController();
  UserRole role = UserRole.client;
  bool loading = false;
  String error = '';

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Create account',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: nameCtl,
                  decoration: InputDecoration(labelText: 'Full name'),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: emailCtl,
                  decoration: InputDecoration(labelText: 'Email'),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: passCtl,
                  decoration: InputDecoration(labelText: 'Password'),
                  obscureText: true,
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<UserRole>(
                        value: UserRole.client,
                        groupValue: role,
                        title: Text('Client'),
                        onChanged: (v) => setState(() => role = v!),
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<UserRole>(
                        value: UserRole.owner,
                        groupValue: role,
                        title: Text('Venue Owner'),
                        onChanged: (v) => setState(() => role = v!),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                if (error.isNotEmpty)
                  Text(error, style: TextStyle(color: Colors.red)),
                SizedBox(height: 8),
                loading
                    ? CircularProgressIndicator()
                    : GradientButton(
                        text: 'Register',
                        onTap: () async {
                          setState(() {
                            loading = true;
                            error = '';
                          });
                          final ok = await auth.register(
                            nameCtl.text.trim(),
                            emailCtl.text.trim(),
                            passCtl.text,
                            role,
                          );
                          await Future.delayed(Duration(milliseconds: 300));
                          if (!ok) {
                            setState(() {
                              error = 'Email already used';
                              loading = false;
                            });
                          } else {
                            setState(() => loading = false);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => HomeScreen()),
                              (route) => false,
                            );
                          }
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
