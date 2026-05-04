import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/theme.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> policyItems = [
      {"text": "Free cancellation up to 24 hours before", "isPositive": true},
      {"text": "Full refund within 7 business days", "isPositive": true},
      {"text": "Rescheduling allowed once per booking", "isPositive": true},
      {"text": "Expert no-show: 100% refund guaranteed", "isPositive": true},
      {"text": "No refund for completed consultations", "isPositive": false},
    ];

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: Text(
          "Help and Support",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.textDark,
          ),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: const BackButton(color: AppTheme.textDark),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppTheme.borderGrey),
              ),
              color: AppTheme.white,
              child: ListTile(
                title: Text(
                  "Refund / Cancellation",
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                subtitle: Text(
                  "You have 0 active cancellations",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: AppTheme.textGrey,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right, color: AppTheme.textGrey),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Cancellation Policy",
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: policyItems.length,
              itemBuilder: (context, index) {
                final item = policyItems[index];
                final bool isPositive = item['isPositive'];
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(color: AppTheme.borderGrey),
                  ),
                  color: AppTheme.surfaceLightGrey,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          isPositive ? Icons.check_circle : Icons.cancel,
                          color: isPositive ? AppTheme.successGreen : AppTheme.errorRed,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            item['text'],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: AppTheme.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


