import 'package:flutter/foundation.dart';

class QueueService extends ChangeNotifier{

  static final QueueService instance = QueueService._();

  QueueService._();

  List<int> videosId = [];
  int currentIndex = 0;


  void add(int trackId) {
    videosId.add(trackId);

    debugPrint("$trackId add to queue!");
  }

  void remove(int trackId) {
    videosId.remove(trackId);
  }

  void flush() {
    currentIndex = 0;
    videosId.clear();
  }
  
}