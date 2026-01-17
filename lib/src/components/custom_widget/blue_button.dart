import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skin_app_ui/src/components/app_theme/app_theme.dart';

class BlueButton extends StatelessWidget {
  final String txt;
  final Color color;
  final VoidCallback onTap;
  const BlueButton({super.key, required this.txt, this.color = Colors.white,
  required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppTheme.primaryColor,
        ),
        child: Center(
          child: Text(txt, style: GoogleFonts.poppins(color: color)),
        ),
      ),
    );
  }
}
