import 'package:flutter/material.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/features/player/services/player_service.dart';
import 'package:tunify_app/features/player/views/player_view.dart';
import 'package:tunify_app/features/queue/services/queue_service.dart';
import 'package:youtube_headless_player/youtube_headless_player.dart';

class ControlsBarWidget extends StatelessWidget {
  final YoutubePlayerController controller;
  const ControlsBarWidget({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroudColor,
        borderRadius: BorderRadius.circular(10),
        border: BoxBorder.all(color: borderColor, width: 0.9),
      ),
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(bottom: 1, left: 5, right: 5),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final parentWidth = constraints.maxWidth;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              YoutubePlayPauseButton(controller: controller),

              ListenableBuilder(
                listenable: QueueService.instance,
                builder: (context, child) {
                  final currIndex = QueueService.instance.currentIndex;

                  if (currIndex == 0) {
                    return SizedBox.shrink();
                  }

                  return GestureDetector(
                    onTap: () => PlayerService.instance.prev(),
                    child: Icon(Icons.arrow_back),
                  );
                },
              ),

              SizedBox(width: 10),

              ListenableBuilder(
                listenable: QueueService.instance,
                builder: (context, child) {
                  final lastVideoId = QueueService.instance.videosId.last;
                  final lastIndex = QueueService.instance.videosId.indexOf(lastVideoId);
                  final currIndex = QueueService.instance.currentIndex;

                  if (currIndex >= lastIndex) {
                    return SizedBox.shrink();
                  }

                  return GestureDetector(
                    onTap: () => PlayerService.instance.next(),
                    child: Icon(Icons.arrow_forward),
                  );
                },
              ),

              SizedBox(width: 10),

              SizedBox(
                width: parentWidth * 0.65,
                child: YoutubeProgressBar(controller: controller),
              ),
            ],
          );
        },
      ),
    );
  }
}
