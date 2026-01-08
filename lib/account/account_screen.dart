import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  File? _image;
  bool _isEditMode = false;
  final _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  /// Load saved name & photo
  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final imagePath = prefs.getString('profile_image');
    final name = prefs.getString('profile_name') ?? 'Hello Aspirent';

    _nameController.text = name;
    if (imagePath != null) _image = File(imagePath);

    setState(() {});
  }

  /// Pick & save profile image (offline)
  Future<void> _pickImage() async {
    if (!_isEditMode) return;

    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    final dir = await getApplicationDocumentsDirectory();
    final fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg';

    final savedImage = await File(picked.path).copy('${dir.path}/$fileName');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image', savedImage.path);

    imageCache.clear();
    imageCache.clearLiveImages();

    setState(() => _image = savedImage);
  }

  /// Toggle edit / save
  Future<void> _toggleEdit() async {
    if (_isEditMode) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_name', _nameController.text.trim());
    }
    setState(() => _isEditMode = !_isEditMode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 20),
            _buildEditButton(),
            const SizedBox(height: 40),
            _buildCard("My Learnings"),
            const SizedBox(height: 20),
            _buildCard("Saved"),
          ],
        ),
      ),
    );
  }

  // ---------------- UI Widgets ----------------

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "Profile",
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 13, 3, 155),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      children: [
        GestureDetector(
          onTap: _pickImage,
          child: Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: _image != null ? FileImage(_image!) : null,
                child: _image == null
                    ? const Icon(Icons.person, size: 40)
                    : null,
              ),
              if (_isEditMode)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.blue,
                    child: const Icon(
                      Icons.edit,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _isEditMode
                  ? TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "Name",
                        border: OutlineInputBorder(),
                      ),
                    )
                  : Text(
                      _nameController.text,
                      style: const TextStyle(fontSize: 18, color: Colors.black),
                    ),
              SizedBox(height: 10),
              Text("Goverment Aspirent"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEditButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _toggleEdit,
        style: ElevatedButton.styleFrom(
          backgroundColor: _isEditMode ? Colors.green : Colors.blue,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(
          _isEditMode ? "Save Profile" : "Edit Profile",
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildCard(String title) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward, size: 16),
      ),
    );
  }
}
