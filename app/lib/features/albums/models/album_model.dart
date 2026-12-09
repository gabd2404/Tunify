import 'package:tunify_app/features/artists/models/artist_model.dart';
import 'package:tunify_app/features/tracks/models/track_model.dart';

class AlbumModel {
  final int albumId;
  final String name;
  final String? plot;
  final String posterImage;
  final String coverImage;
  final String releaseDate;
  final String spotifyId;
  final List<ArtistModel> artists;
  final List<TrackModel> tracks;
  final int status;

  AlbumModel.fromJson(Map<String, dynamic> json)
    : albumId = json['id'],
      name = json['name'],
      plot = json['description'],
      posterImage = json['poster_image'],
      coverImage = json['cover_image'],
      releaseDate = json['release_date'],
      spotifyId = json['spotify_id'],
      artists = (json['artists'] != null)
          ? List<ArtistModel>.from(
              json['artists'].map((elements) => ArtistModel.fromJson(elements)),
            )
          : [],
      tracks = (json['tracks']) != null
          ? List<TrackModel>.from(
              json['tracks'].map((elements) => TrackModel.fromJson(elements)),
            )
          : [],
      status = json['status'];
}
