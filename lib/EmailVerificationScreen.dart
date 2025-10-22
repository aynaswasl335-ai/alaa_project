import 'dart:async';
import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart'; // تم تعطيله
import 'Main_Screen.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  Timer? _timer;
  bool _isEmailVerified = false;
  bool _canResendEmail = true;

  @override
  void initState() {
    super.initState();
    _simulateVerificationProcess();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _simulateVerificationProcess() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showSnackBar('تم إرسال رابط التحقق (وهمي).', isError: false);
    });

    _timer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _isEmailVerified = true;
        });

        _timer = Timer(const Duration(seconds: 2), () {
          if (mounted) {
            Navigator.of(context).pushNamedAndRemoveUntil('/main', (route) => false);
          }
        });
      }
    });
  }

  void _resendVerificationEmail() {
    if (!_canResendEmail) return;

    setState(() => _canResendEmail = false);
    Timer(const Duration(seconds: 15), () {
      if (mounted) {
        setState(() => _canResendEmail = true);
      }
    });

    _showSnackBar('تم إعادة إرسال رابط التحقق (وهمي).', isError: false);
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.redAccent : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التحقق من البريد الإلكتروني'),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: _isEmailVerified
              ? _buildVerifiedUI()
              : _buildUnverifiedUI(),
        ),
      ),
    );
  }

  Widget _buildVerifiedUI() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check_circle, color: Colors.green, size: 100),
        const SizedBox(height: 24),
        Text('تم التحقق بنجاح!', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('سيتم توجيهك إلى الشاشة الرئيسية الآن...', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.grey)),
      ],
    );
  }

  Widget _buildUnverifiedUI() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.mark_email_read_outlined, color: Theme.of(context).primaryColor, size: 100),
        const SizedBox(height: 24),
        Text('تحقق من بريدك الإلكتروني', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        const Text(
          'لقد أرسلنا رابط تحقق إلى بريدك الإلكتروني المسجل.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
        ),
        const SizedBox(height: 32),
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        const Text('في انتظار التحقق...'),
        const SizedBox(height: 32),
        ElevatedButton.icon(
          icon: const Icon(Icons.send_rounded),
          label: const Text('إعادة إرسال الرابط'),
          onPressed: _canResendEmail ? _resendVerificationEmail : null,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            backgroundColor: _canResendEmail ? Theme.of(context).primaryColor : Colors.grey,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
          },
          child: const Text('العودة لتسجيل الدخول'),
        ),
      ],
    );
  }
}
