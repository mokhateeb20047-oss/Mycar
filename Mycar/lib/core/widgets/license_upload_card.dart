import 'dart:io';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Card widget for uploading Driver's License photos (Front/Back).
///
/// Shows a dashed border area when empty, image preview when selected,
/// and a success checkmark overlay after upload completion.
class LicenseUploadCard extends StatelessWidget {
  final String label;
  final File? imageFile;
  final bool isUploaded;
  final bool isUploading;
  final VoidCallback onTap;

  const LicenseUploadCard({
    super.key,
    required this.label,
    this.imageFile,
    this.isUploaded = false,
    this.isUploading = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isUploading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: 180,
        decoration: BoxDecoration(
          color: imageFile != null ? Colors.transparent : AppColors.inputFill,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isUploaded
                ? AppColors.success
                : imageFile != null
                    ? AppColors.primary
                    : AppColors.divider,
            width: isUploaded ? 2 : 1.5,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Image preview or placeholder
              if (imageFile != null)
                Image.file(
                  imageFile!,
                  fit: BoxFit.cover,
                )
              else
                _buildPlaceholder(context),

              // Dark overlay when image is present
              if (imageFile != null)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.1),
                        Colors.black.withValues(alpha: 0.5),
                      ],
                    ),
                  ),
                ),

              // Label at bottom
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color:
                            imageFile != null ? Colors.white : AppColors.textSecondary,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),

              // Loading indicator
              if (isUploading)
                Container(
                  color: Colors.black.withValues(alpha: 0.4),
                  child: const Center(
                    child: CircularProgressIndicator(
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 3,
                    ),
                  ),
                ),

              // Success checkmark
              if (isUploaded)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.camera_alt_outlined,
            color: AppColors.primary,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Tap to upload',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textLight,
              ),
        ),
      ],
    );
  }
}
