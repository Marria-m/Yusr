/// Contract-aligned Dart models for Child Profile Setup (UC `C1`, `C6`, `C13`).
///
/// Mirrors the merged OpenAPI schemas under `api-contract/schemas/`:
/// - `child/Companion.yaml` (`Boy`, `Girl`)
/// - `child/ReadingSettings.yaml` (`fontSize: 14..48`, spacing, syllable colors, highlight color, focus mode)
/// - `child/ReadingLevel.yaml` (`integer >= 1`)
/// - `content/Topic.yaml` (`id`, `name`, `slug`, `description`, `iconUrl`)
/// - `reading/AssessmentResult.yaml` (`accuracyScore: 0..1`, `wordsPerMinute`, `recommendedLevel`)
library;

/// Matches `api-contract/schemas/child/Companion.yaml` (`enum: [Boy, Girl]`).
enum ChildAvatar {
  boy('Boy'),
  girl('Girl');

  /// Exact enum string expected by the backend API (`PATCH /v1/children/{childId}`).
  final String apiValue;

  const ChildAvatar(this.apiValue);

  /// Parses the API enum value (`'Boy'` / `'Girl'`), defaulting to [girl].
  static ChildAvatar fromApi(String? value) {
    if (value?.toLowerCase() == 'boy') return ChildAvatar.boy;
    return ChildAvatar.girl;
  }
}

/// Matches `api-contract/schemas/content/Topic.yaml` for `GET /v1/topics`.
class ReadingTopicItem {
  final String id;
  final String name;
  final String slug;
  final String? description;
  final String? iconUrl;

  const ReadingTopicItem({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.iconUrl,
  });

  factory ReadingTopicItem.fromJson(Map<String, dynamic> json) {
    return ReadingTopicItem(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String?,
      iconUrl: json['iconUrl'] as String?,
    );
  }
}

/// Matches `api-contract/schemas/child/ReadingSettings.yaml` (`UC #C6, #C13, #P4`).
/// All reading text uses the `Maqroo` font.
class ChildReadingSettings {
  static const int minFontSize = 14;
  static const int maxFontSize = 48;

  final int fontSize;
  final double letterSpacing;
  final double wordSpacing;
  final double lineSpacing;
  final double lineWidth;
  final bool syllableColorsEnabled;
  final String highlightColor;
  final bool focusModeEnabled;

  const ChildReadingSettings({
    this.fontSize = 36,
    this.letterSpacing = 0.0,
    this.wordSpacing = 4.0,
    this.lineSpacing = 1.5,
    this.lineWidth = 100.0,
    this.syllableColorsEnabled = true,
    this.highlightColor = '#FFF0AE',
    this.focusModeEnabled = false,
  }) : assert(
          fontSize >= minFontSize && fontSize <= maxFontSize,
          'fontSize must be between 14 and 48 per ReadingSettings.yaml',
        );

  ChildReadingSettings copyWith({
    int? fontSize,
    double? letterSpacing,
    double? wordSpacing,
    double? lineSpacing,
    double? lineWidth,
    bool? syllableColorsEnabled,
    String? highlightColor,
    bool? focusModeEnabled,
  }) {
    final int nextFont =
        (fontSize ?? this.fontSize).clamp(minFontSize, maxFontSize);
    return ChildReadingSettings(
      fontSize: nextFont,
      letterSpacing: (letterSpacing ?? this.letterSpacing).clamp(0.0, 10.0),
      wordSpacing: (wordSpacing ?? this.wordSpacing).clamp(0.0, 20.0),
      lineSpacing: (lineSpacing ?? this.lineSpacing).clamp(1.0, 3.0),
      lineWidth: (lineWidth ?? this.lineWidth).clamp(40.0, 100.0),
      syllableColorsEnabled:
          syllableColorsEnabled ?? this.syllableColorsEnabled,
      highlightColor: highlightColor ?? this.highlightColor,
      focusModeEnabled: focusModeEnabled ?? this.focusModeEnabled,
    );
  }

  /// Payload for `PATCH /v1/children/{childId}/reading-settings`.
  Map<String, dynamic> toJson() => {
        'fontSize': fontSize,
        'letterSpacing': letterSpacing,
        'wordSpacing': wordSpacing,
        'lineSpacing': lineSpacing,
        'lineWidth': lineWidth,
        'syllableColorsEnabled': syllableColorsEnabled,
        'highlightColor': highlightColor,
        'focusModeEnabled': focusModeEnabled,
      };
}

/// Request payload for `POST /v1/children/{childId}/assessments` (`UC #C1`).
class AssessmentSubmission {
  final double accuracyScore;
  final double? wordsPerMinute;

  const AssessmentSubmission({
    required this.accuracyScore,
    this.wordsPerMinute,
  });

  /// Computes a provisional local recommended level (`integer >= 1`) matching
  /// `ReadingLevel.yaml` until connected to the backend DecisionEngine.
  int get estimatedRecommendedLevel {
    if (accuracyScore >= 0.85) return 3;
    if (accuracyScore >= 0.6) return 2;
    return 1;
  }

  Map<String, dynamic> toJson() => {
        'accuracyScore': accuracyScore.clamp(0.0, 1.0),
        if (wordsPerMinute != null) 'wordsPerMinute': wordsPerMinute,
      };
}

/// Request payload for `PUT /v1/children/{childId}/starting-level` (`UC #C1`).
class StartingLevelUpdate {
  final int startingLevel;
  final bool isLevelProvisional;

  const StartingLevelUpdate({
    required this.startingLevel,
    required this.isLevelProvisional,
  }) : assert(startingLevel >= 1, 'startingLevel must be >= 1');

  /// Provisional beginner level used when the mic is unavailable (`UC #C1 2.6`)
  /// or the assessment is postponed/skipped.
  static const StartingLevelUpdate provisionalBeginner = StartingLevelUpdate(
    startingLevel: 1,
    isLevelProvisional: true,
  );

  Map<String, dynamic> toJson() => {
        'startingLevel': startingLevel,
        'isLevelProvisional': isLevelProvisional,
      };
}
