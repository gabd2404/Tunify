import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/albums/viewmodels/album_view_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/player/views/player_view.dart';
import 'package:tunify_app/features/queue/services/queue_service.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';
import 'package:tunify_app/features/tracks/view/components/track_card_widget.dart';

class AlbumDetailView extends StatefulWidget {
  final int albumId;

  AlbumDetailView({required this.albumId});

  @override
  State<AlbumDetailView> createState() => _AlbumDetailViewState();
}

class _AlbumDetailViewState extends State<AlbumDetailView> {
  bool _errorShown = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final vm = context.read<AlbumViewModel>();

      await vm.fetchAlbum(widget.albumId);
    });
  }

  _filterArtistName(List<ArtistModel>? artists) {
    List data = [];
    for (int i = 0; i < artists!.length; i++) {
      var artistName = artists[i].name;
      data.add(artistName);
    }
    return data.join(", ");
  }

  Widget _buildTopBackImage(
    double availableWidth,
    double availableHeight,
    String imageUrl,
  ) {
    return Opacity(
      opacity: 0.5,
      child: CachedNetworkImage(
        width: availableWidth,
        height: availableHeight,
        imageUrl: imageUrl,
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
              //opacity: 5,
              colorFilter: ColorFilter.mode(
                Colors.white.withOpacity(1),
                BlendMode.modulate,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBlurEffect() {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
      child: Container(
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.0)),
      ),
    );
  }

  Widget _buildArtistPoster(AlbumViewModel vm) {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 150),
        width: 160,
        child: Column(
          children: [
            SizedBox(
              width: 140,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(imageUrl: vm.result!.posterImage),
              ),
            ),

            Text(
              vm.result!.name,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),

            GestureDetector(
              onTap: () => context.pushNamed(
                'artist',
                pathParameters: {
                  'artistId': vm.result!.artists[0].artistId.toString(),
                },
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  SizedBox(
                    width: 20,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: vm.result!.artists[0].coverImage,
                      ),
                    ),
                  ),

                  SizedBox(
                    width: 100,
                    child: Text(
                      _filterArtistName(vm.result!.artists),
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  'Release Date:',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(vm.result!.releaseDate.split(' ')[0]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTracksList(BuildContext context, AlbumViewModel vm) {
    return (vm.result?.tracks != null)
        ? ListView.builder(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 0, vertical: 5),
            shrinkWrap: true,
            physics: ClampingScrollPhysics(),
            itemCount: vm.result!.tracks.length,
            itemBuilder: (context, index) {
              return TrackCardWidget(track: vm.result!.tracks[index]);
            },
          )
        : SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: null,
      isVisibleMenu: true,
      myWidget: Consumer<AlbumViewModel>(
        builder: (context, vm, _) {
          if (vm.loading) {
            return CircularProgressIndicator(color: progressCircularColor);
          }

          if (vm.error != null) {
            ToastBarHelper().error(message: vm.error!.message);
            vm.error = null;
            return const SizedBox.shrink();
          }

          if (vm.result == null) {
            return const SizedBox.shrink();
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 550,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      double availableWidth = constraints.maxWidth;
                      double availableHeight = constraints.maxHeight;
                      return Stack(
                        children: [
                          _buildTopBackImage(
                            availableWidth,
                            availableHeight,
                            vm.result!.coverImage,
                          ),

                          _buildBlurEffect(),

                          Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                              vertical: 50,
                              horizontal: 10,
                            ),
                            child: GestureDetector(
                              onTap: () => context.pop(),
                              child: Container(
                                padding: EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.black54,
                                ),
                                child: Icon(Icons.close, color: Colors.white),
                              ),
                            ),
                          ),

                          _buildArtistPoster(vm),
                        ],
                      );
                    },
                  ),
                ),

                SizedBox(height: 30),
                Container(
                  margin: EdgeInsets.only(left: 10, right: 10),
                  child: Text(
                    'Top Tracks:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),

                _buildTracksList(context, vm),
              ],
            ),
          );
        },
      ),
    );
  }
}
