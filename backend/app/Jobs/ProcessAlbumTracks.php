<?php

namespace App\Jobs;

use App\Models\Album;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use App\Services\SpotifyService;
use Exception;
use Illuminate\Support\Facades\Bus;
use Illuminate\Support\Facades\Log;

class ProcessAlbumTracks implements ShouldQueue
{
    use Queueable;

    private $spotifyId;
    private $albumId;
    private $artistId;

    /**
     * Create a new job instance.
     */
    public function __construct($spotifyId, $albumId)
    {
        $this->spotifyId = $spotifyId;
        $this->albumId = $albumId;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        $spotifyService = new SpotifyService();
        $getTracks = $spotifyService->api->getAlbumTracks($this->spotifyId, ['limit' => 10]);
        foreach ($getTracks->items as $getTrack) {
            $trackId = $getTrack->id;
            sleep(10);
            $spotifyService->findTrack($trackId, $this->albumId, $this->artistId);
        }
    }
}
