import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// User roles in the system
enum UserRole {
  driver,
  manager,
  admin,
}

/// User model for authentication and profile
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String name,
    required UserRole role,
    String? phone,
    String? avatarUrl,
    String? assignedManagerId,
    @Default([]) List<String> assignedDriverIds,
    DateTime? createdAt,
    DateTime? lastLoginAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}

/// Extension for role-based access checks
extension UserRoleExtension on UserModel {
  bool get isDriver => role == UserRole.driver;
  bool get isManager => role == UserRole.manager;
  bool get isAdmin => role == UserRole.admin;
  
  bool canViewDriver(String driverId) {
    if (isAdmin) return true;
    if (isManager) return assignedDriverIds.contains(driverId);
    if (isDriver) return id == driverId;
    return false;
  }
}
