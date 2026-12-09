import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';

class FavoriteModel {
  final List<AlbumModel> albums;
  final List<TrackModel> tracks;
  final List<ArtistModel> artists;

  FavoriteModel({required this.albums, required this.tracks, required this.artists});

  FavoriteModel.fromJson(Map<String, dynamic> json):
    artists = List<ArtistModel>.from(
        json['artists'].map((element) => ArtistModel.fromJson(element)),
      ),
      albums = List<AlbumModel>.from(
        json['albums'].map((element) => AlbumModel.fromJson(element)),
      ),
      tracks = List<TrackModel>.from(
        json['tracks'].map((element) => TrackModel.fromJson(element)),
      );
}