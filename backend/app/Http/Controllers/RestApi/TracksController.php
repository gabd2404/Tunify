<?php

namespace App\Http\Controllers\RestApi;

use App\Http\Resources\TrackResource;
use App\Models\Track;
use App\Services\YoutubeService;
use Exception;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Google;
use Illuminate\Http\Request;

class TracksController extends Controller
{

    public function show(int $id)
    {
        $youtube = new YoutubeService($id);
        $trackModel = new Track();

        $track = $trackModel->with(['album', 'artists', 'favorites'])->findOrFail($id);
        $youtubeId = $track['youtube_id'];

        if ($track !== null && $youtubeId != 'todo') {
            return new TrackResource($track);
        }

        $youtube->importVideo(10);

        $track = $trackModel->with(['album', 'artists', 'favorites'])->find($id);
        return new TrackResource($track);
    }
}
