import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/home/models/top_artist_model.dart';
import 'package:tunify_app/features/home/viewmodels/home_view_model.dart';

class TopArtistWidget extends StatefulWidget {
  final HomeViewModel vm;

  const TopArtistWidget({required this.vm});

  @override
  State<TopArtistWidget> createState() => _TopArtistWidgetState();
}

class _TopArtistWidgetState extends State<TopArtistWidget> {
  final helper = Helper();
  bool _errorShown = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: EdgeInsets.only(left: 20, right: 20),
          child: Text(
            'Top Artist',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        SizedBox(height: 20),

        SizedBox(
          height: 250,
          child: ListView.builder(
            itemCount: widget.vm.artists.length,
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.pushNamed(
                    'artist',
                    pathParameters: {
                      'artistId': widget.vm.artists[index].artistId.toString(),
                    },
                  );
                },

                child: Container(
                  width: 200,
                  margin: EdgeInsets.only(left: 5, right: 5),
                  padding: EdgeInsets.all(10),
                  child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(100),
                          child: helper.loadImage(
                            150,
                            widget.vm.artists[index].posterImage,
                          ),
                        ),

                        Text(
                          widget.vm.artists[index].name,
                          style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            // backgroundColor: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
            },
          ),
        ),
      ],
    );
  }
}
