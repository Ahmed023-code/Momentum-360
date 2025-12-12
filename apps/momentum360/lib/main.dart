import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    // Enable offline persistence for Firestore
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
    
    runApp(const Momentum360App());
  } catch (e) {
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Firebase initialization error: $e'),
        ),
      ),
    ));
  }
}

class Momentum360App extends StatelessWidget {
  const Momentum360App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Momentum 360',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _firebaseInitialized = false;
  bool _firestoreReachable = false;
  String _testResult = 'Testing...';
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _checkFirebase();
    _testFirestore();
  }

  void _checkFirebase() {
    try {
      final app = Firebase.app();
      setState(() {
        _firebaseInitialized = true;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Firebase check error: $e';
      });
    }
  }

  Future<void> _testFirestore() async {
    try {
      // Only test in dev environment
      const isDev = bool.fromEnvironment('DEV', defaultValue: true);
      if (!isDev) {
        setState(() {
          _testResult = 'Skipped (prod mode)';
        });
        return;
      }

      // Test write
      await FirebaseFirestore.instance
          .collection('_test')
          .doc('connection')
          .set({
        'timestamp': FieldValue.serverTimestamp(),
        'test': true,
      });

      // Test read
      final doc = await FirebaseFirestore.instance
          .collection('_test')
          .doc('connection')
          .get();

      if (doc.exists) {
        setState(() {
          _firestoreReachable = true;
          _testResult = 'Success: Read and write working';
        });
      } else {
        setState(() {
          _testResult = 'Warning: Write succeeded but read failed';
        });
      }
    } catch (e) {
      setState(() {
        _firestoreReachable = false;
        _testResult = 'Error: $e';
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Momentum 360'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Firebase Status',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _StatusRow(
              label: 'Firebase Initialized',
              status: _firebaseInitialized,
            ),
            const SizedBox(height: 16),
            _StatusRow(
              label: 'Firestore Reachable',
              status: _firestoreReachable,
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Test Result:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(_testResult),
                    if (_errorMessage.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Error Details:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _testFirestore,
              child: const Text('Retry Firestore Test'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label;
  final bool status;

  const _StatusRow({
    required this.label,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          status ? Icons.check_circle : Icons.error,
          color: status ? Colors.green : Colors.red,
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
