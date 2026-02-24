import 'dart:async';
import 'package:flutter/material.dart';
import 'post_model.dart'; // Assumes Post and PostType are defined here.

/// A mock data service to simulate fetching posts from a remote API.
class MockPostService {
  // A static list of posts to act as our "database".
  static final List<Post> _mockPosts = [
    Post(
      id: '1',
      userName: 'CodeWizard',
      userAvatarUrl: 'https://i.pravatar.cc/150?img=12',
      postType: PostType.image,
      content:
      'Just finished building this awesome feed UI in Flutter. What do you guys think?',
      mediaUrl: 'https://images.unsplash.com/photo-1542393545-10f5cde2c810?w=800',
      likeCount: 102,
      commentCount: 15,
      timestamp: '5m ago',
    ),
    Post(
      id: '2',
      userName: 'JaneDoe',
      userAvatarUrl: 'https://i.pravatar.cc/150?img=5',
      postType: PostType.text,
      content:
      "Thinking about the future of social media. It feels like we're moving towards more authentic, community-driven conversations. Less polish, more reality. #SocialMedia #Future",
      likeCount: 54,
      commentCount: 23,
      timestamp: '2h ago',
    ),
    Post(
      id: '3',
      userName: 'TravelBug',
      userAvatarUrl: 'https://i.pravatar.cc/150?img=32',
      postType: PostType.video,
      content: 'Missing the waves! 🌊 Short clip from my last trip to Bali.',
      // --- FIX: Using the direct .mp4 URL now ---
      mediaUrl: 'https://media.istockphoto.com/id/1194337503/video/aerial-view-of-clear-turquoise-sea-and-waves.mp4?s=mp4-640x640-is&k=20&c=9bXAggRhoV_cO7uqdXF8cCUn-d1gTDg0hzjbG3Z8XoU=',
      likeCount: 1203,
      commentCount: 88,
      timestamp: '1d ago',
    ),
    Post(
      id: '4',
      userName: 'MemeLord',
      userAvatarUrl: 'https://i.pravatar.cc/150?img=15',
      postType: PostType.gif,
      content: 'My reaction when the code works on the first try.',
      mediaUrl:
      'https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExNTBmMzU5ZDU4N2E3Y2M2ZjZlYjgzZmM3ODU5ZWE0M2NiY2JmMWQwMyZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3oKHW5pQasTsoI6fdS/giphy.gif',
      likeCount: 2500,
      commentCount: 120,
      timestamp: '2d ago',
    ),
    Post(
      id: '5',
      userName: 'ProjectManager',
      userAvatarUrl: 'https://i.pravatar.cc/150?img=25',
      postType: PostType.document,
      content:
      "Here's the project brief for Q2. Please review and leave your feedback in the comments.",
      mediaUrl: 'Project_Brief_Q2.pdf',
      likeCount: 35,
      commentCount: 8,
      timestamp: '3d ago',
    ),
  ];

  /// Simulates an API call to fetch all posts.
  Future<List<Post>> fetchPosts() async {
    // Simulate network latency.
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockPosts;
  }
}

/// Manages the state for the social media feed.
class PostProvider with ChangeNotifier {
  final MockPostService _postService = MockPostService();

  // --- Private State ---
  List<Post> _allPosts = [];
  String _searchQuery = '';
  final List<String> _searchHistory = [];
  bool _isLoading = false;

  // --- Public Getters ---
  List<Post> get posts {
    if (_searchQuery.isEmpty) {
      return _allPosts;
    } else {
      return _allPosts
          .where((post) =>
          post.content.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
  }

  String get searchQuery => _searchQuery;
  List<String> get searchHistory => List.unmodifiable(_searchHistory);
  bool get isLoading => _isLoading;

  // --- Constructor ---
  PostProvider() {
    fetchInitialPosts();
  }

  // --- Public Methods ---
  Future<void> fetchInitialPosts() async {
    _setLoading(true);
    _allPosts = await _postService.fetchPosts();
    _setLoading(false);
  }

  void updateSearchQuery(String query) {
    if (_searchQuery != query) {
      _searchQuery = query;
      notifyListeners();
    }
  }

  void submitSearch(String query) {
    if (query.isNotEmpty && !_searchHistory.contains(query)) {
      _searchHistory.insert(0, query);
    }
    updateSearchQuery(query);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
