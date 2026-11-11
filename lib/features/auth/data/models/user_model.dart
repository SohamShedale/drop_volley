import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

const _unset = Object();

class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    required this.photoUrl,
    required this.providerId,
    required this.isEmailVerified,
    required this.createdAtMillis,
  });

  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String providerId;
  final bool isEmailVerified;
  final int createdAtMillis;

  factory UserModel.fromFirebaseUser(fb.User user) {
    final primaryProvider = user.providerData.isNotEmpty ? user.providerData.first.providerId : 'unknown';

    return UserModel(
      id: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      providerId: primaryProvider,
      isEmailVerified: user.emailVerified,
      createdAtMillis: user.metadata.creationTime?.millisecondsSinceEpoch ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  factory UserModel.fromFirestore(Map<String, dynamic> map, String docId) {
    return UserModel(
      id: docId,
      email: map['email'] as String?,
      displayName: map['displayName'] as String?,
      photoUrl: map['photoUrl'] as String?,
      providerId: map['providerId'] as String? ?? '',
      isEmailVerified: map['isEmailVerified'] as bool? ?? false,
      createdAtMillis: (map['createdAtMillis'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  Map<String, dynamic> toFirestore({bool isNewUser = false}) {
    final now = DateTime.now().millisecondsSinceEpoch;

    final data = <String, dynamic>{
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'providerId': providerId,
      'isEmailVerified': isEmailVerified,
      'lastLoginAtMillis': now,
      'updatedAtMillis': now,
    };

    if (isNewUser) {
      data['createdAtMillis'] = createdAtMillis;
    }

    return data;
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      displayName: displayName ?? email?.split('@').first ?? 'Unknown',
      photoUrl: photoUrl,
      isEmailVerified: isEmailVerified,
      provider: switch (providerId) {
        'google.com' => AuthProviderType.google,
        'apple.com' => AuthProviderType.apple,
        'facebook.com' => AuthProviderType.facebook,
        'password' => AuthProviderType.email,
        _ => AuthProviderType.google,
      },
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAtMillis),
    );
  }

  UserModel copyWith({
    String? id,
    Object? email = _unset,
    Object? displayName = _unset,
    String? photoUrl,
    String? providerId,
    bool? isEmailVerified,
    int? createdAtMillis,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: identical(email, _unset) ? this.email : email as String?,
      displayName: identical(displayName, _unset) ? this.displayName : displayName as String?,
      photoUrl: photoUrl ?? this.photoUrl,
      providerId: providerId ?? this.providerId,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
    );
  }

  @override
  List<Object?> get props => [id, email, displayName, photoUrl, providerId, isEmailVerified, createdAtMillis];
}
