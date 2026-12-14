class MenuValidators {
  static String? price(String? v) {
    if (v == null || v.trim().isEmpty) return 'Price is required';
    final n = int.tryParse(v.trim());
    if (n == null || n <= 0) return 'Enter a valid price';
    return null;
  }

  /// Khali chhor sakte hain (0 maana jata hai)
  static String? discount(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = int.tryParse(v.trim());
    if (n == null || n < 0 || n > 100) return 'Enter 0 to 100';
    return null;
  }
}