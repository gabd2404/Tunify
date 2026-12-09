import 'package:flutter/material.dart';
import 'package:flutter_in_app_pip/flutter_in_app_pip.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/player/views/player_view.dart';
import 'package:tunify_app/features/search/viewmodels/search_view_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/view/components/track_card_widget.dart';

class SearchResultTracksWidget extends StatefulWidget {
  final List<TrackModel> tracks;
  final List<AlbumModel> albums;
  const SearchResultTracksWidget({required this.tracks, required this.albums});

  @override
  State<SearchResultTracksWidget> createState() =>
      _SearchResultTracksWidgetState();
}

class _SearchResultTracksWidgetState extends State<SearchResultTracksWidget> {
  final helper = Helper();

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
    return Column(
      children: [
        ListView.builder(
          padding: EdgeInsets.all(0),
          scrollDirection: Axis.vertical,
          itemCount: widget.tracks.length,
          physics: ClampingScrollPhysics(),
          shrinkWrap: true,
          // physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            return TrackCardWidget(track: widget.tracks[index]);
          },
        ),
      ],
    );
  }
}
