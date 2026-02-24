import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'video_post_widget.dart'; // Import the new video widget

import 'post_model.dart';
import 'post_provider.dart';

// --- Main Screen Widget ---
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch for changes in the provider, including the loading state.
    final postProvider = context.watch<PostProvider>();
    final posts = postProvider.posts;

    return Scaffold(
      appBar: AppBar(
        title: Text('Z I B A I', style: GoogleFonts.figtree()),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      // Show a loading indicator while fetching initial posts.
      body: postProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : posts.isEmpty
          ? _buildEmptyFeedView()
          : _buildPostListView(posts),
    );
  }

  /// A private builder method for the list view, promoting code clarity.
  Widget _buildPostListView(List<Post> posts) {
    return ListView.builder(
      // Add a bit of padding to the top and bottom of the scrollable area.
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        // Each post is encapsulated in its own PostCard widget.
        return PostCard(key: ValueKey(post.id), post: post);
      },
    );
  }

  /// A view to display when the feed is empty or search results are nil.
  Widget _buildEmptyFeedView() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.feed_outlined, size: 60, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No posts found",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          Text(
            "Try adjusting your search or check back later.",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// --- Post Card Component ---
// This can now be a stateless widget as the video player state is handled
// within the self-contained VideoPostWidget.
class PostCard extends StatelessWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Using margin for spacing between cards in the list.
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12.0),
          // Subtle border to distinguish cards, especially in dark mode.
          border: Border.all(color: Colors.grey.shade800, width: 0.5)),
      // Clip the contents to the rounded border.
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PostHeader(post: post),
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Text(post.content),
            ),
            if (post.mediaUrl != null) _buildMedia(post),
            PostActions(post: post),
          ],
        ),
      ),
    );
  }

  /// Builds the appropriate media widget based on the post type.
  Widget _buildMedia(Post post) {
    switch (post.postType) {
      case PostType.image:
      case PostType.gif:
        return Image.network(post.mediaUrl!);
      case PostType.video:
      // Use the new VideoPostWidget for any video type.
        return VideoPostWidget(videoUrl: post.mediaUrl!);
      case PostType.document:
        return _buildDocumentView(post.mediaUrl!);
      default:
        return const SizedBox.shrink();
    }
  }

  /// A dedicated widget for displaying document attachments.
  Widget _buildDocumentView(String documentName) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF2E2E2E), // A dark grey for the container
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Row(
          children: [
            const Icon(Icons.description_outlined,
                size: 40, color: Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                documentName,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 12),
            // A clear call-to-action icon.
            const Icon(Icons.download_for_offline_outlined,
                color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

// --- Post Header Widget ---
class PostHeader extends StatelessWidget {
  final Post post;
  const PostHeader({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(post.userAvatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(post.userName,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  post.timestamp,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () {
              // TODO: Implement post options (e.g., report, block)
            },
          ),
        ],
      ),
    );
  }
}

// --- Post Actions Widget ---
class PostActions extends StatelessWidget {
  final Post post;
  const PostActions({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              _buildActionButton(
                  context, Icons.favorite_border, '${post.likeCount}', () {}),
              _buildActionButton(context, Icons.chat_bubble_outline,
                  '${post.commentCount}', () {}),
              _buildActionButton(context, Icons.repeat, null, () {}),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {
              // TODO: Implement bookmark functionality
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, IconData icon, String? text,
      VoidCallback onPressed) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 22),
      label: text != null ? Text(text) : const SizedBox.shrink(),
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).textTheme.bodyMedium?.color,
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      ),
    );
  }
}
