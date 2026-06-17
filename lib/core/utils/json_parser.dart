List<Map<String, dynamic>> parseMapList(dynamic data) {
  if (data is List) {
    return data
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  if (data is Map<String, dynamic>) {
    for (final key in const ['data', 'items', 'result', 'value']) {
      final value = data[key];
      if (value is List) {
        return value
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }
    }
  }

  return [];
}

Map<String, dynamic> parseMap(dynamic data) {
  if (data is Map<String, dynamic>) return data;
  if (data is Map) return Map<String, dynamic>.from(data);
  return {};
}

String? jsonString(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

int jsonInt(dynamic value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is double) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}

double jsonDouble(dynamic value, {double fallback = 0}) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  final normalized = value?.toString().replaceAll(',', '') ?? '';
  return double.tryParse(normalized) ?? fallback;
}

bool jsonBool(dynamic value, {bool fallback = false}) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  final text = value?.toString().toLowerCase();
  if (text == 'true') return true;
  if (text == 'false') return false;
  return fallback;
}

T? pick<T>(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    final value = json[key];
    if (value != null) return value as T;
  }
  return null;
}

String? pickString(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    final value = jsonString(json[key]);
    if (value != null) return value;
  }
  return null;
}

double? pickDouble(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    final value = json[key];
    if (value != null) return jsonDouble(value);
  }
  return null;
}

int? pickInt(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    final value = json[key];
    if (value != null) return jsonInt(value);
  }
  return null;
}

bool isNetworkUrl(String? value) {
  if (value == null || value.isEmpty) return false;
  return value.startsWith('http://') || value.startsWith('https://');
}
