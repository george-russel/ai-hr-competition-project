import 'dart:async';
import 'dart:math';
import '../models/candidate_result.dart';

class CVAnalyzer {
  // This is a mock analyzer that simulates AI processing
  // In a real app, this would call a backend API
  static Future<CandidateResult> analyzeCV(String jobRole, String filePath) async {
    // Simulate processing time
    await Future.delayed(const Duration(seconds: 3));
    
    // Generate random score between 0 and 100
    final random = Random();
    final score = (random.nextDouble() * 100).clamp(0.0, 100.0);
    
    // Determine if candidate is selected based on score
    final isSelected = score >= 70;
    
    // Generate description based on selection and job role
    String description;
    if (isSelected) {
      description = _getPositiveDescription(jobRole, score);
    } else {
      description = _getNegativeDescription(jobRole, score);
    }
    
    return CandidateResult(
      score: double.parse(score.toStringAsFixed(1)),
      description: description,
      isSelected: isSelected,
      jobRole: jobRole,
    );
  }
  
  static String _getPositiveDescription(String jobRole, double score) {
    final List<String> positiveDescriptions = [
      'This candidate demonstrates excellent qualifications for the $jobRole position. Their resume shows strong relevant experience and the right skill set for this role.',
      'A promising candidate for the $jobRole position with impressive background and skills. They appear to have the right combination of technical knowledge and soft skills.',
      'This candidate\'s resume indicates they would be a valuable addition to your team as a $jobRole. Their experience aligns well with the requirements of this position.',
      'An exceptional candidate for the $jobRole role with a comprehensive skill set and relevant experience. They would likely adapt quickly to your team environment.',
      'This candidate presents a strong profile for the $jobRole position with relevant qualifications and experience that match your requirements well.',
    ];
    
    final random = Random();
    return positiveDescriptions[random.nextInt(positiveDescriptions.length)];
  }
  
  static String _getNegativeDescription(String jobRole, double score) {
    final List<String> negativeDescriptions = [
      'This candidate lacks some key qualifications required for the $jobRole position. Their resume does not demonstrate sufficient relevant experience in critical areas.',
      'While the candidate has some relevant skills, their overall profile does not align well with the $jobRole requirements. They may need additional experience or training.',
      'The candidate\'s resume indicates limited experience in the specific areas needed for success as a $jobRole. Consider candidates with more targeted experience.',
      'This candidate\'s qualifications fall short of the requirements for the $jobRole position. Their skill set appears to be better suited for other roles.',
      'The candidate does not appear to have the necessary background for the $jobRole position. Their resume lacks evidence of key skills and experiences needed.',
    ];
    
    final random = Random();
    return negativeDescriptions[random.nextInt(negativeDescriptions.length)];
  }
} 