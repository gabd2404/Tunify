import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/search/viewmodels/search_view_model.dart';

class SearchResultArtistsWidget extends StatefulWidget {
  final List<ArtistModel> artists;

  const SearchResultArtistsWidget({required this.artists});

  @override
  State<SearchResultArtistsWidget> createState() =>
      _SearchResultArtistsWidgetState();
}

class _SearchResultArtistsWidgetState extends State<SearchResultArtistsWidget> {
  final helper = Helper();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.builder(
          padding: EdgeInsets.all(0),
          scrollDirection: Axis.vertical,
          itemCount: widget.artists.length,
          physics: ClampingScrollPhysics(),
          shrinkWrap: true,
          // physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              // height: 250,
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.all(7),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                // color: Colors.deepPurpleAccent,
              ),
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(
                    'artist',
                    pathParameters: {
                      'artistId': widget.artists[index].artistId.toString(),
                    },
                  );
                },

                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(8),
                      child: helper.loadImage(
                        50,
                        widget.artists[index].coverImage,
                      ),
                    ),

                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            overflow: TextOverflow.ellipsis,
                            widget.artists[index].name,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            overflow: TextOverflow.ellipsis,
                            "Artista",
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
