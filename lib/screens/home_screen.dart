import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'game_form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> gameCategories = const [
    {'title': 'Badminton', 'image': '🏸'},
    {'title': 'Football', 'image': '⚽'},
    {'title': 'Chess', 'image': '♟️'},
    {'title': 'Swimming', 'image': '🏊'},
    {'title': 'Archery', 'image': '🎯'},
    {'title': 'Netball', 'image': '🤾'},
    {'title': 'Cricket', 'image': '🏏'},
    {'title': 'Hockey', 'image': '🏑'},
    {'title': 'Ping Pong', 'image': '🏓'},
  ];

  void _showUserInfo(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('User Information'),
        content: user != null
            ? Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("UID: ${user.uid}"),
            if (user.displayName != null)
              Text("Name: ${user.displayName}"),
            if (user.email != null) Text("Email: ${user.email}"),
            if (user.phoneNumber != null)
              Text("Phone: ${user.phoneNumber}"),
          ],
        )
            : const Text("No user info available."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          )
        ],
      ),
    );
  }

  void _handleMenuSelection(BuildContext context, String value) {
    switch (value) {
      case 'profile':
        _showUserInfo(context);
        break;
      case 'help':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Help selected")),
        );
        break;
      case 'faqs':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("FAQs selected")),
        );
        break;
      case 'games':
        break;
    }
  }

  void _navigateWithFade(BuildContext context, Widget destination) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => destination,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background7.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Content
          SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Game Categories",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) => _handleMenuSelection(context, value),
                        itemBuilder: (context) => const [
                          PopupMenuItem(value: 'profile', child: Text('Profile')),
                          PopupMenuItem(value: 'help', child: Text('Help')),
                          PopupMenuItem(value: 'faqs', child: Text('FAQs')),
                          PopupMenuItem(value: 'games', child: Text('Game Category')),
                        ],
                        child: const CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage('assets/images/girlavatar.jpg'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Game Grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.builder(
                      itemCount: gameCategories.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final game = gameCategories[index];
                        return GestureDetector(
                          onTap: () {
                            _navigateWithFade(
                              context,
                              GameFormScreen(category: game['title']!),
                            );
                          },
                          child: Card(
                            color: Colors.white.withOpacity(0.85),
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(game['image']!, style: const TextStyle(fontSize: 40)),
                                  const SizedBox(height: 10),
                                  Text(
                                    game['title']!,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "Tap to Register",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
