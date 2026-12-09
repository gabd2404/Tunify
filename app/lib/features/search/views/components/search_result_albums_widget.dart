import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/search/viewmodels/search_view_model.dart';

class SearchResultAlbumsWidget extends StatefulWidget {
  final List<AlbumModel> albums;
  const SearchResultAlbumsWidget({required this.albums});

  @override
  State<SearchResultAlbumsWidget> createState() =>
      _SearchResultAlbumWidgetState();
}

class _SearchResultAlbumWidgetState extends State<SearchResultAlbumsWidget> {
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
        SizedBox(height: 20),
        ListView.builder(
          padding: EdgeInsets.only(top: 25),
          scrollDirection: Axis.vertical,
          itemCount: widget.albums.length,
          physics: ClampingScrollPhysics(),
          shrinkWrap: true,
          // physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                context.pushNamed(
                  'album',
                  pathParameters: {
                    "albumId": widget.albums[index].albumId.toString(),
                  },
                );
              },
              child: Container(
                // height: 250,
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.all(7),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  // color: Colors.deepPurpleAccent,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(8),
                      child: helper.loadImage(
                        50,
                        widget.albums[index].coverImage,
                      ),
                    ),

                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            overflow: TextOverflow.ellipsis,
                            widget.albums[index].name,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            "Album \u2022 ${_filterArtistName(widget.albums[index].artists)}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
