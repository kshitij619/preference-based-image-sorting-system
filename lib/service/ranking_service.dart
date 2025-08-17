import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:viral_trade_assignment/models/metadata.dart';
import 'package:viral_trade_assignment/models/sort_preference.dart';

class RankingService {
  Future<List<Metadata>> loadPostsFromJson() async {
    final String jsonString = await rootBundle.loadString(
      'assets/metadata.json',
    );
    final List<dynamic> jsonList = json.decode(jsonString);

    return jsonList
        .map(
          (jsonItem) => Metadata.fromJson(
            jsonItem as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  List<Widget> getRankedPosts(
    List<Metadata> metadataList,
    SortPreference preference,
  ) {
    final sortedMetadata = List<Metadata>.from(
      metadataList,
    );

    sortedMetadata.sort((a, b) {
      double scoreA, scoreB;

      switch (preference) {
        case SortPreference.likes:
          scoreA = (a.likes) + (a.comments * 2);
          scoreB = (b.likes) + (b.comments * 2);
          break;
        case SortPreference.comments:
          scoreA = (a.likes / 2) + (a.comments * 3);
          scoreB = (b.likes / 2) + (b.comments * 3);
          break;
      }

      return scoreB.compareTo(scoreA);
    });

    final top30Metadata = sortedMetadata.take(30);

    return top30Metadata.map((metadata) {
      return buildSinglePost(metadata);
    }).toList();
  }

  Widget buildSinglePost(Metadata photo) {
    return Column(
      children: [
        Text(photo.filename),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.asset(
              "assets/images/${photo.filename}",
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 4,
            horizontal: 16,
          ),
          child: Row(
            children: [
              const Icon(Icons.favorite, color: Colors.red),
              const SizedBox(width: 4),
              Text(photo.likes.toString()),
              const Spacer(),
              const Icon(Icons.comment, color: Colors.grey),
              const SizedBox(width: 4),
              Text(photo.comments.toString()),
            ],
          ),
        ),
        const Divider(indent: 16, endIndent: 16),
      ],
    );
  }
}
