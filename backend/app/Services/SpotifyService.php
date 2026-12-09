<?php

namespace App\Services;

use App\Http\Resources\AlbumResource;
use App\Http\Resources\ArtistResource;
use App\Http\Resources\TrackResource;
use App\Jobs\ProcessAlbumTracks;
use App\Jobs\ProcessTrackArtists;
use App\Jobs\ProcessTrackYoutubeId;
use App\Models\Album;
use App\Models\AlbumsArtists;
use App\Models\Artist;
use App\Models\Artists;
use App\Models\Settings;
use App\Models\Track;
use App\Models\TracksArtist;
use Exception;
use Illuminate\Support\Facades\Bus;
use Illuminate\Support\Facades\Log;
use SpotifyWebAPI;
use App\Services\YoutubeService;

/**
 * An class for fetch from spotify 
 * all metadata and cached them on database 
 * for load fastly and not avoid ratelimit by spotify
 */
class SpotifyService
{


    private $session;
    public $api;
    protected $accessToken;


    public function __construct()
    {
        $this->session = new SpotifyWebAPI\Session(
            env('SPOTIFY_CLIENT_ID'),
            env('SPOTIFY_CLIENT_SECRET'),
            env('SPOTIFY_REDIRECT_URI')
        );

        $this->api = new SpotifyWebAPI\SpotifyWebAPI();
        $this->setAccessToken();
    }

    private function checkIsValidToken()
    {
        $settings = Settings::first(['*']);
        $accessTokenExpire = $settings['spotify_access_token_expire'];
        $now = date("Y-m-d H:i:s");
        $nowUnix = strtotime($now);
        if ($nowUnix <= $accessTokenExpire) {
            return True;
        } else {
            return False;
        }
    }


    //This method set an access token for use spotifyApi
    protected function setAccessToken()
    {
        $settings = Settings::first(['*']);
        if ($settings == null) {
            $this->session->requestCredentialsToken();
            $expireTime = $this->session->getTokenExpiration();
            $token = $this->session->getAccessToken();
            Settings::create([
                "spotify_access_token" => $token,
                "spotify_access_token_expire" => $expireTime
            ]);
        }

        $settings = Settings::first(['*']);
        $isTokenValid = $this->checkIsValidToken();
        if ($isTokenValid) {
            $token = $settings['spotify_access_token'];
        } else {
            $this->session->requestCredentialsToken();
            $expireTime = $this->session->getTokenExpiration();
            $token = $this->session->getAccessToken();
            $settings->update(['spotify_access_token' => $token]);
            $settings->update(['spotify_access_token_expire' => $expireTime]);
        }

        $this->accessToken = $token;
        $this->api->setAccessToken($token);
    }

    public function findArtistByName(String $name)
    {
        return $this->api->search($name, "artist");
    }

    private function isDateValid(String $date)
    {
        $regExp = '/^(\d{4})\-(0?[1-9]|1[012])\-(0?[1-9]|[12][0-9]|3[01])$/';
        if (preg_match($regExp, $date)) {
            return true;
        } else {
            return false;
        }
    }



    private function insertArtist(object $artist)
    {
        $artistsModel = new Artist();
        $spotifyId = $artist->id;
        $name = $artist->name;
        $imageUrl = property_exists($artist, 'images')
            && (count($artist->images) > 0)
            ? $artist->images[0]->url
            : "https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg?_=20200913095930";
        $description = "";
        $query = $artistsModel->findBySpotifyID($spotifyId);
        if ($query !== null) {
            $artistId = $query['id'];
            $artist = $artistsModel->with(['albums', 'genres', 'tracks'])->find($artistId);
            return new ArtistResource($artist);
        }

        $insert = $artistsModel->create([
            "name" => $name,
            "description" => $description,
            "poster_image" => $imageUrl,
            "cover_image" => $imageUrl,
            "spotify_id" => $spotifyId,
            "status" => 1
        ]);

        if ($insert) {
            $query = $artistsModel->findBySpotifyID($spotifyId);
            $artistId = $query['id'];

            $artist = $artistsModel->with(['albums', 'genres', 'tracks'])->find($artistId);
            return new ArtistResource($artist);
        }

        return false;
    }


    private function insertAlbum(object $album, int $artistId)
    {
        $albumsModel = new Album();
        $spotifyId = $album->id;
        $name = $album->name;
        $releaseDate = ($this->isDateValid($album->release_date)) ? $album->release_date : "1970-01-01 01:00:00";
        $imageUrl = property_exists($album, 'images')
            && (count($album->images) > 0)
            ? $album->images[0]->url
            : "https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg?_=20200913095930";
        $plot = "";
        $query = $albumsModel->findBySpotifyID($spotifyId);
        if ($query !== null) {
            $albumId = $query['id'];
            $album = $albumsModel->with(['artists'])->find($albumId);

            return new AlbumResource($album);
        }

        $insert = $albumsModel->create([
            "name" => $name,
            "description" => $plot,
            "poster_image" => $imageUrl,
            "cover_image" => $imageUrl,
            "release_date" => $releaseDate,
            "spotify_id" => $spotifyId,
            "status" => true
        ]);

        if ($insert) {
            $query = $albumsModel->findBySpotifyID($spotifyId);
            $albumId = $query['id'];
            $album = $albumsModel->find($albumId);
            $albumArtist = $album->artists()->attach($artistId);

            $album = $albumsModel->with(['artists'])->find($albumId);

            return new AlbumResource($album);
        }

        return false;
    }

