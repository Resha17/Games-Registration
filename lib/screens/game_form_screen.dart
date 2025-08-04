import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';

class GameFormScreen extends StatefulWidget {
  final String category;
  const GameFormScreen({super.key, required this.category});

  @override
  State<GameFormScreen> createState() => _GameFormScreenState();
}

class _GameFormScreenState extends State<GameFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final teamController = TextEditingController();
  final contactController = TextEditingController();
  final addressController = TextEditingController();

  void _showSuccessDialog(BuildContext context, Map<String, String> data) {
    showGeneralDialog(
      barrierDismissible: true,
      barrierLabel: "Success",
      context: context,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (ctx, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (context, animation, _, __) {
        return ScaleTransition(
          scale: animation,
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            backgroundColor: Colors.deepPurple.shade50,
            title: Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 8),
                Text("Registration Complete"),
              ],
            ),
            content: Text("You have successfully registered for ${data['category']} 🎉"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    PageRouteBuilder(
                      pageBuilder: (_, __, ___) => const HomeScreen(),
                      transitionDuration: const Duration(milliseconds: 400),
                      transitionsBuilder: (_, animation, __, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                    ),
                        (route) => false,
                  );
                },
                child: const Text("OK", style: TextStyle(color: Colors.deepPurple)),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ViewRegistrationScreen(data: data),
                    ),
                  );
                },
                child: const Text("View My Registration"),
              ),
            ],
          ),
        );
      },
    );
  }

  void submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final userEmail = FirebaseAuth.instance.currentUser?.email ?? 'unknown';

    final data = {
      'name': nameController.text.trim(),
      'age': ageController.text.trim(),
      'team': teamController.text.trim(),
      'contact': contactController.text.trim(),
      'address': addressController.text.trim(),
      'category': widget.category,
      'email': userEmail,
    };

    try {
      await FirebaseFirestore.instance.collection('registrations').add({
        ...data,
        'timestamp': Timestamp.now(),
      });

      _showSuccessDialog(context, data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving registration: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.category} Registration")),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background3.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: 480,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: "Name"),
                        validator: (value) => value == null || value.isEmpty ? "Enter your name" : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: "Age"),
                        validator: (value) => value == null || value.isEmpty ? "Enter your age" : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: teamController,
                        decoration: const InputDecoration(labelText: "Team Name"),
                        validator: (value) => value == null || value.isEmpty ? "Enter your team name" : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: contactController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(labelText: "Contact Number"),
                        validator: (value) => value == null || value.isEmpty ? "Enter contact number" : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: addressController,
                        maxLines: 2,
                        decoration: const InputDecoration(labelText: "Address"),
                        validator: (value) => value == null || value.isEmpty ? "Enter address" : null,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: submitForm,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text("Submit"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ViewRegistrationScreen extends StatelessWidget {
  final Map<String, String> data;

  const ViewRegistrationScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Registration")),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background7.jpeg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            width: 380,
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: data.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${entry.key[0].toUpperCase()}${entry.key.substring(1)}: ",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Expanded(child: Text(entry.value)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
