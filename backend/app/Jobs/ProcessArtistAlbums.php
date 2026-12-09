<?php

namespace App\Jobs;

use App\Models\Album;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use App\Services\SpotifyService;

class ProcessArtistAlbums implements ShouldQueue
{
    use Queueable;
    
    private $spotifyId;
    private $artistId;
    private $myPage;
    
    /**
     * Create a new job instance.
     */
    public function __construct($spotifyID, $artistID, $page)
    {
        $this->spotifyId = $spotifyID;
        $this->artistId = $artistID;
        $this->myPage = $page;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        $spotifyService = new SpotifyService();
        $albums = $spotifyService->findArtistAlbum($this->spotifyId, $this->artistId, $this->myPage);
    }
}
