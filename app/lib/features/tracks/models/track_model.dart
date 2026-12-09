import 'package:tunify_app/features/albums/models/album_model.dart';
import 'package:tunify_app/features/artists/models/artist_model.dart';

class TrackModel {
  final int trackId;
  final int albumId;
  final String name;
  final String youtubeId;
  final String spotifyId;
  final List<ArtistModel> artists;
  final AlbumModel? album;
  bool isFavorite = false;
  final List<TrackModel> relatedTracks;
  final int status;

  TrackModel.fromJson(Map<String, dynamic> json)
    : trackId = json['id'],
      albumId = json['album_id'],
      name = json['name'],
      youtubeId = json['youtube_id'],
      spotifyId = json['spotify_id'],
      artists = (json['artists'] != null)
          ? List<ArtistModel>.from(
              json['artists'].map((elements) => ArtistModel.fromJson(elements)),
            )
          : [],
      album = (json['album'] != null)
          ? AlbumModel.fromJson(json['album'])
          : null,
      relatedTracks = (json['related_tracks'] != null)
          ? List<TrackModel>.from(
              json['related_tracks'].map((elements) => TrackModel.fromJson(elements)),
            )
          : [],
      isFavorite = json['is_favorite'],
      status = json['status'];
}
