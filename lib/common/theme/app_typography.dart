import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final class AppTypography {
  const AppTypography._();

  static TextStyle pxH1 = GoogleFonts.ibmPlexSans(fontSize: 18, fontWeight: FontWeight.w700);
  static TextStyle pxH2 = GoogleFonts.ibmPlexSans(fontSize: 16, fontWeight: FontWeight.w600);

  static TextStyle pxBodyBold = GoogleFonts.ibmPlexSans(fontSize: 14, fontWeight: FontWeight.w700);
  static TextStyle pxBodyMedium = GoogleFonts.ibmPlexSans(fontSize: 14, fontWeight: FontWeight.w500);
  static TextStyle pxBody = GoogleFonts.ibmPlexSans(fontSize: 14, fontWeight: FontWeight.w400);
  static TextStyle pxFinePrint = GoogleFonts.ibmPlexSans(fontSize: 12, fontWeight: FontWeight.w400);
  static TextStyle pxFinePrintBold = GoogleFonts.ibmPlexSans(fontSize: 12, fontWeight: FontWeight.w500);
}
