/// Response models for the MCC Code Lookup API.

/// API Response wrapper.
class McclookupResponse {
  final String status;
  final dynamic error;
  final McclookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  McclookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory McclookupResponse.fromJson(Map<String, dynamic> json) => McclookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? McclookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the MCC Code Lookup API.

class McclookupData {
  num? count;
  List<McclookupDataResultsItem>? results;
  List<dynamic>? notFound;

  McclookupData({
    this.count,
    this.results,
    this.notFound,
  });

  factory McclookupData.fromJson(Map<String, dynamic> json) => McclookupData(
      count: json['count'],
      results: (json['results'] as List?)?.map((e) => McclookupDataResultsItem.fromJson(e)).toList(),
      notFound: (json['notFound'] as List?)?.cast<dynamic>(),
    );
}

class McclookupDataResultsItem {
  String? code;
  String? description;
  dynamic rangeGroup;
  dynamic networkSpecific;
  bool? irsListed;
  String? category;
  String? categoryName;
  bool? irsReportable;
  McclookupDataResultsItemReportingexception? reportingException;
  bool? travelAndEntertainment;
  String? travelAndEntertainmentType;

  McclookupDataResultsItem({
    this.code,
    this.description,
    this.rangeGroup,
    this.networkSpecific,
    this.irsListed,
    this.category,
    this.categoryName,
    this.irsReportable,
    this.reportingException,
    this.travelAndEntertainment,
    this.travelAndEntertainmentType,
  });

  factory McclookupDataResultsItem.fromJson(Map<String, dynamic> json) => McclookupDataResultsItem(
      code: json['code'],
      description: json['description'],
      rangeGroup: json['rangeGroup'],
      networkSpecific: json['networkSpecific'],
      irsListed: json['irsListed'],
      category: json['category'],
      categoryName: json['categoryName'],
      irsReportable: json['irsReportable'],
      reportingException: json['reportingException'] != null ? McclookupDataResultsItemReportingexception.fromJson(json['reportingException']) : null,
      travelAndEntertainment: json['travelAndEntertainment'],
      travelAndEntertainmentType: json['travelAndEntertainmentType'],
    );
}

class McclookupDataResultsItemReportingexception {
  String? regulation;
  String? reason;

  McclookupDataResultsItemReportingexception({
    this.regulation,
    this.reason,
  });

  factory McclookupDataResultsItemReportingexception.fromJson(Map<String, dynamic> json) => McclookupDataResultsItemReportingexception(
      regulation: json['regulation'],
      reason: json['reason'],
    );
}

class McclookupRequest {
  String? code;
  String? search;
  String? category;
  int? limit;

  McclookupRequest({
    this.code,
    this.search,
    this.category,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (code != null) 'code': code,
      if (search != null) 'search': search,
      if (category != null) 'category': category,
      if (limit != null) 'limit': limit,
    };
}
