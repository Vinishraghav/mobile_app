import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/group_model.dart';
import '../../data/models/chat_message_model.dart';

/// SampleData - Helper class to populate initial data
/// 
/// Creates sample groups on first app launch for better UX
class SampleData {
  /// Creates sample study groups if the box is empty
  static Future<void> createSampleGroups() async {
    final box = await Hive.openBox<GroupModel>('groups');
    
    if (box.isEmpty) {
      final sampleGroups = [
        GroupModel(
          id: 'group_1',
          name: 'Full Stack Development',
          icon: '💻',
          category: 'Web Development',
          description:
              'Learn full stack web development with MERN stack, best practices, and real-world projects. Weekly coding sessions and project reviews.',
          isPrivate: false,
          memberIds: List.generate(234, (i) => 'user_$i'),
          creatorId: 'user_0',
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          lastActivity: DateTime.now().subtract(const Duration(hours: 2)),
          isJoined: false,
        ),
        GroupModel(
          id: 'group_2',
          name: 'AI & Machine Learning',
          icon: '🤖',
          category: 'AI & Machine Learning',
          description:
              'Dive deep into AI, ML algorithms, neural networks, and practical applications. Explore TensorFlow, PyTorch, and cutting-edge research.',
          isPrivate: false,
          memberIds: List.generate(189, (i) => 'user_$i'),
          creatorId: 'user_1',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          lastActivity: DateTime.now().subtract(const Duration(minutes: 30)),
          isJoined: true,
        ),
        GroupModel(
          id: 'group_3',
          name: 'Medical Students Hub',
          icon: '⚕️',
          category: 'Medicine & Healthcare',
          description:
              'Connect with fellow medical students, share resources, and prepare for exams together. NEET, USMLE, and medical licensing discussions.',
          isPrivate: true,
          memberIds: List.generate(156, (i) => 'user_$i'),
          creatorId: 'user_2',
          createdAt: DateTime.now().subtract(const Duration(days: 60)),
          lastActivity: DateTime.now().subtract(const Duration(hours: 4)),
          privacyNote: 'Only for verified medical students',
          isJoined: false,
        ),
        GroupModel(
          id: 'group_4',
          name: 'GATE Preparation 2025',
          icon: '📚',
          category: 'Test Preparation',
          description:
              'Engineering entrance exam prep with previous year papers, mock tests, and expert guidance. Focus on Computer Science and Electronics.',
          isPrivate: false,
          memberIds: List.generate(412, (i) => 'user_$i'),
          creatorId: 'user_3',
          createdAt: DateTime.now().subtract(const Duration(days: 45)),
          lastActivity: DateTime.now().subtract(const Duration(hours: 1)),
          isJoined: false,
        ),
        GroupModel(
          id: 'group_5',
          name: 'Web3 Developers',
          icon: '⚡',
          category: 'Web Development',
          description:
              'Blockchain, Smart Contracts, and decentralized app development. Learn Solidity, Ethereum, and build the future of the web.',
          isPrivate: false,
          memberIds: List.generate(98, (i) => 'user_$i'),
          creatorId: 'user_4',
          createdAt: DateTime.now().subtract(const Duration(days: 15)),
          lastActivity: DateTime.now().subtract(const Duration(hours: 6)),
          isJoined: false,
        ),
        GroupModel(
          id: 'group_6',
          name: 'Data Science Cohort',
          icon: '📊',
          category: 'Data Science',
          description:
              'Statistics, ML algorithms, and data visualization projects. Work on real datasets and build your portfolio with Kaggle competitions.',
          isPrivate: true,
          memberIds: List.generate(267, (i) => 'user_$i'),
          creatorId: 'user_5',
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          lastActivity: DateTime.now().subtract(const Duration(minutes: 45)),
          privacyNote: 'Interview with cohort leader required',
          isJoined: false,
        ),
        GroupModel(
          id: 'group_7',
          name: 'Flutter Developers',
          icon: '📱',
          category: 'Mobile Development',
          description:
              'Build beautiful native apps with Flutter. Learn Dart, state management, animations, and deploy to App Store and Play Store.',
          isPrivate: false,
          memberIds: List.generate(178, (i) => 'user_$i'),
          creatorId: 'user_6',
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
          lastActivity: DateTime.now().subtract(const Duration(hours: 3)),
          isJoined: true,
        ),
        GroupModel(
          id: 'group_8',
          name: 'UI/UX Design Masters',
          icon: '🎨',
          category: 'Design & Creative',
          description:
              'Master Figma, Adobe XD, and design principles. Portfolio reviews, design challenges, and industry best practices.',
          isPrivate: false,
          memberIds: List.generate(145, (i) => 'user_$i'),
          creatorId: 'user_7',
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          lastActivity: DateTime.now().subtract(const Duration(hours: 8)),
          isJoined: false,
        ),
      ];

      for (var group in sampleGroups) {
        await box.put(group.id, group);
      }
    }
  }

