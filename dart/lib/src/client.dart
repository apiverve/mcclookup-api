import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Validation rule for a parameter.
class ValidationRule {
  final String type;
  final bool required;
  final num? min;
  final num? max;
  final int? minLength;
  final int? maxLength;
  final String? format;
  final List<String>? enumValues;

  const ValidationRule({
    required this.type,
    required this.required,
    this.min,
    this.max,
    this.minLength,
    this.maxLength,
    this.format,
    this.enumValues,
  });
}

/// Exception thrown when parameter validation fails.
class McclookupValidationException implements Exception {
  final List<String> errors;

  McclookupValidationException(this.errors);

  @override
  String toString() => 'McclookupValidationException: ${errors.join("; ")}';
}

/// Format validation patterns.
final _formatPatterns = {
  'email': RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$'),
  'url': RegExp(r'^https?://.+'),
  'ip': RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$'),
  'date': RegExp(r'^\d{4}-\d{2}-\d{2}$'),
  'hexColor': RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'),
};

/// MCC Code Lookup API client.
///
/// For more information, visit: https://apiverve.com/marketplace/mcclookup?utm_source=dart&utm_medium=referral&utm_content=readme
///
/// Parameters:
/// * [code] - One MCC, or several separated by commas (up to 5 on Free, 50 on paid plans). A range such as 3000-3299 returns the range group [maxLength: 1000]
/// * [search] - Keywords to search code descriptions and categories. Everyday words work too, such as coffee, gas station, uber or atm [maxLength: 200]
/// * [category] - Only return codes in this broad category, alone to browse it or with search to narrow it: agricultural, contractors, airlines, car_rental, lodging, travel, transportation, utilities_telecom, wholesale, retail, grocery, automotive, clothing, restaurants, direct_marketing, financial, gambling, personal_services, business_services, repair, entertainment, healthcare, professional, education, organizations or government [maxLength: 60]
/// * [limit] - Maximum search or category results (1-25); free plans get up to 5 [min: 1, max: 25]
class McclookupClient {
  final String apiKey;
  final String baseUrl;
  final http.Client _httpClient;

  /// Validation rules for parameters.
  static final Map<String, ValidationRule> _validationRules = <String, ValidationRule>{
    'code': ValidationRule(type: 'string', required: false, maxLength: 1000),
    'search': ValidationRule(type: 'string', required: false, maxLength: 200),
    'category': ValidationRule(type: 'string', required: false, maxLength: 60),
    'limit': ValidationRule(type: 'integer', required: false, min: 1, max: 25),
  };

  McclookupClient(this.apiKey, {
    this.baseUrl = 'https://api.apiverve.com/v1/mcclookup',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  /// Validates parameters against defined rules.
  /// Throws [McclookupValidationException] if validation fails.
  void _validateParams(Map<String, dynamic> params) {
    final errors = <String>[];

    for (final entry in _validationRules.entries) {
      final paramName = entry.key;
      final rule = entry.value;
      final value = params[paramName];

      // Check required
      if (rule.required && (value == null || (value is String && value.isEmpty))) {
        errors.add('Required parameter [$paramName] is missing');
        continue;
      }

      if (value == null) continue;

      // Type-specific validation
      if (rule.type == 'integer' || rule.type == 'number') {
        final numValue = value is num ? value : num.tryParse(value.toString());
        if (numValue == null) {
          errors.add('Parameter [$paramName] must be a valid ${rule.type}');
          continue;
        }
        if (rule.min != null && numValue < rule.min!) {
          errors.add('Parameter [$paramName] must be at least ${rule.min}');
        }
        if (rule.max != null && numValue > rule.max!) {
          errors.add('Parameter [$paramName] must be at most ${rule.max}');
        }
      } else if (rule.type == 'string' && value is String) {
        if (rule.minLength != null && value.length < rule.minLength!) {
          errors.add('Parameter [$paramName] must be at least ${rule.minLength} characters');
        }
        if (rule.maxLength != null && value.length > rule.maxLength!) {
          errors.add('Parameter [$paramName] must be at most ${rule.maxLength} characters');
        }
        if (rule.format != null && _formatPatterns.containsKey(rule.format)) {
          if (!_formatPatterns[rule.format]!.hasMatch(value)) {
            errors.add('Parameter [$paramName] must be a valid ${rule.format}');
          }
        }
      }

      // Enum validation
      if (rule.enumValues != null && rule.enumValues!.isNotEmpty) {
        if (!rule.enumValues!.contains(value.toString())) {
          errors.add('Parameter [$paramName] must be one of: ${rule.enumValues!.join(", ")}');
        }
      }
    }

    if (errors.isNotEmpty) {
      throw McclookupValidationException(errors);
    }
  }

  /// Execute a request to the MCC Code Lookup API.
  ///
  /// Parameters are validated before sending the request.
  Future<McclookupResponse> execute(Map<String, dynamic> params) async {
    // Validate parameters
    _validateParams(params);
    if (apiKey.isEmpty) {
      throw McclookupException('API key is required. Get your API key at: https://apiverve.com');
    }

    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: params.map((key, value) => MapEntry(key, value.toString())),
      );

      final response = await _httpClient.get(
        uri,
        headers: {
          'x-api-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return McclookupResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw McclookupException('Invalid API key');
      } else if (response.statusCode == 404) {
        throw McclookupException('Resource not found');
      } else {
        throw McclookupException('API error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is McclookupException) rethrow;
      throw McclookupException('Request failed: $e');
    }
  }


  /// Close the HTTP client.
  void close() {
    _httpClient.close();
  }
}

/// Exception thrown by the MCC Code Lookup API client.
class McclookupException implements Exception {
  final String message;

  McclookupException(this.message);

  @override
  String toString() => 'McclookupException: $message';
}
