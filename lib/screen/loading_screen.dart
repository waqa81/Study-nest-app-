import 'package:flutter/material.dart';

void main() {
  runApp(const LoadingApp());
}

class LoadingApp extends StatelessWidget {
  const LoadingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoadingScreen(),
    );
  }
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF334AC7), Color(0xFF8A83F2)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 18),
                const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFFE8E8FF),
                  size: 36,
                ),
                const SizedBox(height: 10),
                const Text(
                  'StudyNest',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Welcome back! Please sign in to continue\nand stay organized.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFE4E6FF),
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 34),
                const _LoadingField(hint: 'waqar.study.edu.app'),
                const SizedBox(height: 10),
                const _LoadingField(hint: '123456', isPassword: true),
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Forgot password?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1A02B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Signing in...',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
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

class _LoadingField extends StatelessWidget {
  final String hint;
  final bool isPassword;

  const _LoadingField({required this.hint, this.isPassword = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            isPassword ? Icons.lock_outline : Icons.person_outline,
            size: 17,
            color: const Color(0xFF9DA4B8),
          ),
          const SizedBox(width: 8),
          Text(
            hint,
            style: const TextStyle(color: Color(0xFF697080), fontSize: 11),
          ),
          if (isPassword) ...[
            const Spacer(),
            const Icon(
              Icons.visibility_off_outlined,
              size: 16,
              color: Color(0xFFA1A6B3),
            ),
          ],
        ],
      ),
    );
  }
}
