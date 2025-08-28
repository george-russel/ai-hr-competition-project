class CandidateResult {
  final double score;
  final String description;
  final bool isSelected;
  final String jobRole;

  CandidateResult({
    required this.score,
    required this.description,
    required this.isSelected,
    required this.jobRole,
  });

  factory CandidateResult.fromJson(Map<String, dynamic> json) {
    return CandidateResult(
      score: json['score'] as double,
      description: json['description'] as String,
      isSelected: json['isSelected'] as bool,
      jobRole: json['jobRole'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'description': description,
      'isSelected': isSelected,
      'jobRole': jobRole,
    };
  }
} 