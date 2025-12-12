// pages/user_management_page.dart
import 'package:flutter/material.dart';

// 🎨 ELIDZ BRAND PALETTE (from logo)
const Color kBrandNavy = Color(0xFF21456B); // deep blue from text
const Color kBrandOrange = Color(0xFFE46F44); // orange from "idz"
const Color kPageBackground = Color(0xFFF8FAFC);
const Color kCardBackground = Colors.white;
const Color kBorderColor = Color(0xFFE2E8F0);
const Color kSubtleText = Color(0xFF6B7280);
const Color kTitleText = Color(0xFF111827);

class UserManagementPage extends StatefulWidget {
  const UserManagementPage({super.key});

  @override
  State<UserManagementPage> createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage> {
  final List<User> _users = [
    User(
      id: '1',
      name: 'Sipho Mbeki',
      email: 'sipho.mbeki@elidz.co.za',
      region: 'Eastern Cape',
      district: 'Buffalo City',
      role: 'Manufacturing Manager',
      status: UserStatus.active,
      company: 'Auto Manufacturers Ltd',
      matches: 12,
      gender: 'Male',
      race: 'Black African',
      age: 35,
      isRegistered: true,
    ),
    User(
      id: '2',
      name: 'Nomsa Dlamini',
      email: 'nomsa.dlamini@elidz.co.za',
      region: 'Eastern Cape',
      district: 'Nelson Mandela Bay',
      role: 'Quality Analyst',
      status: UserStatus.active,
      company: 'Precision Engineering',
      matches: 8,
      gender: 'Female',
      race: 'Black African',
      age: 28,
      isRegistered: false,
    ),
    // White East London IDZ user
    User(
      id: '3',
      name: 'James Peterson',
      email: 'james.peterson@elidz.co.za',
      region: 'Eastern Cape',
      district: 'Buffalo City (East London IDZ)',
      role: 'Investment Promotion Manager',
      status: UserStatus.inactive,
      company: 'East London IDZ',
      matches: 5,
      gender: 'Male',
      race: 'White',
      age: 42,
      isRegistered: true,
    ),
    User(
      id: '4',
      name: 'Lerato Moloi',
      email: 'lerato.moloi@elidz.co.za',
      region: 'Eastern Cape',
      district: 'Buffalo City',
      role: 'Operations Director',
      status: UserStatus.active,
      company: 'IDZ Management',
      matches: 15,
      gender: 'Female',
      race: 'Black African',
      age: 45,
      isRegistered: true,
    ),
    User(
      id: '5',
      name: 'David Chen',
      email: 'david.chen@asiaexports.com',
      region: 'International',
      district: 'Asia Pacific',
      role: 'Export Manager',
      status: UserStatus.inactive,
      company: 'Asia Exports Ltd',
      matches: 3,
      gender: 'Male',
      race: 'Asian',
      age: 38,
      isRegistered: false,
    ),
    User(
      id: '6',
      name: 'Thandiwe Nkosi',
      email: 'thandiwe.nkosi@textile.co.za',
      region: 'Eastern Cape',
      district: 'Amathole',
      role: 'Production Manager',
      status: UserStatus.active,
      company: 'Textile Innovations',
      matches: 7,
      gender: 'Female',
      race: 'Black African',
      age: 32,
      isRegistered: true,
    ),
    User(
      id: '7',
      name: 'Mike Johnson',
      email: 'mike.johnson@automotive.com',
      region: 'KwaZulu-Natal',
      district: 'eThekwini',
      role: 'Supply Chain Manager',
      status: UserStatus.active,
      company: 'Automotive Parts Ltd',
      matches: 9,
      gender: 'Male',
      race: 'White',
      age: 41,
      isRegistered: true,
    ),
    User(
      id: '8',
      name: 'Priya Singh',
      email: 'priya.singh@techsolutions.co.za',
      region: 'Gauteng',
      district: 'Pretoria',
      role: 'IT Manager',
      status: UserStatus.active,
      company: 'Tech Solutions SA',
      matches: 6,
      gender: 'Female',
      race: 'Indian',
      age: 29,
      isRegistered: false,
    ),
    User(
      id: '9',
      name: 'Carlos Mendez',
      email: 'carlos.mendez@exportpartners.com',
      region: 'International',
      district: 'Latin America',
      role: 'Business Development',
      status: UserStatus.inactive,
      company: 'Export Partners Inc',
      matches: 4,
      gender: 'Male',
      race: 'Coloured',
      age: 37,
      isRegistered: true,
    ),
  ];

  String _selectedRegion = 'All';
  String _selectedDistrict = 'All';
  String _selectedStatus = 'All';
  String _selectedGender = 'All';
  String _selectedRace = 'All';
  String _selectedAgeRange = 'All';
  String _selectedRegistration = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _ageRanges = [
    'All',
    '18-25',
    '26-35',
    '36-45',
    '46-55',
    '55+',
  ];

  final List<String> _registrationOptions = [
    'All',
    'Registered',
    'Unregistered',
  ];

  final List<String> _statuses = ['All', 'Active', 'Inactive'];

  List<User> get _filteredUsers {
    return _users.where((user) {
      final matchesRegion =
          _selectedRegion == 'All' || user.region == _selectedRegion;
      final matchesDistrict =
          _selectedDistrict == 'All' || user.district == _selectedDistrict;
      final matchesStatus =
          _selectedStatus == 'All' ||
          user.status.name == _selectedStatus.toLowerCase();
      final matchesGender =
          _selectedGender == 'All' || user.gender == _selectedGender;
      final matchesRace = _selectedRace == 'All' || user.race == _selectedRace;
      final matchesAgeRange =
          _selectedAgeRange == 'All' ||
          _isInAgeRange(user.age, _selectedAgeRange);

      final matchesRegistration =
          _selectedRegistration == 'All' ||
          (_selectedRegistration == 'Registered' && user.isRegistered) ||
          (_selectedRegistration == 'Unregistered' && !user.isRegistered);

      final search = _searchController.text.toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          user.name.toLowerCase().contains(search) ||
          user.email.toLowerCase().contains(search) ||
          user.company.toLowerCase().contains(search);

      return matchesRegion &&
          matchesDistrict &&
          matchesStatus &&
          matchesGender &&
          matchesRace &&
          matchesAgeRange &&
          matchesRegistration &&
          matchesSearch;
    }).toList();
  }

  bool _isInAgeRange(int age, String ageRange) {
    switch (ageRange) {
      case '18-25':
        return age >= 18 && age <= 25;
      case '26-35':
        return age >= 26 && age <= 35;
      case '36-45':
        return age >= 36 && age <= 45;
      case '46-55':
        return age >= 46 && age <= 55;
      case '55+':
        return age > 55;
      default:
        return true;
    }
  }

  List<String> get _regions {
    final regions = _users.map((user) => user.region).toSet().toList();
    regions.insert(0, 'All');
    return regions;
  }

  List<String> get _districts {
    final districts = _users.map((user) => user.district).toSet().toList();
    districts.insert(0, 'All');

    if (_selectedRegion != 'All') {
      final filteredDistricts = _users
          .where((user) => user.region == _selectedRegion)
          .map((user) => user.district)
          .toSet()
          .toList();
      filteredDistricts.insert(0, 'All');
      return filteredDistricts;
    }

    return districts;
  }

  List<String> get _genders {
    final genders = _users.map((user) => user.gender).toSet().toList();
    genders.insert(0, 'All');
    return genders;
  }

  List<String> get _races {
    final races = _users.map((user) => user.race).toSet().toList();
    races.insert(0, 'All');
    return races;
  }

  @override
  void initState() {
    super.initState();
    _selectedDistrict = 'All';
  }

  void _showMatchDetailsDialog(User user) {
    final List<String> matchDetails = List.generate(
      user.matches,
      (index) =>
          'Match ${index + 1}: Example matched SMME / opportunity for ${user.company}',
    );

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: kCardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: kBorderColor),
          ),
          child: Container(
            width: 520,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.people, color: kBrandNavy, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Matches for ${user.name}',
                        style: const TextStyle(
                          color: kTitleText,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: kSubtleText),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  user.matches == 0
                      ? 'No matched SMMEs or opportunities linked to this user yet.'
                      : '${user.matches} matched SMMEs / opportunities linked to this user.',
                  style: const TextStyle(
                    color: kSubtleText,
                    fontSize: 13,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 16),
                if (user.matches == 0)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Text(
                      'Once this user starts matching with SMMEs or funding opportunities, their details will appear here.',
                      style: TextStyle(
                        color: kSubtleText,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 260,
                    child: ListView.separated(
                      itemCount: matchDetails.length,
                      separatorBuilder: (_, __) =>
                          const Divider(color: kBorderColor, height: 16),
                      itemBuilder: (context, index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: kBrandNavy.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: kBrandNavy),
                              ),
                              child: Center(
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(
                                    color: kBrandNavy,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                matchDetails[index],
                                style: const TextStyle(
                                  color: kTitleText,
                                  fontSize: 13,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kPageBackground,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'User Management',
            style: TextStyle(
              color: kTitleText,
              fontSize: 28,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'View and analyse system users and participation patterns',
            style: TextStyle(
              color: kSubtleText,
              fontSize: 14,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 32),

          // Filters + search
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kCardBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kBorderColor),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search users by name, email or company...',
                    hintStyle: const TextStyle(color: kSubtleText),
                    prefixIcon: const Icon(Icons.search, color: kSubtleText),
                    filled: true,
                    fillColor: const Color(0xFFF3F4F6),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  style: const TextStyle(color: kTitleText),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildFilterDropdown(
                      value: _selectedRegion,
                      items: _regions,
                      onChanged: (value) {
                        setState(() {
                          _selectedRegion = value!;
                          _selectedDistrict = 'All';
                        });
                      },
                      label: 'Region',
                    ),
                    _buildFilterDropdown(
                      value: _selectedDistrict,
                      items: _districts,
                      onChanged: (value) =>
                          setState(() => _selectedDistrict = value!),
                      label: 'District',
                    ),
                    _buildFilterDropdown(
                      value: _selectedStatus,
                      items: _statuses,
                      onChanged: (value) =>
                          setState(() => _selectedStatus = value!),
                      label: 'Status',
                    ),
                    _buildFilterDropdown(
                      value: _selectedGender,
                      items: _genders,
                      onChanged: (value) =>
                          setState(() => _selectedGender = value!),
                      label: 'Gender',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildFilterDropdown(
                      value: _selectedRace,
                      items: _races,
                      onChanged: (value) =>
                          setState(() => _selectedRace = value!),
                      label: 'Race',
                    ),
                    _buildFilterDropdown(
                      value: _selectedAgeRange,
                      items: _ageRanges,
                      onChanged: (value) =>
                          setState(() => _selectedAgeRange = value!),
                      label: 'Age Range',
                    ),
                    _buildFilterDropdown(
                      value: _selectedRegistration,
                      items: _registrationOptions,
                      onChanged: (value) =>
                          setState(() => _selectedRegistration = value!),
                      label: 'Registration',
                    ),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _selectedRegion = 'All';
                          _selectedDistrict = 'All';
                          _selectedStatus = 'All';
                          _selectedGender = 'All';
                          _selectedRace = 'All';
                          _selectedAgeRange = 'All';
                          _selectedRegistration = 'All';
                          _searchController.clear();
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kBrandNavy,
                        side: const BorderSide(color: kBrandNavy),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Clear Filters'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Text(
            '${_filteredUsers.length} users found',
            style: const TextStyle(
              color: kSubtleText,
              fontSize: 14,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 16),

          Expanded(
            child: _filteredUsers.isEmpty
                ? const Center(
                    child: Text(
                      'No users found matching your filters',
                      style: TextStyle(
                        color: kSubtleText,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredUsers.length,
                    itemBuilder: (context, index) {
                      final user = _filteredUsers[index];
                      return _UserCard(
                        user: user,
                        onViewMatches: () => _showMatchDetailsDialog(user),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required String label,
  }) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: kSubtleText,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: kBorderColor),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                dropdownColor: Colors.white,
                style: const TextStyle(
                  color: kTitleText,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                ),
                onChanged: onChanged,
                items: items.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(item),
                    ),
                  );
                }).toList(),
                icon: const Icon(Icons.arrow_drop_down, color: kSubtleText),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final User user;
  final VoidCallback onViewMatches;

  const _UserCard({required this.user, required this.onViewMatches});

  @override
  Widget build(BuildContext context) {
    final registrationColor = user.isRegistered
        ? kBrandOrange
        : const Color(0xFF9CA3AF);
    final registrationText = user.isRegistered ? 'REGISTERED' : 'UNREGISTERED';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: kBrandNavy.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: kBrandNavy.withOpacity(0.3)),
                ),
                child: Center(
                  child: Text(
                    user.name.split(' ').map((n) => n[0]).join(),
                    style: const TextStyle(
                      color: kBrandNavy,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: kCardBackground,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: kBrandNavy),
                  ),
                  child: Icon(
                    user.gender == 'Female' ? Icons.female : Icons.male,
                    size: 10,
                    color: kBrandNavy,
                  ),
                ),
              ),
              if (user.isRegistered)
                Positioned(
                  top: -2,
                  right: -2,
                  child: Tooltip(
                    message: 'Registered SMME user',
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: kCardBackground,
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(color: kBrandOrange),
                      ),
                      child: const Icon(
                        Icons.verified,
                        size: 12,
                        color: kBrandOrange,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      user.name,
                      style: const TextStyle(
                        color: kTitleText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(user.status).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: _getStatusColor(user.status)),
                      ),
                      child: Text(
                        user.status.name.toUpperCase(),
                        style: TextStyle(
                          color: _getStatusColor(user.status),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: registrationColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: registrationColor),
                      ),
                      child: Text(
                        registrationText,
                        style: TextStyle(
                          color: registrationColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: const TextStyle(
                    color: kSubtleText,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.company,
                  style: const TextStyle(
                    color: kBrandNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _InfoChip(icon: Icons.location_on, text: user.region),
                    _InfoChip(icon: Icons.map, text: user.district),
                    _InfoChip(icon: Icons.people_outline, text: user.race),
                    _InfoChip(icon: Icons.cake, text: '${user.age} yrs'),
                    Tooltip(
                      message:
                          '${user.matches} matched SMMEs / opportunities.\nClick to view full details.',
                      child: InkWell(
                        onTap: onViewMatches,
                        borderRadius: BorderRadius.circular(6),
                        child: _MatchesChip(matches: user.matches),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Color _getStatusColor(UserStatus status) {
    switch (status) {
      case UserStatus.active:
        return kBrandNavy;
      case UserStatus.inactive:
        return const Color(0xFFE11D48); // soft red
    }
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: kBorderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: kSubtleText),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: kTitleText,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchesChip extends StatelessWidget {
  final int matches;

  const _MatchesChip({required this.matches});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: kBrandNavy.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: kBrandNavy),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.people, size: 12, color: kBrandNavy),
          const SizedBox(width: 4),
          Text(
            '$matches matches',
            style: const TextStyle(
              color: kBrandNavy,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

// Data models
enum UserStatus { active, inactive }

class User {
  final String id;
  final String name;
  final String email;
  final String region;
  final String district;
  final String role;
  final UserStatus status;
  final String company;
  final int matches;
  final String gender;
  final String race;
  final int age;
  final bool isRegistered;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.region,
    required this.district,
    required this.role,
    required this.status,
    required this.company,
    required this.matches,
    required this.gender,
    required this.race,
    required this.age,
    required this.isRegistered,
  });

  User copyWith({UserStatus? status, bool? isRegistered}) {
    return User(
      id: id,
      name: name,
      email: email,
      region: region,
      district: district,
      role: role,
      status: status ?? this.status,
      company: company,
      matches: matches,
      gender: gender,
      race: race,
      age: age,
      isRegistered: isRegistered ?? this.isRegistered,
    );
  }
}
