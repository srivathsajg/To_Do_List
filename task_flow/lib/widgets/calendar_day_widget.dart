import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

enum DayState {
  normal,
  selected,
  urgent,
  important,
  softSelected,
}

class CalendarDayWidget extends StatelessWidget {
  final int day;
  final DayState state;
  final VoidCallback onTap;

  const CalendarDayWidget({
    super.key,
    required this.day,
    this.state = DayState.normal,
    required this.onTap,
  });

  Color _getBackgroundColor() {
    switch (state) {
      case DayState.selected:
        return AppColors.primaryBlue;
      case DayState.urgent:
        return AppColors.urgentOrange;
      case DayState.important:
        return AppColors.importantPurple;
      case DayState.softSelected:
        return AppColors.lightBlue;
      case DayState.normal:
      default:
        return AppColors.white;
    }
  }

  Color _getTextColor() {
    if (state == DayState.normal) {
      return AppColors.textDark;
    }
    return AppColors.white;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          shape: BoxShape.circle,
          boxShadow: state == DayState.normal
              ? []
              : [
                  BoxShadow(
                    color: _getBackgroundColor().withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: Text(
          day.toString(),
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: _getTextColor(),
          ),
        ),
      ),
    );
  }
}
