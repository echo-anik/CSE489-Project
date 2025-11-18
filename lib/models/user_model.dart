import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String id;
  
  @JsonKey(name: 'firebase_uid')
  final String firebaseUid;
  
  final String email;
  
  @JsonKey(name: 'display_name')
  final String? displayName;
  
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  
  @JsonKey(name: 'last_synced')
  final DateTime? lastSynced;

  UserModel({
    required this.id,
    required this.firebaseUid,
    required this.email,
    this.displayName,
    required this.createdAt,
    required this.updatedAt,
    this.lastSynced,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    String? id,
    String? firebaseUid,
    String? email,
    String? displayName,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastSynced,
  }) {
    return UserModel(
      id: id ?? this.id,
      firebaseUid: firebaseUid ?? this.firebaseUid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSynced: lastSynced ?? this.lastSynced,
    );
  }

  String get initials {
    if (displayName != null && displayName!.isNotEmpty) {
      final parts = displayName!.split(' ');
      if (parts.length >= 2) {
        return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
      }
      return displayName![0].toUpperCase();
    }
    return email[0].toUpperCase();
  }
}
