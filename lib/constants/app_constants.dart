import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF6B5CD4);
  static const secondary = Color(0xFF4C50C5);
  static const accent = Color(0xFF9A94EF);
  static const background = Color(0xFFF9F9FE);
  static const white = Colors.white;
  static const black = Colors.black;
  static const grey = Color(0xFF9E9E9E);
  static const lightGrey = Color(0xFFE0E0E0);
  static const error = Color(0xFFE57373);
  static const success = Color(0xFF81C784);
}

class AppTextStyles {
  static TextStyle heading1 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );
  
  static TextStyle heading2 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );
  
  static TextStyle body = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );
  
  static TextStyle caption = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.grey,
  );
  
  static TextStyle button = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
}

class AppPadding {
  static const small = 8.0;
  static const medium = 16.0;
  static const large = 24.0;
  static const xLarge = 32.0;
}

class JobRoles {
  static const List<String> roles = [
    'Software Engineer',
    'Data Scientist',
    'UX Designer',
    'Product Manager',
    'Digital Marketing Specialist',
    'Business Analyst',
    'HR Manager',
    'Customer Success Manager',
    'Sales Representative',
    'Operations Manager',
  ];
} 