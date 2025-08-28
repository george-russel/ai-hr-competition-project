import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../constants/app_constants.dart';
import '../utils/cv_analyzer.dart';
import 'results_screen.dart';

class LoadingScreen extends StatefulWidget {
  final String filePath;
  final String jobRole;

  const LoadingScreen({
    super.key,
    required this.filePath,
    required this.jobRole,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  bool _showFirstText = true;
  bool _showSecondText = false;
  bool _showThirdText = false;

  @override
  void initState() {
    super.initState();
    _startAnimationSequence();
    _analyzeCV();
  }

  void _startAnimationSequence() async {
    // First loading text
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _showFirstText = false;
        _showSecondText = true;
      });
    }

    // Second loading text
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _showSecondText = false;
        _showThirdText = true;
      });
    }
  }

  void _analyzeCV() async {
    // Simulate CV analysis with the utility
    final result = await CVAnalyzer.analyzeCV(widget.jobRole, widget.filePath);
    
    // After analysis is complete, navigate to results screen
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => ResultsScreen(
            result: result,
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOut;
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);
            return SlideTransition(position: offsetAnimation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.large),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animation
                SizedBox(
                  height: 200,
                  width: 200,
                  child: Lottie.asset(
                    'assets/animations/analysis.json',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 40),
                
                // Loading text animations
                AnimatedOpacity(
                  opacity: _showFirstText ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Analyzing CV for ${widget.jobRole} role...',
                    style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                AnimatedOpacity(
                  opacity: _showSecondText ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Comparing skills with job requirements...',
                    style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                AnimatedOpacity(
                  opacity: _showThirdText ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Preparing detailed evaluation report...',
                    style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                const SizedBox(height: 50),
                
                // Loading spinner
                SpinKitWave(
                  color: AppColors.primary,
                  size: 40.0,
                ),
                const SizedBox(height: 20),
                
                // Progress text
                Text(
                  'Please wait while we process your CV',
                  style: AppTextStyles.caption,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 500.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 