import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tunify_app/constants.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/favorites/view/components/add_to_favorite.dart';
import 'package:tunify_app/features/favorites/viewmodels/add_to_favorite_view_model.dart';
import 'package:tunify_app/features/player/views/player_view.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/view/components/track_card_widget.dart';

class TrackListWidget extends StatefulWidget {
  final List<TrackModel> tracks;
  const TrackListWidget({required this.tracks});

  @override
  State<TrackListWidget> createState() => _TrackStateListWidget();
}

class _TrackStateListWidget extends State<TrackListWidget> {
  final Helper helper = Helper();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ListView.builder(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 0, vertical: 5),
      shrinkWrap: true,
      physics: ClampingScrollPhysics(),
      itemCount: widget.tracks.length,
      itemBuilder: (context, index) {
        final vm = context.read<AddToFavoriteViewModel>();
        final trackId = widget.tracks[index].trackId;
        return TrackCardWidget(track: widget.tracks[index]);
      },
    );
  }
}
