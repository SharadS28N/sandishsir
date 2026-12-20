class AppUserProfile {
  const AppUserProfile({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.isAnonymous,
    this.tier = 'Private Client',
    this.photoUrl,
  });

  final String uid;
  final String email;
  final String displayName;
  final bool isAnonymous;
  final String tier;
  final String? photoUrl;
}
