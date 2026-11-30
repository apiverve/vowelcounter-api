/// Response models for the Vowel Counter API.

/// API Response wrapper.
class VowelcounterResponse {
  final String status;
  final dynamic error;
  final VowelcounterData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VowelcounterResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VowelcounterResponse.fromJson(Map<String, dynamic> json) => VowelcounterResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VowelcounterData.fromJson(json['data']) : null,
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

/// Response data for the Vowel Counter API.

class VowelcounterData {
  num? vowels;
  num? consonants;
  num? totalLetters;
  num? vowelPercentage;
  num? consonantPercentage;
  VowelcounterDataVowelbreakdown? vowelBreakdown;
  num? textLength;

  VowelcounterData({
    this.vowels,
    this.consonants,
    this.totalLetters,
    this.vowelPercentage,
    this.consonantPercentage,
    this.vowelBreakdown,
    this.textLength,
  });

  factory VowelcounterData.fromJson(Map<String, dynamic> json) => VowelcounterData(
      vowels: json['vowels'],
      consonants: json['consonants'],
      totalLetters: json['totalLetters'],
      vowelPercentage: json['vowelPercentage'],
      consonantPercentage: json['consonantPercentage'],
      vowelBreakdown: json['vowelBreakdown'] != null ? VowelcounterDataVowelbreakdown.fromJson(json['vowelBreakdown']) : null,
      textLength: json['textLength'],
    );
}

class VowelcounterDataVowelbreakdown {
  num? a;
  num? e;
  num? i;
  num? o;
  num? u;

  VowelcounterDataVowelbreakdown({
    this.a,
    this.e,
    this.i,
    this.o,
    this.u,
  });

  factory VowelcounterDataVowelbreakdown.fromJson(Map<String, dynamic> json) => VowelcounterDataVowelbreakdown(
      a: json['a'],
      e: json['e'],
      i: json['i'],
      o: json['o'],
      u: json['u'],
    );
}

class VowelcounterRequest {
  String text;

  VowelcounterRequest({
    required this.text,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
    };
}
