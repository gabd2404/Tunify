import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/features/queue/services/queue_service.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/services/track_service.dart';
import 'package:youtube_headless_player/youtube_headless_player.dart';

class PlayerService extends ChangeNotifier {
  static final PlayerService instance = PlayerService._();
  final TrackService _trackService = TrackService();

  PlayerService._();

  YoutubePlayerController? controller;

  Future<void> initialize(String videoId) async {
    controller = YoutubePlayerController.fromUrl(
      'www.youtube.com/watch?v=$videoId',
    );

    notifyListeners();
  }

  void stop() {
    controller!.pause();
    notifyListeners();
  }

  void prev() async {
    final index = QueueService.instance.currentIndex - 1;
    final videosId = QueueService.instance.videosId;
    final videosNum = (videosId.length - 1).toInt();

    TrackModel track;

    if(index < 0 || index >= videosNum){
      debugPrint("Queue limit reached not equal to -1!");
      return;
    }

    try {
      track = await _trackService.findTrackById(videosId[index]);
    } catch (e) {
      return;
    }


    if(track.youtubeId == 'todo' || track.youtubeId == 'not_found') return;

    debugPrint("current videoId: ${videosId[index]}");

    QueueService.instance.currentIndex = index;
    controller?.loadVideo(track.youtubeId);

    notifyListeners();
  }


  void next() async {
    final index = QueueService.instance.currentIndex + 1;
    final videosId = QueueService.instance.videosId;
    final videosNum = (videosId.length - 1).toInt();
    TrackModel track;

    if(index >= videosNum){
      debugPrint("new index $index is > videoId last index!");
      return;
    }

    try {
      track = await _trackService.findTrackById(videosId[index]);
    } catch (e) {
      return;
    }

    //If video on youtube not found they go to next song call again next 
    if(track.youtubeId == 'todo' || track.youtubeId == 'not_found') {
      QueueService.instance.remove(videosId[index]);

      if(index >= videosNum) {
        QueueService.instance.currentIndex = -1;
      }

      next();
      return;
    }

    debugPrint("current videoId: ${videosId[index]}");

    QueueService.instance.currentIndex = index;
    controller?.loadVideo(track.youtubeId);

    notifyListeners();
  }

  void play() {
    controller!.play();
    notifyListeners();
  }

  void flush() {
    controller?.dispose();
    controller = null;
    notifyListeners();
  }
}
