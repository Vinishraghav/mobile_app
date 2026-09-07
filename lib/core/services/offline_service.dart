import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// OfflineService - Offline mode and content caching
///
/// Features:
/// - Download question packs for offline use
/// - Download flashcard decks
/// - Auto-sync when online
/// - Offline status indicator
/// - Cache management
/// - Storage usage monitoring
/// - Demo implementation (replace with actual storage)
class OfflineService {
  static final OfflineService _instance = OfflineService._internal();
  factory OfflineService() => _instance;
  OfflineService._internal();

  // Connectivity state
  bool _isOnline = true;
  bool _isOfflineMode = false;
  final StreamController<bool> _connectivityController = StreamController.broadcast();

  // Downloaded content
  final Map<String, List<Map<String, dynamic>>> _downloadedQuestions = {};
  final Map<String, List<Map<String, dynamic>>> _downloadedFlashcards = {};
  final Map<String, bool> _downloadedSubjects = {};

  // Storage info
  double _usedStorage = 0.0; // MB
  double _availableStorage = 1000.0; // MB (demo)
  final double _maxStorage = 100.0; // MB

  // Sync state
  bool _needsSync = false;
  final List<Map<String, dynamic>> _pendingUploads = [];

  // Initialize service
  void initialize() {
    _loadDownloadedContent();
    _monitorConnectivity();
    _calculateStorageUsage();
  }

  void _loadDownloadedContent() {
    // Load previously downloaded content (demo data)
    _downloadedSubjects.addAll({
      'Mathematics': true,
      'Physics': true,
      'Computer Science': false,
      'Biology': false,
      'Chemistry': false,
      'English': false,
    });

    // Load demo questions for downloaded subjects
    _downloadedQuestions['Mathematics'] = [
      {
        'id': 'math_offline_1',
        'question': 'What is 2 + 2?',
        'options': ['3', '4', '5', '6'],
        'correctAnswer': 1,
        'subject': 'Mathematics',
        'difficulty': 'Easy',
        'points': 5,
      },
      {
        'id': 'math_offline_2',
        'question': 'Solve for x: x + 5 = 10',
        'options': ['3', '4', '5', '6'],
        'correctAnswer': 2,
        'subject': 'Mathematics',
        'difficulty': 'Easy',
        'points': 5,
      },
    ];

    _downloadedQuestions['Physics'] = [
      {
        'id': 'physics_offline_1',
        'question': 'What is the speed of light?',
        'options': ['3 × 10^6 m/s', '3 × 10^8 m/s', '3 × 10^10 m/s', '3 × 10^12 m/s'],
        'correctAnswer': 1,
        'subject': 'Physics',
        'difficulty': 'Medium',
        'points': 10,
      },
    ];

    // Load demo flashcards
    _downloadedFlashcards['Mathematics'] = [
      {
        'id': 'math_card_1',
        'front': 'What is a derivative?',
        'back': 'A derivative measures how a function changes as its input changes. It represents the slope of the tangent line to the function at a point.',
        'subject': 'Mathematics',
        'difficulty': 'Medium',
      },
      {
        'id': 'math_card_2',
        'front': 'What is the quadratic formula?',
        'back': 'x = (-b ± √(b² - 4ac)) / 2a\n\nUsed to solve quadratic equations of the form ax² + bx + c = 0.',
        'subject': 'Mathematics',
        'difficulty': 'Easy',
      },
    ];

    _downloadedFlashcards['Physics'] = [
      {
        'id': 'physics_card_1',
        'front': 'What is Newton\'s First Law?',
        'back': 'An object at rest stays at rest, and an object in motion stays in motion at constant velocity, unless acted upon by an external force.',
        'subject': 'Physics',
        'difficulty': 'Medium',
      },
    ];
  }

