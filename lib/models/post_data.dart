import 'package:viral_trade_assignment/models/metadata.dart';

class PostData {
  final List<Metadata> metadataList;
  final Map<String, double> likeScoreMap;

  PostData({
    required this.metadataList,
    required this.likeScoreMap,
  });
}