    public function findAlbumTracks(String $spotifyId, int $albumID)
    {
        $trackModel = new Track();
        try {
            $getTracks = $this->api->getAlbumTracks($spotifyId);
        } catch (Exception $e) {
            Log::critical($e);
            $getTracks = false;
        }

        if ($getTracks) {
            foreach ($getTracks->items as $track) {
                $trackID = $track->id;
                $name = $track->name;
                $artists = $track->artists;
                $durationMs = $track->duration_ms;
                $query = $trackModel->findBySpotifyID($trackID);
                if ($query == null) {
                    $insert = $trackModel->create([
                        'album_id' => $albumID,
                        'name' => $name,
                        'youtube_id' => 'todo',
                        'spotify_id' => $trackID,
                        'duration_ms' => $durationMs,
                        'status' => 1
                    ]);

                    if ($insert) {
                        $result = $trackModel->findBySpotifyID($trackID);
                        $trackId = $result['id'];

                        //Add Artists to track
                        foreach ($artists as $artist) {
                            $artistId = $artist->id;
                            $insertArtist = $this->insertArtist($artist);
                            $artistIdDB = $insertArtist['id'];
                            $this->setTrackArtist($trackId, $artistIdDB);
                        }
                    }
                }
            }
        }
    }

    public function setTrackArtist(int $trackId, int $artistId)
    {
        $trackModel = new Track();
        $track = $trackModel->find($trackId);

        $where = [
            'track_id' => $trackId,
            'artist_id' => $artistId
        ];
        $trackArtist = $track->artists()->where($where)->first();
        if ($trackArtist == null) {
            $track->artists()->attach($artistId);
        }
    }

    public function findTrack(String $spotifyID, int $albumID, $artistID)
    {
        $trackModel = new Track();
        $artistModel = new Artist();
        $query = $trackModel->findBySpotifyID($spotifyID);

        if ($query !== null) {
            $trackId = $query['id'];
            $youtubeId = $query['youtube_id'];
            $track = $trackModel->with(['artists', 'album'])->find($trackId);
            return new TrackResource($track);
        }



        try {
            $getTrack = $this->api->getTrack($spotifyID);
        } catch (Exception $e) {
            Log::critical($e);
            $getTrack = false;
        }

        if ($getTrack) {
            $trackID = $getTrack->id;
            $name = $getTrack->name;
            $artists = $getTrack->artists;
            $durationMs = $getTrack->duration_ms;
            $insert = $trackModel->create([
                'album_id' => $albumID,
                'name' => $name,
                'youtube_id' => 'todo',
                'spotify_id' => $trackID,
                'duration_ms' => $durationMs,
                'status' => 1
            ]);

            if ($insert) {
                $result = $trackModel->findBySpotifyID($spotifyID);
                $trackId = $result['id'];

                //Add Artists to track
                foreach ($artists as $artist) {
                    $artistId = $artist->id;
                    $insertArtist = $this->insertArtist($artist);
                    $artistIdDB = $insertArtist['id'];
                    $this->setTrackArtist($trackId, $artistIdDB);
                }


                $track = $trackModel->with(['artists', 'album'])->find($trackId);
                return new TrackResource($track);
            }
        }

        return false;
    }




    public function findItems(String $query)
    {
        $artistsModel = new Artist();
        $artistsData = [];
        $tracksData = [];
        $albumsData = [];

        try {
            $getResults = $this->api->search($query, ["album", "artist", "playlist", "track"], ['limit' => 10]);
        } catch (Exception $e) {
            Log::critical($e);
            $getResults = false;
        }

        if (!$getResults) {
            return false;
        }


        $artists = $getResults->artists;
        $tracks = $getResults->tracks;
        $albums = $getResults->albums;
        $playlists = $getResults->playlists;

        //Import Artists
        foreach ($artists->items as $artist) {
            $spotifyID = $artist->id;
            $insertArtist = $this->insertArtist($artist);
            if (!in_array($insertArtist, $artistsData) && $insertArtist) {
                array_push($artistsData, $insertArtist);
            }
        }

        //Import Albums
        foreach ($albums->items as $album) {
            $spotifyID = $album->id;
            $artists = $album->artists;
            //Need to import first artist 
            foreach ($artists as $artist) {
                $artistID = $artist->id;
                $insertArtist = $this->insertArtist($artist);
                if ($insertArtist) {
                    $artistID = $insertArtist['id'];
                    $insertAlbum = $this->insertAlbum($album, $artistID);
                    if (!in_array($insertAlbum, $albumsData) && $insertAlbum) {
                        array_push($albumsData, $insertAlbum);
                    }
                }
            }
        }

        //Import Tracks
        foreach ($tracks->items as $track) {

            $trackID = $track->id;
            $artists = $track->artists;
            $album = $track->album;
            //Need to import first artist 
            foreach ($artists as $artist) {
                $artistID = $artist->id;
                $insertArtist = $this->insertArtist($artist);
                if ($insertArtist) {
                    //Import Album
                    $artistId = $insertArtist['id'];
                    $albumID = $album->id;
                    $insertAlbum = $this->insertAlbum($album, $artistId);
                    if ($insertAlbum) {
                        $findTrack = $this->findTrack($trackID, $insertAlbum['id'], $insertArtist['id']);
                        if ($findTrack) {
                            if (!in_array($findTrack, $tracksData) && $findTrack) {
                                array_push($tracksData, $findTrack);
                            }
                        }
                    }
                }
            }
        }

        return [
            'artists' => $artistsData,
            'albums' => $albumsData,
            'tracks' => $tracksData
        ];
    }
}
