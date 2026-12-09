import 'dart:collection';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_in_app_pip/picture_in_picture.dart';
import 'package:tunify_app/constants.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/favorites/view/components/add_to_favorite.dart';
import 'package:tunify_app/features/favorites/viewmodels/add_to_favorite_view_model.dart';
import 'package:tunify_app/features/player/services/pip_service.dart';
import 'package:tunify_app/features/player/services/player_service.dart';
import 'package:tunify_app/features/player/views/components/controls_bar_widget.dart';
import 'package:tunify_app/features/player/views/player_view.dart';
import 'package:tunify_app/features/queue/services/queue_service.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:youtube_headless_player/youtube_headless_player.dart';

class TrackCardWidget extends StatefulWidget {
  final TrackModel track;
  const TrackCardWidget({required this.track});

  @override
  State<TrackCardWidget> createState() => _TrackStateCardWidget();
}

class _TrackStateCardWidget extends State<TrackCardWidget> {
  final Helper helper = Helper();

  _filterArtistName(List<ArtistModel>? artists) {
    List data = [];
    for (int i = 0; i < artists!.length; i++) {
      var artistName = artists[i].name;
      data.add(artistName);
    }
    return data.join(", ");
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<AddToFavoriteViewModel>();
    final trackId = widget.track.trackId;

    return Container(
      // height: 250,
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.only(right: 10, left: 7, top: 2, bottom: 2),
      padding: EdgeInsets.all(10),
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(10),
      //   color: secondaryBackColor,
      // ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              SizedBox(
                width: 50,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: helper.loadImage(50, widget.track.album!.coverImage),
                ),
              ),

              SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  if (PlayerService.instance.controller != null) {
                    PipService.instance.stop();
                  }
                  PipPlayer(trackId: trackId).startPip();
                },

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListenableBuilder(
                      listenable: PlayerService.instance,
                      builder: (context, child) {
                        final indexQueue = QueueService.instance.currentIndex;
                        final indexTrackId = QueueService.instance.videosId.indexOf(widget.track.trackId);

                        return SizedBox(
                          width: MediaQuery.of(context).size.width * 0.70,
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            widget.track.name,
                            style: TextStyle(
                              color: (indexQueue == indexTrackId) ? Colors.green : Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(
                      width: MediaQuery.of(context).size.width / 2,

                      child: Text(
                        "Brano \u2022 ${_filterArtistName(widget.track.artists)}",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: vm.loadingFor(trackId),
                    builder: (context, isLoading, child) {
                      return GestureDetector(
                        onTap: isLoading
                            ? null
                            : () async {
                                if (widget.track.isFavorite) {
                                  debugPrint("tapped remove");
                                  await vm.favoriteRemove(trackId, 'track');
                                  widget.track.isFavorite = false;
                                } else {
                                  debugPrint("tapped add");
                                  await vm.favoriteAdd(trackId, 'track');
                                  widget.track.isFavorite = true;
                                }

                                if (!context.mounted) return;

                                if (vm.error != null) {
                                  ToastBarHelper().error(
                                    message: vm.error!.message,
                                  );
                                }

                                if (vm.result != null) {
                                  ToastBarHelper().success(
                                    message: widget.track.isFavorite
                                        ? 'Elemento aggiunto con successo!'
                                        : 'Elemento rimosso con successo',
                                  );
                                }
                              },
                        child: widget.track.isFavorite
                            ? Icon(Icons.favorite, color: Colors.green)
                            : AddToFavorite(isLoading: isLoading),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
