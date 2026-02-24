import 'package:flutter/material.dart';
import 'package:socmed_app/core/theme/app_colors.dart'; // Adjust import if needed

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // When this screen is shown in a modal, it's better to return the content
    // directly rather than wrapping it in another Scaffold.
    // The MainScreen's Scaffold is already handling the base layout.
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. A custom 'AppBar' for the modal sheet
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Create Post',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  // This allows the user to close the modal sheet
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 2. Text input field for the post
          const TextField(
            autofocus: true, // Automatically focus the text field
            maxLines: 8, // Allow multiple lines for longer posts
            decoration: InputDecoration(
              hintText: "What's on your mind?",
              border: InputBorder.none, // Clean, minimalist look
            ),
          ),
          const Spacer(), // Pushes the following content to the bottom

          // 3. Action buttons for attaching media, etc.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.photo_camera_outlined),
                    onPressed: () {
                      // TODO: Implement image picker logic
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.videocam_outlined),
                    onPressed: () {
                      // TODO: Implement video picker logic
                    },
                  ),
                ],
              ),
              // 4. 'Post' button
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement post submission logic
                  Navigator.of(context).pop(); // Close sheet after posting
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text('Post'),
              ),
            ],
          ),
          // Add padding for the keyboard
          SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
        ],
      ),
    );
  }
}
