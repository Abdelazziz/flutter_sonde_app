extension StringNullOrEmpty on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNullOrEmptyWithTrim => this == null || this!.trim().isEmpty;
}
