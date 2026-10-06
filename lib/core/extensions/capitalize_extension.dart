extension CapitalizeExtension on String {
  String toCapitalized() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String initials() {
    final trimmed = trim();
    if (trimmed.isEmpty) return '';

    final parts = trimmed.split(RegExp(r'\s+'));

    if (parts.length == 1) {
      return parts[0].substring(0, 1).toUpperCase();
    }

    final firstInitial = parts.first.isNotEmpty ? parts.first[0] : '';
    final lastInitial = parts.last.isNotEmpty ? parts.last[0] : '';

    return '$firstInitial$lastInitial'.toUpperCase();
  }
}