  void _monitorConnectivity() {
    // Monitor connectivity changes
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      final wasOnline = _isOnline;
      _isOnline = result.any((r) => r != ConnectivityResult.none);

      if (wasOnline != _isOnline) {
        _connectivityController.add(_isOnline);

        if (_isOnline && _needsSync) {
          _syncPendingData();
        }
      }
    });
  }

  void _calculateStorageUsage() {
    // Calculate used storage (demo implementation)
    Timer.periodic(Duration(seconds: 5), (timer) {
      if (mounted) {
        _usedStorage = 15.0 + (DateTime.now().millisecondsSinceEpoch % 50) / 10.0; // 15-20MB demo
      }
    });
  }

  Future<void> _syncPendingData() async {
    if (!_isOnline) return;

    try {
      // Sync pending uploads
      for (final upload in _pendingUploads) {
        // In real implementation: upload to server
        print('Syncing: ${upload['type']} - ${upload['data']}');
      }

      _pendingUploads.clear();
      _needsSync = false;

      print('Sync completed successfully');
    } catch (e) {
      print('Sync failed: $e');
      _needsSync = true;
    }
  }

  // Public API methods

  // Download subject content
  Future<bool> downloadSubject(String subject) async {
    if (_usedStorage >= _maxStorage) {
      throw Exception('Storage limit reached');
    }

    try {
      // Simulate download progress
      await Future.delayed(Duration(seconds: 2));

      // In real implementation:
      // 1. Download questions from API
      // 2. Download flashcards from API
      // 3. Cache images and media
      // 4. Store in local database

      setState(() {
        _downloadedSubjects[subject] = true;

        // Add demo content
        if (!_downloadedQuestions.containsKey(subject)) {
          _downloadedQuestions[subject] = _generateDemoQuestions(subject);
        }

        if (!_downloadedFlashcards.containsKey(subject)) {
          _downloadedFlashcards[subject] = _generateDemoFlashcards(subject);
        }

        _calculateStorageUsage();
      });

      return true;
    } catch (e) {
      print('Download failed: $e');
      return false;
    }
  }

  // Remove downloaded content
  Future<bool> removeSubject(String subject) async {
    try {
      setState(() {
        _downloadedSubjects.remove(subject);
        _downloadedQuestions.remove(subject);
        _downloadedFlashcards.remove(subject);
        _calculateStorageUsage();
      });

      return true;
    } catch (e) {
      print('Remove failed: $e');
      return false;
    }
  }

  // Check if subject is available offline
  bool isSubjectOffline(String subject) {
    return _downloadedSubjects[subject] == true;
  }

  // Get offline questions for subject
  List<Map<String, dynamic>> getOfflineQuestions(String subject) {
    return _downloadedQuestions[subject] ?? [];
  }

  // Get offline flashcards for subject
  List<Map<String, dynamic>> getOfflineFlashcards(String subject) {
    return _downloadedFlashcards[subject] ?? [];
  }

  // Get available subjects for offline
  List<String> getAvailableOfflineSubjects() {
    return _downloadedSubjects.entries.where((e) => e.value).map((e) => e.key).toList();
  }

  // Get subjects available for download
  List<String> getDownloadableSubjects() {
    return _downloadedSubjects.entries.where((e) => !e.value).map((e) => e.key).toList();
  }

  // Storage management
  double get usedStorage => _usedStorage;
  double get availableStorage => _availableStorage - _usedStorage;
  double get maxStorage => _maxStorage;

  bool get canDownloadMore => _usedStorage < _maxStorage;

  // Connectivity methods
  bool get isOnline => _isOnline;
  bool get isOfflineMode => _isOfflineMode;

  void setOfflineMode(bool enabled) {
    _isOfflineMode = enabled;
  }

  Stream<bool> get connectivityStream => _connectivityController.stream;

  // Queue data for sync when online
  void queueForSync(String type, Map<String, dynamic> data) {
    _pendingUploads.add({
      'type': type,
      'data': data,
      'timestamp': DateTime.now(),
    });
    _needsSync = true;
  }

  bool get needsSync => _needsSync;
  int get pendingUploadsCount => _pendingUploads.length;

  // Cache management
  Future<void> clearCache() async {
    try {
      // Clear downloaded content
      setState(() {
        _downloadedSubjects.clear();
        _downloadedQuestions.clear();
        _downloadedFlashcards.clear();
        _usedStorage = 0.0;
      });

      print('Cache cleared successfully');
    } catch (e) {
      print('Clear cache failed: $e');
    }
  }

  // Demo data generators
  List<Map<String, dynamic>> _generateDemoQuestions(String subject) {
    final questions = <Map<String, dynamic>>[];

    switch (subject) {
      case 'Computer Science':
        questions.addAll([
          {
            'id': 'cs_offline_1',
            'question': 'What is a variable?',
            'options': ['A storage location', 'A function', 'A class', 'A loop'],
            'correctAnswer': 0,
            'subject': 'Computer Science',
            'difficulty': 'Easy',
            'points': 5,
          },
          {
            'id': 'cs_offline_2',
            'question': 'What does CPU stand for?',
            'options': ['Central Processing Unit', 'Computer Power Unit', 'Control Processing Unit', 'Central Power Unit'],
            'correctAnswer': 0,
            'subject': 'Computer Science',
            'difficulty': 'Easy',
            'points': 5,
          },
        ]);
        break;

      case 'Biology':
        questions.addAll([
          {
            'id': 'bio_offline_1',
            'question': 'What is DNA?',
            'options': ['Deoxyribonucleic acid', 'Ribonucleic acid', 'Protein', 'Carbohydrate'],
            'correctAnswer': 0,
            'subject': 'Biology',
            'difficulty': 'Medium',
            'points': 10,
          },
        ]);
        break;

      default:
        questions.add({
          'id': '${subject.toLowerCase()}_offline_1',
          'question': 'Sample question for $subject',
          'options': ['Option A', 'Option B', 'Option C', 'Option D'],
          'correctAnswer': 0,
          'subject': subject,
          'difficulty': 'Easy',
          'points': 5,
        });
    }

    return questions;
  }

  List<Map<String, dynamic>> _generateDemoFlashcards(String subject) {
    final flashcards = <Map<String, dynamic>>[];

    switch (subject) {
      case 'Computer Science':
        flashcards.addAll([
          {
            'id': 'cs_card_1',
            'front': 'What is an algorithm?',
            'back': 'An algorithm is a step-by-step procedure for solving a problem or accomplishing a task. It\'s like a recipe in cooking.',
            'subject': 'Computer Science',
            'difficulty': 'Easy',
          },
          {
            'id': 'cs_card_2',
            'front': 'What is a loop?',
            'back': 'A loop is a programming construct that repeats a block of code multiple times until a condition is met.',
            'subject': 'Computer Science',
            'difficulty': 'Easy',
          },
        ]);
        break;

      case 'Biology':
        flashcards.addAll([
          {
            'id': 'bio_card_1',
            'front': 'What is a cell?',
            'back': 'A cell is the basic structural and functional unit of all living organisms. It\'s the smallest unit of life.',
            'subject': 'Biology',
            'difficulty': 'Easy',
          },
        ]);
        break;

      default:
        flashcards.add({
          'id': '${subject.toLowerCase()}_card_1',
          'front': 'Sample flashcard for $subject',
          'back': 'This is a sample answer for the $subject flashcard.',
          'subject': subject,
          'difficulty': 'Easy',
        });
    }

    return flashcards;
  }

  // Utility methods
  String formatStorage(double mb) {
    if (mb >= 1000) {
      return '${(mb / 1000).toStringAsFixed(1)} GB';
    }
    return '${mb.toStringAsFixed(1)} MB';
  }

  Map<String, dynamic> getStorageInfo() {
    return {
      'used': _usedStorage,
      'available': _availableStorage,
      'max': _maxStorage,
      'usedPercentage': (_usedStorage / _maxStorage) * 100,
    };
  }

  // Cleanup
  void dispose() {
    _connectivityController.close();
  }

  // State management helper
  void setState(VoidCallback callback) {
    // In real implementation, this would trigger UI updates
    callback();
  }
}
