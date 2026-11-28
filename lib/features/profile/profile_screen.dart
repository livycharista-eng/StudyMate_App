
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:studymate/data/local/hive_service.dart';
import 'package:studymate/data/services/firestore_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Student Name';
  String _email = '';
  String _major = 'Computer Science';
  String _university = 'Your University';

  String? _profileImagePath;
  bool _isLoading = true;
  bool _isSaving = false;

  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      final document = await FirestoreService().profile.get();
      final data = document.data();

      final imagePath = HiveService.profileBox.get(
        'profileImagePath_${user.uid}',
      );

      if (!mounted) return;

      setState(() {
        _name = data?['name'] ?? 'Student Name';
        _email = user.email ?? '';
        _major = data?['major'] ?? 'Computer Science';
        _university = data?['university'] ?? 'Your University';
        _profileImagePath = imagePath;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Failed to load profile: $e');

      if (!mounted) return;

      setState(() {
        _email = user.email ?? '';
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load profile information.'),
        ),
      );
    }
  }

  Future<void> _pickProfileImage() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final XFile? selectedImage = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 800,
      );

      if (selectedImage == null) return;

      final directory = await getApplicationDocumentsDirectory();
      final fileName =
          '${user.uid}_${DateTime.now().millisecondsSinceEpoch}${p.extension(selectedImage.path)}';

      final savedImage = await File(selectedImage.path).copy(
        p.join(directory.path, fileName),
      );

      await HiveService.profileBox.put(
        'profileImagePath_${user.uid}',
        savedImage.path,
      );

      if (!mounted) return;

      setState(() {
        _profileImagePath = savedImage.path;
      });
    } catch (e) {
      debugPrint('Failed to select profile image: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to update profile picture.'),
        ),
      );
    }
  }

  Future<void> _editProfile() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return _EditProfileDialog(
          name: _name,
          major: _major,
          university: _university,
        );
      },
    );

    if (result == null) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await FirestoreService().profile.set(
        {
          'name': result['name'],
          'major': result['major'],
          'university': result['university'],
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      if (!mounted) return;

      setState(() {
        _name = result['name']!;
        _major = result['major']!;
        _university = result['university']!;
        _isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
        ),
      );
    } catch (e) {
      debugPrint('Failed to update profile: $e');

      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to update profile. Please try again.'),
        ),
      );
    }
  }

  Future<void> _logout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Log Out'),
          content: const Text(
            'Are you sure you want to log out of your account?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Log Out',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true) return;

    try {
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      debugPrint('Failed to log out: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to log out. Please try again.'),
        ),
      );
    }
  }

  void _showAbout() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('About StudyMate'),
          content: const Text(
            'StudyMate is a study companion application designed '
            'to help students organize their schedules, manage tasks, '
            'and build productive study habits through focused study sessions.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBF6EF),
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Color(0xFF34313B),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF8D75B5),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileCard(),
                  const SizedBox(height: 28),

                  _buildSectionTitle('Account Information'),
                  const SizedBox(height: 12),

                  _ProfileTile(
                    icon: Icons.person_outline,
                    title: 'Full Name',
                    subtitle: _name,
                  ),
                  _ProfileTile(
                    icon: Icons.email_outlined,
                    title: 'Email Address',
                    subtitle: _email.isEmpty ? 'Not available' : _email,
                  ),
                  _ProfileTile(
                    icon: Icons.school_outlined,
                    title: 'Major',
                    subtitle: _major,
                  ),
                  _ProfileTile(
                    icon: Icons.account_balance_outlined,
                    title: 'University',
                    subtitle: _university,
                  ),

                  const SizedBox(height: 28),

                  _buildSectionTitle('App Settings'),
                  const SizedBox(height: 12),

                  _ProfileTile(
                    icon: Icons.info_outline,
                    title: 'About StudyMate',
                    subtitle: 'Learn more about the application',
                    onTap: _showAbout,
                    showArrow: true,
                  ),

                  const SizedBox(height: 28),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _logout,
                      icon: const Icon(Icons.logout),
                      label: const Text('Log Out'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade400,
                        side: BorderSide(
                          color: Colors.red.shade200,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Center(
                    child: Text(
                      'StudyMate',
                      style: TextStyle(
                        color: Color(0xFF9B94A5),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileCard() {
    final hasImage = _profileImagePath != null &&
        File(_profileImagePath!).existsSync();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 48,
                backgroundColor: const Color(0xFFF6D6E3),
                backgroundImage: hasImage
                    ? FileImage(File(_profileImagePath!))
                    : null,
                child: hasImage
                    ? null
                    : const Icon(
                        Icons.person,
                        size: 48,
                        color: Color(0xFF8D75B5),
                      ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onTap: _pickProfileImage,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFF8D75B5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 17,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            _name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF34313B),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            _major,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF6E6878),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isSaving ? null : _editProfile,
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: Text(_isSaving ? 'Saving...' : 'Edit Profile'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8D75B5),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFF34313B),
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({
    required this.name,
    required this.major,
    required this.university,
  });

  final String name;
  final String major;
  final String university;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController nameController;
  late final TextEditingController majorController;
  late final TextEditingController universityController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    majorController = TextEditingController(text: widget.major);
    universityController = TextEditingController(
      text: widget.university,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    majorController.dispose();
    universityController.dispose();
    super.dispose();
  }

  void _save() {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name cannot be empty.'),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'major': majorController.text.trim(),
      'university': universityController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _EditField(
              controller: nameController,
              label: 'Full Name',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 14),
            _EditField(
              controller: majorController,
              label: 'Major',
              icon: Icons.school_outlined,
            ),
            const SizedBox(height: 14),
            _EditField(
              controller: universityController,
              label: 'University',
              icon: Icons.account_balance_outlined,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8D75B5),
            foregroundColor: Colors.white,
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _EditField extends StatelessWidget {
  const _EditField({
    required this.controller,
    required this.label,
    required this.icon,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.showArrow = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF6D6E3).withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF8D75B5),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF34313B),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF6E6878),
            fontSize: 13,
          ),
        ),
        trailing: showArrow
            ? const Icon(
                Icons.chevron_right,
                color: Color(0xFF9B94A5),
              )
            : null,
      ),
    );
  }
}
