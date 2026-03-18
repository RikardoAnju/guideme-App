class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String phoneNumber;
  final String gender;
  final String address;
  final String role;
  final bool emailVerified;
  final bool passwordReset;
  final bool passwordResetSuccess;
  final String temporaryResetToken;
  final DateTime? lastPasswordUpdate;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.address,
    required this.role,
    required this.emailVerified,
    required this.passwordReset,
    required this.passwordResetSuccess,
    required this.temporaryResetToken,
    this.lastPasswordUpdate,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id:                   json['id'] ?? '',
      firstName:            json['firstName'] ?? '',
      lastName:             json['lastName'] ?? '',
      username:             json['username'] ?? '',
      email:                json['email'] ?? '',
      phoneNumber:          json['phoneNumber'] ?? '',
      gender:               json['gender'] ?? '',
      address:              json['address'] ?? '',
      role:                 json['role'] ?? 'user',
      emailVerified:        json['emailVerified'] ?? false,
      passwordReset:        json['passwordReset'] ?? false,
      passwordResetSuccess: json['passwordResetSuccess'] ?? false,
      temporaryResetToken:  json['temporaryResetToken'] ?? '',
      lastPasswordUpdate:   json['lastPasswordUpdate'] != null
          ? DateTime.parse(json['lastPasswordUpdate'])
          : null,
      createdAt:            DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id':                   id,
      'firstName':            firstName,
      'lastName':             lastName,
      'username':             username,
      'email':                email,
      'phoneNumber':          phoneNumber,
      'gender':               gender,
      'address':              address,
      'role':                 role,
      'emailVerified':        emailVerified,
      'passwordReset':        passwordReset,
      'passwordResetSuccess': passwordResetSuccess,
      'temporaryResetToken':  temporaryResetToken,
      'lastPasswordUpdate':   lastPasswordUpdate?.toIso8601String(),
      'createdAt':            createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? username,
    String? email,
    String? phoneNumber,
    String? gender,
    String? address,
    String? role,
    bool? emailVerified,
    bool? passwordReset,
    bool? passwordResetSuccess,
    String? temporaryResetToken,
    DateTime? lastPasswordUpdate,
    DateTime? createdAt,
  }) {
    return UserModel(
      id:                   id ?? this.id,
      firstName:            firstName ?? this.firstName,
      lastName:             lastName ?? this.lastName,
      username:             username ?? this.username,
      email:                email ?? this.email,
      phoneNumber:          phoneNumber ?? this.phoneNumber,
      gender:               gender ?? this.gender,
      address:              address ?? this.address,
      role:                 role ?? this.role,
      emailVerified:        emailVerified ?? this.emailVerified,
      passwordReset:        passwordReset ?? this.passwordReset,
      passwordResetSuccess: passwordResetSuccess ?? this.passwordResetSuccess,
      temporaryResetToken:  temporaryResetToken ?? this.temporaryResetToken,
      lastPasswordUpdate:   lastPasswordUpdate ?? this.lastPasswordUpdate,
      createdAt:            createdAt ?? this.createdAt,
    );
  }

  /// Full name helper
  String get fullName => '$firstName $lastName'.trim();
}