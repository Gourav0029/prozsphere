import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/theme.dart';

class ProfessionalAvatarWidget extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final String specialty;

  const ProfessionalAvatarWidget({
    super.key,
    required this.name,
    this.imageUrl,
    required this.specialty,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipOval(
            child: Container(
              width: 60,
              height: 60,
              color: AppTheme.borderGrey,
              child: imageUrl != null && imageUrl!.isNotEmpty
                  ? Image.network(
                      imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.person,
                        color: AppTheme.textGrey,
                        size: 30,
                      ),
                    )
                  : const Icon(
                      Icons.person,
                      color: AppTheme.textGrey,
                      size: 30,
                    ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            specialty,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: AppTheme.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}

