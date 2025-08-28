import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../constants/app_constants.dart';
import 'loading_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  String? _selectedFilePath;
  String? _selectedFileName;
  String? _selectedJobRole;
  bool _isFileUploaded = false;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );

      if (result != null) {
        setState(() {
          _selectedFilePath = result.files.single.path;
          _selectedFileName = result.files.single.name;
          _isFileUploaded = true;
        });
      }
    } catch (e) {
      debugPrint('Error picking file: $e');
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _selectedFilePath = image.path;
          _selectedFileName = image.name;
          _isFileUploaded = true;
        });
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }

  void _navigateToLoadingScreen() {
    if (_selectedFilePath != null && _selectedJobRole != null) {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => LoadingScreen(
            filePath: _selectedFilePath!,
            jobRole: _selectedJobRole!,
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
    } else {
      // Show error if either file or job role is not selected
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_selectedFilePath == null 
            ? 'Please upload a CV first' 
            : 'Please select a job role'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Upload CV',
          style: AppTextStyles.heading2.copyWith(color: AppColors.primary),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.large),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header section
                Text(
                  'Let\'s analyze a resume!',
                  style: AppTextStyles.heading1,
                ).animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 8),
                Text(
                  'Upload a CV and select a job role to get started',
                  style: AppTextStyles.caption,
                ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                const SizedBox(height: 40),
                
                // File upload section
                _buildFileUploadSection().animate().fadeIn(delay: 400.ms, duration: 500.ms),
                const SizedBox(height: 30),
                
                // Job role selection
                _buildJobRoleSection().animate().fadeIn(delay: 600.ms, duration: 500.ms),
                const SizedBox(height: 50),
                
                // Analyze button
                _buildAnalyzeButton().animate().fadeIn(delay: 800.ms, duration: 500.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFileUploadSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload CV',
          style: AppTextStyles.heading2,
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppPadding.medium),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: _isFileUploaded
              ? _buildSelectedFileInfo()
              : _buildUploadOptions(),
        ),
      ],
    );
  }

  Widget _buildSelectedFileInfo() {
    return Column(
      children: [
        Row(
          children: [
            Icon(
              _selectedFileName?.endsWith('.pdf') ?? false
                  ? Icons.picture_as_pdf
                  : Icons.insert_drive_file,
              color: AppColors.primary,
              size: 36,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedFileName ?? 'Selected File',
                    style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap to change',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.accent,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
              onPressed: () {
                setState(() {
                  _selectedFilePath = null;
                  _selectedFileName = null;
                  _isFileUploaded = false;
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUploadOptions() {
    return Column(
      children: [
        // Document upload option
        InkWell(
          onTap: _pickFile,
          child: Container(
            padding: const EdgeInsets.all(AppPadding.medium),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightGrey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.upload_file, color: AppColors.primary),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upload Document',
                        style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'PDF, DOC, DOCX',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Image upload option
        InkWell(
          onTap: _pickImage,
          child: Container(
            padding: const EdgeInsets.all(AppPadding.medium),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightGrey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.image, color: AppColors.primary),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upload Image of CV',
                        style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'JPG, PNG, HEIC',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildJobRoleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Job Role',
          style: AppTextStyles.heading2,
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.medium),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedJobRole,
              isExpanded: true,
              hint: Text(
                'Select a job role',
                style: AppTextStyles.body.copyWith(color: AppColors.grey),
              ),
              icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
              elevation: 0,
              style: AppTextStyles.body,
              onChanged: (String? newValue) {
                setState(() {
                  _selectedJobRole = newValue;
                });
              },
              items: JobRoles.roles.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyzeButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _navigateToLoadingScreen,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.analytics),
            const SizedBox(width: 8),
            Text(
              'Analyze CV',
              style: AppTextStyles.button,
            ),
          ],
        ),
      ),
    );
  }
} 