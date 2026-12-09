

import 'package:tunify_app/features/artists/models/artist_model.dart';

class TopAlbumModel {
  final int albumId;
  final String name;
  final String? plot;
  final String posterImage;
  final String coverImage;
  final String releaseDate;
  final List<ArtistModel> artists;
  final int status;

  TopAlbumModel(
    this.albumId,
    this.name,
    this.plot,
    this.posterImage,
    this.coverImage,
    this.releaseDate,
    this.artists,
    this.status
  );

  TopAlbumModel.fromJson(Map<String, dynamic> json):
    albumId = json['id'],
    name = json['name'],
    plot = json['plot'],
    posterImage = json['poster_image'],
    coverImage = json['cover_image'],
    releaseDate = json['release_date'],
    artists = List<ArtistModel>.from(
      json['artists'].map((element) => ArtistModel.fromJson(element)),),
    status = json['status'];

}