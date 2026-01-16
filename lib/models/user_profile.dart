class UserProfile {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String bio;
  final String imageUrl;
  final String location;
  final String profession;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.bio,
    required this.imageUrl,
    required this.location,
    required this.profession,
  });

  factory UserProfile.empty() {
    return UserProfile(
      id: 0,
      name: '',
      email: '',
      phone: '',
      bio: '',
      imageUrl: '',
      location: '',
      profession: '',
    );
  }

  UserProfile copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? bio,
    String? imageUrl,
    String? location,
    String? profession,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
      profession: profession ?? this.profession,
    );
  }
}
