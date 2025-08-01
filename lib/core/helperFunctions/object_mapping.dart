class ObjectMappingLocalToModel {
  static DateTime? parseNullableDateTime(dynamic value) {
    final parsed =
        (value != null && value.toString().trim().isNotEmpty)
            ? DateTime.tryParse(value.toString())
            : null;
    return parsed;
  }

  static double? parseNullableDouble(dynamic value) {
    final parsed =
        (value != null && value.toString().isNotEmpty)
            ? double.tryParse(value.toString())
            : null;
    return parsed;
  }

  static int? parseNullableInt(dynamic value) {
    final parsed =
        (value != null && value.toString().isNotEmpty)
            ? int.tryParse(value.toString())
            : null;
    return parsed;
  }
}
