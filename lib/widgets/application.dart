import 'package:flutter/material.dart';
import 'package:viral_trade_assignment/models/metadata.dart';
import 'package:viral_trade_assignment/models/sort_preference.dart';
import 'package:viral_trade_assignment/service/ranking_service.dart';

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  final RankingService _rankingService = RankingService();
  late final Future<List<Metadata>> _postsFuture;
  SortPreference _currentSortPreference =
      SortPreference.likes;

  @override
  void initState() {
    super.initState();
    _postsFuture = _rankingService.loadPostsFromJson();
  }

  void _toggleSortPreference() {
    // setState() tells Flutter to rebuild the widget with the new preference.
    setState(() {
      if (_currentSortPreference == SortPreference.likes) {
        _currentSortPreference = SortPreference.comments;
      } else {
        _currentSortPreference = SortPreference.likes;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          // Display the current sorting mode in the AppBar
          'Sorted by ${_currentSortPreference == SortPreference.likes ? "Likes" : "Comments"}',
          style: TextStyle(
            color: Theme.of(context).secondaryHeaderColor,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: FutureBuilder<List<Metadata>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error loading posts: ${snapshot.error}',
              ),
            );
          }

          if (snapshot.hasData &&
              snapshot.data!.isNotEmpty) {
            final metadataList = snapshot.data!;

            final rankedPostWidgets = _rankingService
                .getRankedPosts(
                  metadataList,
                  _currentSortPreference,
                );

            return ListView(children: rankedPostWidgets);
          }

          return const Center(
            child: Text('No posts found.'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleSortPreference,
        tooltip:
            _currentSortPreference == SortPreference.likes
                ? 'Sort by Comments'
                : 'Sort by Likes',
        child: Icon(
          _currentSortPreference == SortPreference.likes
              ? Icons.comment
              : Icons.favorite,
        ),
      ),
    );
  }
}
