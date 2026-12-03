class AppUser {
  final String id;
  final String name;
  final String email;
  final String? profilePicture;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.profilePicture,
  });
}
