import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../constants/app_constants.dart';
import '../models/candidate_result.dart';
import 'input_screen.dart';

class ResultsScreen extends StatelessWidget {
  final CandidateResult result;
  
  const ResultsScreen({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Analysis Results',
          style: AppTextStyles.heading2.copyWith(color: AppColors.primary),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () {
            Navigator.of(context).pushReplacement(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => const InputScreen(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  const begin = Offset(-1.0, 0.0);
                  const end = Offset.zero;
                  const curve = Curves.easeInOut;
                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  var offsetAnimation = animation.drive(tween);
                  return SlideTransition(position: offsetAnimation, child: child);
                },
                transitionDuration: const Duration(milliseconds: 500),
              ),
            );
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.large),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Result header with status animation
                _buildResultHeader().animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 30),
                
                // Score section
                _buildScoreSection().animate().fadeIn(delay: 300.ms, duration: 500.ms),
                const SizedBox(height: 30),
                
                // Description section
                _buildDescriptionSection().animate().fadeIn(delay: 600.ms, duration: 500.ms),
                const SizedBox(height: 40),
                
                // Actions
                _buildActionsSection().animate().fadeIn(delay: 900.ms, duration: 500.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppPadding.small),
          decoration: BoxDecoration(
            color: result.isSelected ? AppColors.success.withOpacity(0.1) : AppColors.error.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                result.isSelected ? Icons.check_circle : Icons.cancel,
                color: result.isSelected ? AppColors.success : AppColors.error,
              ),
              const SizedBox(width: 8),
              Text(
                result.isSelected ? 'Selected' : 'Not Selected',
                style: AppTextStyles.body.copyWith(
                  color: result.isSelected ? AppColors.success : AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        SizedBox(
          height: 60,
          width: 60,
          child: Lottie.asset(
            result.isSelected 
                ? 'assets/animations/success.json' 
                : 'assets/animations/analysis.json',
            fit: BoxFit.contain,
            repeat: result.isSelected,
          ),
        ),
      ],
    );
  }

  Widget _buildScoreSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppPadding.large),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Candidate Score',
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 20),
          CircularPercentIndicator(
            radius: 80.0,
            lineWidth: 13.0,
            animation: true,
            animationDuration: 1500,
            percent: result.score / 100,
            center: Text(
              '${result.score}%',
              style: AppTextStyles.heading1.copyWith(
                color: _getScoreColor(),
                fontSize: 28,
              ),
            ),
            circularStrokeCap: CircularStrokeCap.round,
            progressColor: _getScoreColor(),
            backgroundColor: AppColors.lightGrey,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Job Role: ',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.grey,
                ),
              ),
              Text(
                result.jobRole,
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppPadding.large),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Evaluation Summary',
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 16),
          Text(
            result.description,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }

  Widget _buildActionsSection() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              // Export functionality would be implemented here
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.primary,
              elevation: 0,
              side: BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.file_download_outlined),
                const SizedBox(width: 8),
                Text(
                  'Export PDF',
                  style: AppTextStyles.button.copyWith(color: AppColors.primary),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              // Share functionality would be implemented here
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.share),
                const SizedBox(width: 8),
                Text(
                  'Share Result',
                  style: AppTextStyles.button,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  Color _getScoreColor() {
    if (result.score >= 80) {
      return Colors.green;
    } else if (result.score >= 60) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }
} 