/// Response models for the Cost of Living API.

/// API Response wrapper.
class CostlivingResponse {
  final String status;
  final dynamic error;
  final CostlivingData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CostlivingResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CostlivingResponse.fromJson(Map<String, dynamic> json) => CostlivingResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CostlivingData.fromJson(json['data']) : null,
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

/// Response data for the Cost of Living API.

class CostlivingData {
  String? searchedLocation;
  String? region;
  String? regionName;
  String? areaType;
  num? costIndex;
  String? description;
  CostlivingDataComponents? components;
  CostlivingDataHousing? housing;
  num? dataYear;
  String? source;
  num? cpi;
  num? usAverageCPI;
  String? period;
  String? cpiRegion;
  String? note;

  CostlivingData({
    this.searchedLocation,
    this.region,
    this.regionName,
    this.areaType,
    this.costIndex,
    this.description,
    this.components,
    this.housing,
    this.dataYear,
    this.source,
    this.cpi,
    this.usAverageCPI,
    this.period,
    this.cpiRegion,
    this.note,
  });

  factory CostlivingData.fromJson(Map<String, dynamic> json) => CostlivingData(
      searchedLocation: json['searchedLocation'],
      region: json['region'],
      regionName: json['regionName'],
      areaType: json['areaType'],
      costIndex: json['costIndex'],
      description: json['description'],
      components: json['components'] != null ? CostlivingDataComponents.fromJson(json['components']) : null,
      housing: json['housing'] != null ? CostlivingDataHousing.fromJson(json['housing']) : null,
      dataYear: json['dataYear'],
      source: json['source'],
      cpi: json['cpi'],
      usAverageCPI: json['usAverageCPI'],
      period: json['period'],
      cpiRegion: json['cpiRegion'],
      note: json['note'],
    );
}

class CostlivingDataComponents {
  num? goods;
  num? housing;
  num? utilities;
  num? otherServices;

  CostlivingDataComponents({
    this.goods,
    this.housing,
    this.utilities,
    this.otherServices,
  });

  factory CostlivingDataComponents.fromJson(Map<String, dynamic> json) => CostlivingDataComponents(
      goods: json['goods'],
      housing: json['housing'],
      utilities: json['utilities'],
      otherServices: json['otherServices'],
    );
}

class CostlivingDataHousing {
  num? medianRent;
  num? medianHomeValue;
  num? medianHouseholdIncome;
  num? rentToIncomePct;
  num? acsYear;

  CostlivingDataHousing({
    this.medianRent,
    this.medianHomeValue,
    this.medianHouseholdIncome,
    this.rentToIncomePct,
    this.acsYear,
  });

  factory CostlivingDataHousing.fromJson(Map<String, dynamic> json) => CostlivingDataHousing(
      medianRent: json['medianRent'],
      medianHomeValue: json['medianHomeValue'],
      medianHouseholdIncome: json['medianHouseholdIncome'],
      rentToIncomePct: json['rentToIncomePct'],
      acsYear: json['acsYear'],
    );
}

class CostlivingRequest {
  String location;
  String? compare;
  double? salary;

  CostlivingRequest({
    required this.location,
    this.compare,
    this.salary,
  });

  Map<String, dynamic> toJson() => {
      'location': location,
      if (compare != null) 'compare': compare,
      if (salary != null) 'salary': salary,
    };
}
