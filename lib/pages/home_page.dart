import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _auth = AuthService();
  final _store = StorageService();
  String? _email;
  Map<String, dynamic>? _profile;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final user = _auth.currentUser();
    _email = user?.email;
    _profile = await _auth.fetchProfile();
    setState(() {});
  }

  Future<void> _logout() async {
    await _auth.signOut();
    await _store.clearAll();
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    final name = _profile?['name'] ?? _email ?? 'User';
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, $name'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello, $name', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 10),
            Text('UID: ${_auth.currentUser()?.uid ?? "—"}'),
            const SizedBox(height: 20),
            const Text(
              'Add a profile card, feed, or whatever creative stuff here',
            ),
          ],
        ),
      ),
    );
  }
}
