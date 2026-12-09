import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/home/models/top_album_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';

class SearchModel {
  final List<ArtistModel> artists;
  final List<AlbumModel> albums;
  final List<TrackModel> tracks;

  SearchModel.fromJson(Map<String, dynamic> json)
    : artists = List<ArtistModel>.from(
        json['artists'].map((element) => ArtistModel.fromJson(element)),
      ),
      albums = List<AlbumModel>.from(
        json['albums'].map((element) => AlbumModel.fromJson(element)),
      ),
      tracks = List<TrackModel>.from(
        json['tracks'].map((element) => TrackModel.fromJson(element)),
      );
}
