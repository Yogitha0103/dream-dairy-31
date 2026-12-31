import 'dart:convert';

class UserAccount {
  const UserAccount({
    required this.name,
    required this.email,
    this.isGuest = false,
  });

  final String name;
  final String email;
  final bool isGuest;

  /// Storage key used to isolate each user's private dream entries.
  String get storageKey => isGuest ? 'guest' : email.trim().toLowerCase();

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'isGuest': isGuest,
      };

  factory UserAccount.fromMap(Map<String, dynamic> map) {
    return UserAccount(
      name: map['name'] as String? ?? 'Dreamer',
      email: map['email'] as String? ?? '',
      isGuest: map['isGuest'] as bool? ?? false,
    );
  }

  String toJson() => jsonEncode(toMap());

  factory UserAccount.fromJson(String source) =>
      UserAccount.fromMap(jsonDecode(source) as Map<String, dynamic>);

  static const guest = UserAccount(
    name: 'Guest Dreamer',
    email: 'Local guest session',
    isGuest: true,
  );
}
