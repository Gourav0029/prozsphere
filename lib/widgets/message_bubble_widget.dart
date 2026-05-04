import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/theme.dart';

class MessageBubbleWidget extends StatelessWidget {
  final String message;
  final bool isSent;
  final String time;

  const MessageBubbleWidget({
    super.key,
    required this.message,
    required this.isSent,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 4),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSent ? AppTheme.primaryColor : AppTheme.white,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(12),
                topRight: const Radius.circular(12),
                bottomLeft: Radius.circular(isSent ? 12 : 0),
                bottomRight: Radius.circular(isSent ? 0 : 12),
              ),
              boxShadow: isSent
                  ? []
                  : [
                      BoxShadow(
                        color: AppTheme.shadowColor,
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      )
                    ],
            ),
            child: Text(
              message,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: isSent ? AppTheme.white : AppTheme.textDark,
              ),
            ),
          ),
          Text(
            time,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: AppTheme.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}

