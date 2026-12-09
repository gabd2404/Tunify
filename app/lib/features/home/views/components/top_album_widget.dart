import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/utils/helper.dart';
import 'package:tunify_app/features/home/viewmodels/home_view_model.dart';

class TopAlbumWidget extends StatefulWidget {
  final HomeViewModel vm;

  const TopAlbumWidget({required this.vm});

  @override
  State<TopAlbumWidget> createState() => _TopAlbumWidgetState();
}

class _TopAlbumWidgetState extends State<TopAlbumWidget> {
  bool _errorShown = false;


  @override
  Widget build(BuildContext context) {
    final helper = Helper();

    return Column(
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: EdgeInsets.only(left: 20, right: 20),
          child: Text(
            'Top Album',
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
                itemCount: widget.vm.albums.length,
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
                              'albumId': widget.vm.albums[index].albumId.toString(),
                            },
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: helper.loadImage(
                              250,
                              widget.vm.albums[index].posterImage,
                            ),
                          ),
                        ),

                        Text(
                          widget.vm.albums[index].name,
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
            ),
      ],
    );
  }
}
