import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../feed/post_provider.dart';

/// A screen that allows users to search for posts and view their search history.
/// It interacts with the PostProvider to update the search query and display results.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _searchController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    // Initialize the controller and sync it with the provider's state.
    final initialQuery = context.read<PostProvider>().searchQuery;
    _searchController = TextEditingController(text: initialQuery);

    _searchController.addListener(_onSearchChanged);
  }

  /// Debounces the search input to avoid excessive updates while typing.
  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      // Check if the widget is still in the tree and text has actually changed.
      if (mounted &&
          _searchController.text != context.read<PostProvider>().searchQuery) {
        context.read<PostProvider>().updateSearchQuery(_searchController.text);
      }
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The Consumer widget ensures that the UI rebuilds whenever the search query
    // or history changes in the provider.
    return Consumer<PostProvider>(
      builder: (context, postProvider, child) {
        // This ensures that if the search is cleared from another part of the app,
        // or initiated from history, the text field reflects that change.
        if (_searchController.text != postProvider.searchQuery) {
          // Post-frame callback to safely update the controller after the build phase.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _searchController.text = postProvider.searchQuery;
            _searchController.selection = TextSelection.fromPosition(
                TextPosition(offset: _searchController.text.length));
          });
        }

        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  title: _buildSearchBar(context, postProvider),
                  floating: true,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  elevation: 0,
                ),
                // Conditionally display either the search history or the results hint.
                postProvider.searchQuery.isEmpty
                    ? _buildSearchHistory(context, postProvider)
                    : _buildSearchResultsHint(),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Builds the search input field.
  Widget _buildSearchBar(BuildContext context, PostProvider postProvider) {
    return SizedBox(
      height: 40,
      child: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'Search posts...',
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear, size: 20),
            onPressed: () => postProvider.updateSearchQuery(''),
          )
              : null,
          filled: true,
          fillColor: Theme.of(context).hoverColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
        onSubmitted: (value) => postProvider.submitSearch(value),
      ),
    );
  }

  /// Builds the list of past search terms.
  Widget _buildSearchHistory(BuildContext context, PostProvider postProvider) {
    final history = postProvider.searchHistory;

    if (history.isEmpty) {
      return const SliverFillRemaining(
        child: Center(
          child: Text(
            "No recent searches",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          final item = history[index];
          return ListTile(
            leading: const Icon(Icons.history),
            title: Text(item),
            onTap: () => postProvider.submitSearch(item),
          );
        },
        childCount: history.length,
      ),
    );
  }

  /// A simple hint to the user that results are visible on the feed screen.
  Widget _buildSearchResultsHint() {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.article_outlined, size: 50, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              "Results are live!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "Navigate to the 'Home' tab to see the posts matching your search.",
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
