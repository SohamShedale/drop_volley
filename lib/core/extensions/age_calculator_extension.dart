extension AgeCalculatorExtension on String {
  /// Parses a date string formatted as "DD.MM.YYYY" and returns the age as a String.
  /// Returns null (or an empty string / fallback) if the format is invalid.
  String toAgeString({DateTime? referenceDate}) {
    final parts = split('.');
    if (parts.length != 3) return '';

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);

    if (day == null || month == null || year == null) return '';

    final birthDate = DateTime(year, month, day);
    final today = referenceDate ?? DateTime.now();

    var age = today.year - birthDate.year;

    // Check if the birthday has occurred yet this year
    final hasHadBirthdayThisYear =
        today.month > birthDate.month || (today.month == birthDate.month && today.day >= birthDate.day);

    if (!hasHadBirthdayThisYear) {
      age--;
    }

    return age.toString();
  }
}
