import 'package:flutter/material.dart';
import 'package:tunify_app/constants.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';

class AlbumListWidget extends StatefulWidget {
  final List<AlbumModel> albums;
  const AlbumListWidget({required this.albums});

  @override
  State<AlbumListWidget> createState() => _AlbumListWidget();
}

class _AlbumListWidget extends State<AlbumListWidget> {

  final helper = Helper();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return SizedBox(
      height: 250,
      child: ListView.builder(
        itemCount: widget.albums.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            width: 200,
            margin: EdgeInsets.only(left: 5, right: 5),
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => context.pushNamed(
                    'album',
                    pathParameters: {
                      'albumId': widget.albums[index].albumId.toString(),
                    },
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(10),
                    child: helper.loadImage(
                      250,
                      widget.albums[index].posterImage,
                    ),
                  ),
                ),

                Text(
                  widget.albums[index].name,
                  style: TextStyle(
                    overflow: TextOverflow.ellipsis,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    // backgroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
