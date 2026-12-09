import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/artists/viewmodels/artist_view_model.dart';
import 'package:tunify_app/features/artists/views/components/album_list_widget.dart';
import 'package:tunify_app/features/artists/views/components/track_list_widget.dart';

class ArtistDetailView extends StatefulWidget {
  final int artistId;
  ArtistDetailView({required this.artistId});

  @override
  State<ArtistDetailView> createState() => _ArtistDetailViewState();
}

class _ArtistDetailViewState extends State<ArtistDetailView> {
  bool _errorShown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ArtistViewModel>().fetchArtist(widget.artistId);
    });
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

  Widget _buildArtistPoster(ArtistViewModel vm) {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 150),
        width: 150,
        child: Column(
          children: [
            SizedBox(
              width: 130,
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
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: null,
      isVisibleMenu: true,
      myWidget: SingleChildScrollView(
        child: Consumer<ArtistViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) {
              return CircularProgressIndicator(color: progressCircularColor);
            }

            if (vm.error != null) {
              ToastBarHelper().error(message: vm.error!.message);
              vm.error = null;
              return SizedBox.shrink();
            }

            if (vm.result == null) {
              return const SizedBox.shrink();
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 520,
                  child: Stack(
                    children: [
                      _buildTopBackImage(
                        double.infinity,
                        double.infinity,
                        vm.result!.posterImage,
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
                  ),
                ),

                SizedBox(height: 30),
                Container(
                  margin: EdgeInsets.only(left: 10, right: 10),
                  child: Text(
                    'Top Tracks: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),

                TrackListWidget(tracks: vm.result!.tracks),

                SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.only(left: 10, right: 10),
                  child: Text(
                    'Albums: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                  ),
                ),

                AlbumListWidget(albums: vm.result!.albums),
              ],
            );
          },
        ),
      ),
    );
  }
}
