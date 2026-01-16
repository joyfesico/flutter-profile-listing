import '../models/user_profile.dart';

class DummyData {
  static final List<UserProfile> profiles = [
    UserProfile(
      id: 1,
      name: 'Sarah Johnson',
      email: 'sarah.johnson@example.com',
      phone: '+1 (555) 123-4567',
      bio: 'Passionate about design and technology. Coffee enthusiast.',
      imageUrl: 'https://i.pravatar.cc/150?img=1',
      location: 'San Francisco, CA',
      profession: 'UI/UX Designer',
    ),
    UserProfile(
      id: 2,
      name: 'Michael Chen',
      email: 'michael.chen@example.com',
      phone: '+1 (555) 234-5678',
      bio: 'Full-stack developer exploring Flutter and modern web tech.',
      imageUrl: 'https://i.pravatar.cc/150?img=2',
      location: 'New York, NY',
      profession: 'Software Engineer',
    ),
    UserProfile(
      id: 3,
      name: 'Emily Rodriguez',
      email: 'emily.rodriguez@example.com',
      phone: '+1 (555) 345-6789',
      bio: 'Product manager with a keen eye for user experience.',
      imageUrl: 'https://i.pravatar.cc/150?img=3',
      location: 'Austin, TX',
      profession: 'Product Manager',
    ),
    UserProfile(
      id: 4,
      name: 'David Kim',
      email: 'david.kim@example.com',
      phone: '+1 (555) 456-7890',
      bio: 'Mobile app developer specializing in Flutter and native development.',
      imageUrl: 'https://i.pravatar.cc/150?img=4',
      location: 'Seattle, WA',
      profession: 'Mobile Developer',
    ),
    UserProfile(
      id: 5,
      name: 'Jessica Martinez',
      email: 'jessica.martinez@example.com',
      phone: '+1 (555) 567-8901',
      bio: 'Data scientist passionate about machine learning and analytics.',
      imageUrl: 'https://i.pravatar.cc/150?img=5',
      location: 'Boston, MA',
      profession: 'Data Scientist',
    ),
  ];
}
