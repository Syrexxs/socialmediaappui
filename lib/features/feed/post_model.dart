// lib/features/feed/post_model.dart

enum PostType { text, image, video, gif, document }

class Post {
  final String id;
  final String userName;
  final String userAvatarUrl;
  final String content;
  final PostType postType;
  final String? mediaUrl; // For images or videos
  final int likeCount;
  final int commentCount;
  final String timestamp;

  Post({
    required this.id,
    required this.userName,
    required this.userAvatarUrl,
    required this.content,
    required this.postType,
    this.mediaUrl,
    required this.likeCount,
    required this.commentCount,
    required this.timestamp,
  });
}
