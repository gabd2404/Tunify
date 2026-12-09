import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_in_app_pip/flutter_in_app_pip.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/ui/components/custom_alert_dialog.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/player/services/pip_service.dart';
import 'package:tunify_app/features/player/services/player_service.dart';
import 'package:tunify_app/features/player/views/components/controls_bar_widget.dart';
import 'package:tunify_app/features/queue/services/queue_service.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/viewmodels/track_view_model.dart';
import 'package:youtube_headless_player/youtube_headless_player.dart';

class PipPlayer {
  final int trackId;

  const PipPlayer({required this.trackId});

  void startPip() {
    final controller = PlayerService.instance.controller;
    PipService.instance.start(
      child: Center(
        child: PiPWidget(
          onPiPClose: () {
            debugPrint('PiP closed');
          },
          child: Navigator(
            onGenerateRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) {
                  return Material(
                    color: Colors.black,
                    child: SafeArea(
                      child: Column(
                        children: [
                          Expanded(
                            child: PlayerView(
                              trackName: 'test',
                              trackId: trackId,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class PlayerView extends StatefulWidget {
  final String? trackName;
  final int trackId;

  const PlayerView({required this.trackName, required this.trackId});

  @override
  State<PlayerView> createState() => _PlayerViewState();
}

class _PlayerViewState extends State<PlayerView> {
  late TextEditingController _idController;
  late TextEditingController _seekToController;
  late final StreamSubscription<YoutubePlayerValue> _subscription;

  double _volume = 100;
  bool _muted = false;
  bool _isPlayerReady = false;

  void isPlayingEnd() {
    if(PlayerService.instance.controller == null) return;
    
    final playerStatus = PlayerService.instance.controller!.value;
    if (playerStatus.hasEnded) {
      final lastVideoId = QueueService.instance.videosId.last;

      if (QueueService.instance.videosId.indexOf(lastVideoId) ==
          QueueService.instance.currentIndex) {
        QueueService.instance.currentIndex = -1;
        debugPrint('Queue index reseted!');
      }
      PlayerService.instance.next();
    }
  }

  @override
  void initState() {
    super.initState();

    Timer.periodic(Duration(seconds: 2), (_) {
      isPlayingEnd();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final vm = context.read<TrackViewModel>();

      await vm.fetchTrackById(widget.trackId);

      if (!mounted || vm.result == null) return;

      if (vm.result!.youtubeId == 'not_found' ||
          vm.result!.youtubeId == 'todo') {
        return;
      }

      vm.result!.relatedTracks.forEach(
        (element) => QueueService.instance.add(element.trackId),
      );

      final indexSel = QueueService.instance.videosId.indexOf(
        vm.result!.trackId,
      );
      QueueService.instance.currentIndex = indexSel;

      await PlayerService.instance.initialize(vm.result!.youtubeId);
    });
  }

  Widget buildPipPlayer() {
    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          YoutubePlayer(
            controller: (PlayerService.instance.controller != null)
                ? PlayerService.instance.controller!
                : YoutubePlayerController(),
            showControls: false,
            aspectRatio: 1 / 2,
            fit: BoxFit.cover,
          ),

          ValueListenableBuilder(
            valueListenable: (PlayerService.instance.controller != null)
                ? PlayerService.instance.controller!
                : YoutubePlayerController(),
            builder: (context, value, child) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: () {
                        PlayerService.instance.flush();
                        QueueService.instance.flush();
                        PipService.instance.stop();
                      },
                      icon: Icon(Icons.close),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackViewModel>(
      builder: (context, vm, _) {
        if (vm.loading) {
          return CircularProgressIndicator(color: secondaryBackColor);
        }

        if (vm.error != null) {
          ToastBarHelper().error(message: vm.error!.message);
          vm.error = null;
          if (PictureInPicture.isActive) {
            PictureInPicture.stopPiP();
          }
          return SizedBox.shrink();
        }

        if (vm.result == null) {
          return CircularProgressIndicator(color: secondaryBackColor);
        }

        if (vm.result!.youtubeId == 'not_found' ||
            vm.result!.youtubeId == 'todo') {
          ToastBarHelper().error(message: 'Song not found');
          if (PictureInPicture.isActive) {
            PictureInPicture.stopPiP();
          }
          return SizedBox.shrink();
        }

        return buildPipPlayer();
      },
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
}
