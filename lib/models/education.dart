import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.title,
    required this.description,
    required this.educationLevel,
    this.educationUrl = '',
    this.educationImageUrl = '',
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;
  final String description;

  @JsonKey(defaultValue: '')
  final String educationLevel;

  @JsonKey(defaultValue: '')
  final String educationUrl;

  @JsonKey(defaultValue: '')
  final String educationImageUrl;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
