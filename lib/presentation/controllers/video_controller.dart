import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

class VideoController extends ChangeNotifier {
  List<String> videos = [];
  List<String> shorts = [];

  void bootstrap() {
    videos = AppConstants.youtubeVideoIds;
    shorts = AppConstants.youtubeVideoIds.reversed.toList();
    notifyListeners();
  }
}
