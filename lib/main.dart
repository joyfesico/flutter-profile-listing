import 'package:flutter/material.dart';
import 'data/dummy_data.dart';
import 'models/user_profile.dart';
import 'pages/profile_detail_page.dart';
import 'pages/profile_form_page.dart';
import 'widgets/profile_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile UI App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ProfileListPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileListPage extends StatefulWidget {
  const ProfileListPage({super.key});

  @override
  State<ProfileListPage> createState() => _ProfileListPageState();
}

class _ProfileListPageState extends State<ProfileListPage> {
  late List<UserProfile> _profiles;
  String _searchQuery = '';
  String _selectedProfession = 'All';

  @override
  void initState() {
    super.initState();
    _profiles = List.from(DummyData.profiles);
  }

  Future<void> _refreshProfiles() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _profiles = List.from(DummyData.profiles);
    });
  }

  List<String> _getProfessions() {
    return ['All', ..._profiles.map((p) => p.profession).toSet()];
  }

  @override
  Widget build(BuildContext context) {
    var filteredProfiles = _profiles
        .where((profile) =>
            (profile.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                profile.profession
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase())) &&
            (_selectedProfession == 'All' ||
                profile.profession == _selectedProfession))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profiles'),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshProfiles,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddProfileForm,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshProfiles,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search profiles...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            // Filter by profession
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _getProfessions().length,
                itemBuilder: (context, index) {
                  final profession = _getProfessions()[index];
                  final isSelected = _selectedProfession == profession;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FilterChip(
                      label: Text(profession),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedProfession = profession;
                        });
                      },
                      backgroundColor: Colors.grey[200],
                      selectedColor: Colors.blue.shade300,
                      labelStyle: TextStyle(
                        color:
                            isSelected ? Colors.white : Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: filteredProfiles.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_outline,
                              size: 80, color: Colors.grey[300]),
                          const SizedBox(height: 16),
                          Text(
                            _searchQuery.isEmpty
                                ? 'No profiles available'
                                : 'No profiles found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _searchQuery.isEmpty
                                ? 'Add a new profile to get started'
                                : 'Try a different search term',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredProfiles.length,
                      itemBuilder: (context, index) {
                        return ProfileCard(
                          profile: filteredProfiles[index],
                          onDelete: (profileId) {
                            setState(() {
                              _profiles.removeWhere(
                                  (profile) => profile.id == profileId);
                            });
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProfileDetailPage(
                                  profile: filteredProfiles[index],
                                  onDelete: (profileId) {
                                    setState(() {
                                      _profiles.removeWhere(
                                          (profile) =>
                                              profile.id == profileId);
                                    });
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddProfileForm,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Profile'),
      ),
    );
  }

  void _showAddProfileForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileFormPage(
          onSave: (profile) {
            setState(() {
              _profiles.add(profile);
            });
          },
        ),
      ),
    );
  }
}

// Keeping the old MyHomePage class commented out for reference
/*
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
*/
