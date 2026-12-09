import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';

class ArtistModel {
  final int artistId;
  final String name;
  final String? plot;
  final String posterImage;
  final String coverImage;
  final List<TrackModel> tracks;
  final List<AlbumModel> albums;

  ArtistModel(
    this.artistId,
    this.name,
    this.plot,
    this.posterImage,
    this.coverImage,
    this.tracks,
    this.albums
  );

  ArtistModel.fromJson(Map<String, dynamic> json):
    artistId = json['id'],
    name = json['name'],
    plot = json['plot'],
    posterImage = json['poster_image'],
    coverImage = json['cover_image'],
    tracks = (json['tracks']) != null
          ? List<TrackModel>.from(
              json['tracks'].map((elements) => TrackModel.fromJson(elements)),
            )
          : [],

    albums = (json['albums']) != null
          ? List<AlbumModel>.from(
              json['albums'].map((elements) => AlbumModel.fromJson(elements)),
            )
          : [];
}