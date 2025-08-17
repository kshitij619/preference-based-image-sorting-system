class Metadata {
  Metadata({
    required this.filename,
    required this.likes,
    required this.comments,
  });

  factory Metadata.fromJson(Map<String, dynamic> map) {
    return Metadata(
      filename: map['filename'] as String,
      likes: map['likes'] as int,
      comments: map['comments'] as int,
    );
  }

  final String filename;
  final int likes;
  final int comments;

  Map<String, dynamic> toMap() {
    return {
      'filename': filename,
      'likes': likes,
      'comments': comments,
    };
  }
}
