<?php

namespace App\Jobs;

use App\Models\Track;
use App\Services\YoutubeService;
use Exception;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Google;

class ProcessTrackYoutubeId implements ShouldQueue
{
    use Queueable;

    /**
     * Create a new job instance.
     */
    private $trackId;
    public function __construct($trackID)
    {
        $this->trackId = $trackID;
    }

    /**
     * Execute the job.
     */


    public function handle(): void
    {
        $obj = new YoutubeService($this->trackId);
        $obj->importVideo(10);
    }
}
