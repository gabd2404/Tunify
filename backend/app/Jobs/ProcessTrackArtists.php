<?php

namespace App\Jobs;

use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use App\Models\Track;
use App\Services\SpotifyService;

class ProcessTrackArtists implements ShouldQueue
{
    use Queueable;

    /**
     * Create a new job instance.
     */
    private $trackId;
    private $artists;
    public function __construct($trackID, $artistsBySpot)
    {
        $this->trackId = $trackID;
        $this->artists = $artistsBySpot;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        $spotify = new SpotifyService();
        $track = Track::findOrFail($this->trackId);

        $spotifyId = $track['spotify_id'];
        foreach($this->artists as $artist) {
            $artistId = $artist->id;
            $findArtist = $spotify->findArtist($artistId);
            $artistIdCache = $findArtist['id'];
            $spotify->setTrackArtist($this->trackId, $artistIdCache);
        }

        
    }
}