  /// Clears all sample data (for testing purposes)
  static Future<void> clearAllData() async {
    final box = await Hive.openBox<GroupModel>('groups');
    await box.clear();
  }

  /// Resets sample data (clears and recreates)
  static Future<void> resetSampleData() async {
    await clearAllData();
    await createSampleGroups();
  }

  /// Creates sample chat messages for AI assistants
  static Future<void> createSampleChatMessages() async {
    final box = await Hive.openBox<ChatMessage>('chats');
    
    if (box.isEmpty) {
      // ChatGPT conversation
      await box.put('chatgpt_1', ChatMessage(
        id: 'chatgpt_1',
        chatId: 'chatgpt',
        message: 'What are React hooks?',
        isUser: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      ));

      await box.put('chatgpt_2', ChatMessage(
        id: 'chatgpt_2',
        chatId: 'chatgpt',
        message: 'React Hooks are functions that let you use state and other React features without writing a class. The most common hooks are:\n\n• useState - for state management\n• useEffect - for side effects\n• useContext - for context API\n• useRef - for DOM references\n\nWould you like me to explain any specific hook in detail?',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 3, minutes: -1)),
      ));

      // Perplexity conversation
      await box.put('perplexity_1', ChatMessage(
        id: 'perplexity_1',
        chatId: 'perplexity',
        message: 'What\'s the latest on quantum computing?',
        isUser: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      ));

      await box.put('perplexity_2', ChatMessage(
        id: 'perplexity_2',
        chatId: 'perplexity',
        message: 'Based on recent research papers and publications:\n\n📊 IBM announced a 1,121-qubit processor called Condor in 2024\n🔬 Google achieved quantum error correction milestones\n💡 Microsoft is advancing topological qubits\n⚡ Quantum supremacy demonstrations continue to evolve\n\nThe field is rapidly progressing towards practical quantum advantage. Would you like more details on any specific development?',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 5, minutes: -2)),
      ));

      // Grok conversation
      await box.put('grok_1', ChatMessage(
        id: 'grok_1',
        chatId: 'grok',
        message: 'Explain recursion in a fun way',
        isUser: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ));

      await box.put('grok_2', ChatMessage(
        id: 'grok_2',
        chatId: 'grok',
        message: 'Recursion is like standing between two mirrors - you see infinite reflections! 🪞\n\nIn programming, it\'s when a function calls itself. Just make sure you have a base case, or you\'ll be stuck in an infinite loop like in those mirrors! 😄\n\nExample:\n```dart\nint factorial(int n) {\n  if (n <= 1) return 1; // Base case!\n  return n * factorial(n - 1); // Recursive call\n}\n```\n\nSee? The function calls itself but gets smaller each time. Pretty neat, right? 🚀',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: -1)),
        hasCodeBlock: true,
        codeLanguage: 'dart',
      ));

      // Gemini conversation
      await box.put('gemini_1', ChatMessage(
        id: 'gemini_1',
        chatId: 'gemini',
        message: 'Best practices for Flutter state management?',
        isUser: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ));

      await box.put('gemini_2', ChatMessage(
        id: 'gemini_2',
        chatId: 'gemini',
        message: 'Here are the recommended state management approaches for Flutter:\n\n✨ **Provider** - Simple and official\n🔷 **Riverpod** - Enhanced Provider with safety\n🎯 **Bloc** - Event-driven architecture\n⚡ **GetX** - Lightweight and fast\n\nFor beginners: Start with Provider\nFor scaling: Consider Riverpod or Bloc\n\nChoose based on:\n• App complexity\n• Team experience\n• Performance needs\n• Testing requirements',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: -1)),
      ));

      // Claude conversation
      await box.put('claude_1', ChatMessage(
        id: 'claude_1',
        chatId: 'claude',
        message: 'How do binary search trees work?',
        isUser: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      ));

      await box.put('claude_2', ChatMessage(
        id: 'claude_2',
        chatId: 'claude',
        message: 'I\'d be happy to provide a detailed explanation of Binary Search Trees (BSTs).\n\n**Core Concept:**\nA BST is a hierarchical data structure where each node has at most two children, with a specific ordering property:\n\n• Left subtree: All values < parent node\n• Right subtree: All values > parent node\n\n**Key Operations:**\n\n1. **Search** - O(log n) average case\n   - Compare target with current node\n   - Traverse left if smaller, right if larger\n\n2. **Insertion** - O(log n) average case\n   - Find correct position while maintaining BST property\n\n3. **Deletion** - O(log n) average case\n   - Three cases: leaf, one child, two children\n\n**Advantages:**\n• Fast search, insert, delete operations\n• Maintains sorted order\n• Dynamic size\n\nWould you like me to elaborate on any specific operation?',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 4, minutes: -2)),
      ));
    }
  }
}
