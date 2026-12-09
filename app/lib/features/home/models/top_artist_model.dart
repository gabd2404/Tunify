class TopArtistModel {
  final int artistId;
  final String name;
  final String? plot;
  final String posterImage;
  final String coverImage;
  final String spotifyId;

  TopArtistModel(
    this.artistId,
    this.name,
    this.plot,
    this.posterImage,
    this.coverImage,
    this.spotifyId
  );

  TopArtistModel.fromJson(Map<String, dynamic> json):
    artistId = json['id'],
    name = json['name'],
    plot = json['plot'],
    posterImage = json['poster_image'],
    coverImage = json['cover_image'],
    spotifyId = json['spotify_id'];
  
  
}