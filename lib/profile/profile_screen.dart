
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:personalapp/login_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  bool isEditing = false;

  final _nameController =
  TextEditingController(text: 'David Beckham');

  final _emailController =
  TextEditingController(text: 'davidbeckham@gmail.com');

  final _companyController =
  TextEditingController(text: 'DITS');

  final _contactController =
  TextEditingController(text: '08003453333');

  late Map<String, String> originalDetails;

  @override
  void initState() {
    super.initState();
    originalDetails = getDetails();
  }

  Map<String, String> getDetails() {
    return {
      'name': _nameController.text,
      'email': _emailController.text,
      'company': _companyController.text,
      'contact': _contactController.text,
    };
  }

  void toggleEdit() {
    setState(() {
      if (isEditing) {
        originalDetails = getDetails();
        isEditing = false;
      } else {
        originalDetails = getDetails();
        isEditing = true;
      }
    });
  }

  void cancelEdit() {
    setState(() {
      _nameController.text = originalDetails['name']!;
      _emailController.text = originalDetails['email']!;
      _companyController.text = originalDetails['company']!;
      _contactController.text = originalDetails['contact']!;

      isEditing = false;
    });
  }

  Widget profileField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required ColorScheme colors,
    TextInputType keyboardType = TextInputType.text,
  }) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: controller,
            readOnly: !isEditing,
            keyboardType: keyboardType,

            style: TextStyle(
              fontSize: 14,
              color: colors.onSurface,
            ),

            decoration: InputDecoration(

              prefixIcon: Icon(
                icon,
                color: colors.onSurfaceVariant,
                size: 21,
              ),

              filled: true,

              fillColor: isEditing
                  ? colors.surface
                  : colors.surfaceContainerHighest,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 16,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: colors.outlineVariant,
                ),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: colors.outlineVariant,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: colors.primary,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _contactController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: theme.appBarTheme.backgroundColor,
        foregroundColor: colors.onSurface,
        elevation: 0,
        centerTitle: false,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // PROFILE HEADER

            Container(
              width: double.infinity,

              padding: const EdgeInsets.symmetric(
                vertical: 25,
              ),

              decoration: BoxDecoration(
                color: colors.surfaceContainer,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  CircleAvatar(
                    radius: 48,

                    backgroundImage: const AssetImage(
                      'assets/images/steam avatar.png',
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    _nameController.text,

                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    _companyController.text,

                    style: TextStyle(
                      fontSize: 13,
                      color: colors.onSurfaceVariant,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            // PERSONAL INFORMATION

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: colors.surfaceContainer,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    'Personal Information',

                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 20),

                  profileField(
                    label: 'Full Name',
                    controller: _nameController,
                    icon: Icons.person_outline,
                    colors: colors,
                  ),

                  profileField(
                    label: 'Email Address',
                    controller: _emailController,
                    icon: Icons.email_outlined,
                    colors: colors,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  profileField(
                    label: 'Company',
                    controller: _companyController,
                    icon: Icons.business_outlined,
                    colors: colors,
                  ),

                  profileField(
                    label: 'Contact',
                    controller: _contactController,
                    icon: Icons.phone_outlined,
                    colors: colors,
                    keyboardType: TextInputType.phone,
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            // EDIT / SAVE BUTTON

            SizedBox(
              width: double.infinity,
              height: 52,

              child: ElevatedButton(

                onPressed: toggleEdit,

                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  elevation: 0,
                ),

                child: Text(
                  isEditing ? 'Save Changes' : 'Edit Profile',

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // CANCEL BUTTON

            if (isEditing) ...[

              const SizedBox(height: 10),

              TextButton(
                onPressed: cancelEdit,

                child: Text(
                  'Cancel',

                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 15,
                  ),
                ),
              ),

            ],

            const SizedBox(height: 15),

            // LOGOUT BUTTON

            SizedBox(
              width: double.infinity,
              height: 52,

              child: OutlinedButton.icon(

                onPressed: () async {

                  await FirebaseAuth.instance.signOut();

                  if (!context.mounted) return;

                  Navigator.pushAndRemoveUntil(
                    context,

                    MaterialPageRoute(
                      builder: (context) => const LoginPage(),
                    ),

                        (route) => false,
                  );
                },

                icon: const Icon(Icons.logout),

                label: const Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.error,

                  side: BorderSide(
                    color: colors.error,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
