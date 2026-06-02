import 'package:flutter/material.dart';
import 'package:th_b3/database/database_helper.dart';
import 'package:th_b3/models/user_profile.dart';
import 'package:th_b3/widgets/about_me_widget.dart';
import 'package:th_b3/widgets/profile_card.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UserProfile? _profile;
  final TextEditingController _aboutMeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await DatabaseHelper.instance.getProfile();
    setState(() {
      _profile = profile;
      _aboutMeController.text = profile.aboutMe;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9), // Light background
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF130160)),
          onPressed: () {},
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF130160),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Circular Avatar Logo
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assets/images/logo.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Name
            Text(
              _profile?.name ?? 'Loading...',
              style: const TextStyle(
                color: Color(0xFF130160),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            // Email
            Text(
              _profile?.email ?? '',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),

            // About me Card
            ProfileCard(
              title: "About me",
              iconUrl: "assets/icons/about_me.svg",
              actionIconUrl: "assets/icons/add.svg", // Changed to add.svg because edit.svg doesn't exist
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text(
                      "About me",
                      style: TextStyle(
                        color: Color(0xFF130160),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    content: AboutMeWidget(controller: _aboutMeController),
                    actions: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF130160),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          if (_profile != null) {
                            _profile!.aboutMe = _aboutMeController.text;
                            await DatabaseHelper.instance.updateProfile(_profile!);
                            setState(() {});
                          }
                          Navigator.pop(context);
                        },
                        child: const Text("SAVE"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "CLOSE",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: _profile != null && _profile!.aboutMe.isNotEmpty
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF130160).withOpacity(0.2)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _profile!.aboutMe,
                        style: const TextStyle(
                          color: Color(0xFF130160),
                          height: 1.5,
                        ),
                      ),
                    )
                  : null,
            ),

            // Work Experience Card
            ProfileCard(
              title: "Work experience",
              iconUrl: "assets/icons/work_experience.svg",
              onTap: () {},
            ),

            // Education Card
            ProfileCard(
              title: "Education",
              iconUrl: "assets/icons/about_me.svg",
              onTap: () {},
            ),

            // Skill Card
            ProfileCard(
              title: "Skill",
              iconUrl: "assets/icons/about_me.svg",
              onTap: () {},
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildSkillChip("Leadership"),
                  _buildSkillChip("Teamwork"),
                  _buildSkillChip("Visioner"),
                  _buildSkillChip("Target oriented"),
                  _buildSkillChip("Consistent"),
                ],
              ),
            ),

            // Language Card
            ProfileCard(
              title: "Language",
              iconUrl: "assets/icons/about_me.svg",
              onTap: () {},
            ),

            // Appreciation Card
            ProfileCard(
              title: "Appreciation",
              iconUrl: "assets/icons/about_me.svg",
              onTap: () {},
            ),

            const SizedBox(height: 24),
            // UPDATE Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF130160),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "UPDATE",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF130160),
          fontSize: 12,
        ),
      ),
    );
  }
}
