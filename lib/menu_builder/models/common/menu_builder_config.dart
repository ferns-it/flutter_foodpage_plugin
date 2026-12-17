// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../../core/constants/enums.dart';

class MenuBuilderConfig {
  final String authenticationKey;
  final DevelopmentMode mode;
  final String geminiAPIKey;
  final String applicationName;
  final bool header;

  MenuBuilderConfig({
    required this.authenticationKey,
    required this.geminiAPIKey,
    this.mode = DevelopmentMode.release,
    required this.applicationName,
    this.header = true,
  });

  MenuBuilderConfig copyWith({
    String? authenticationKey,
    DevelopmentMode? mode,
    String? geminiAPIKey,
    String? applicationName,
    bool? header,
  }) {
    return MenuBuilderConfig(
      authenticationKey: authenticationKey ?? this.authenticationKey,
      mode: mode ?? this.mode,
      geminiAPIKey: geminiAPIKey ?? this.geminiAPIKey,
      applicationName: applicationName ?? this.applicationName,
      header: header ?? this.header,
    );
  }
}
