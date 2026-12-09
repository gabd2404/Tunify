import 'dart:io';
import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tunify_app/constants.dart';
import 'package:tunify_app/core/models/app_bar_model.dart';
import 'package:tunify_app/core/ui/toast_bar_helper.dart';
import 'package:tunify_app/core/ui/views/master_view.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/search/viewmodels/search_view_model.dart';
import 'package:tunify_app/features/search/views/components/search_result_albums_widget.dart';
import 'package:tunify_app/features/search/views/components/search_result_artists_widget.dart';
import 'package:tunify_app/features/search/views/components/search_result_tracks_widget.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _Debouncer {
  final int milliseconds;
  VoidCallback? action;
  Timer? _timer;

  _Debouncer({required this.milliseconds});

  void run(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}

class _SearchViewState extends State<SearchView> {
  TextEditingController textController = TextEditingController();
  final _Debouncer _debouncer = _Debouncer(milliseconds: 1000);

  _search(BuildContext context, String q) {
    context.read<SearchViewModel>().fetchSearchResult(q);
  }

  _filterArtistName(List<ArtistModel> artists) {
    List data = [];
    for (int i = 0; i < artists.length; i++) {
      var artistName = artists[i].name;
      data.add(artistName);
    }
    return data.join(", ");
  }

  @override
  Widget build(BuildContext context) {
    return MasterView(
      appBar: AppBarModel(title: 'Search', centerTitle: false),
      isVisibleMenu: true,
      myWidget: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 5),
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(left: 9, right: 9),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: secondaryBackColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextFormField(
                style: TextStyle(color: Colors.white),
                controller: textController,
                onChanged: (value) {
                  _debouncer.run(() {
                    if (textController.text != "") {
                      _search(context, textController.text);
                    }
                  });
                },
                decoration: InputDecoration.collapsed(
                  fillColor: Colors.black,
                  hintStyle: TextStyle(color: Colors.grey),
                  hintText: 'Cosa vuoi cercare?',
                ),
              ),
            ),

            SizedBox(height: 20,),

            Consumer<SearchViewModel>(
              builder: (context, vm, _) {
                if (vm.loading) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: progressCircularColor,
                    ),
                  );
                }

                if(vm.error != null) {
                  ToastBarHelper().error(message: vm.error!.message);
                  vm.error = null;
                  return SizedBox.shrink();
                }

                if (vm.result == null) {
                  return SizedBox.shrink();
                }

                debugPrint(vm.result!.artists.toString());
                return Column(
                  children: [
                    SearchResultArtistsWidget(artists: vm.result!.artists),
                    SearchResultAlbumsWidget(albums: vm.result!.albums),
                    SearchResultTracksWidget(tracks: vm.result!.tracks, albums: vm.result!.albums)
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
