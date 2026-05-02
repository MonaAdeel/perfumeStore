class User {
  final String id;
  final String name;
  final String email;
  final String image;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.image = "https://cdn-icons-png.flaticon.com/512/149/149071.png",
  });
}
