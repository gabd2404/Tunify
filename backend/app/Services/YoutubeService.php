<?php

namespace App\Services;

use App\Models\Track;
use Exception;

use YoutubeSearchApi\YoutubeSearchApi;

use Illuminate\Support\Facades\Log;

class YoutubeService
{
    private $trackId;
    private $google;
    private $youtube;

    public function __construct($trackID)
    {
        $this->trackId = $trackID;
    }

    private function timeToMilliseconds($time)
    {
        $parts = array_map('intval', explode(':', $time));

        if (count($parts) === 2) {
            [$minutes, $seconds] = $parts;
            $hours = 0;
        } else {
            [$hours, $minutes, $seconds] = $parts;
        }

        return (($hours * 3600) + ($minutes * 60) + $seconds) * 1000;
    }

    //Algorith based on score fetch best video result
    private function scoreYoutubeVideo($video, $track, $artists, Int $duration)
    {


        $title = strtolower($video['title']); 
        $allowedKeywords = ['official video', 'videoclip', 'remix', 'radio', 'official', 'ufficiale', 'video'];
        $unAllowedKeywords = ['karaoke'];
        $flushNames = ['remastered', 'remaster'];

        $score = 0;
        $isAllowed = true;

        foreach ($unAllowedKeywords as $keyword) {
            if (stripos($title, strtolower($keyword)) !== false) {
                $isAllowed = false;
            }
        }

        //Need to flush with regex same text on track name
        $track = strtolower($track);
        foreach($flushNames as $name) {
            $track = preg_replace("/-|$name/i", '', $track);
            $track = preg_replace('/\b\d{4}\b/', '', $track);
            $track = preg_replace('/\s*\([^)]*feat[^)]*\)/i', '', $track);
            $track = preg_replace('/feat\..*/i', '', $track);
            $track = trim($track);
        }
        
        if (stripos($title, strtolower($track)) !== false && $isAllowed) {
            $score += 40;
        }
        

        //Need only track name on title
        $hasTrackArtist = false;
        if ($score >= 40) {
            foreach ($artists as $artist) {
                $artistName = $artist['name'];
                if (stripos($title, strtolower($artistName)) !== false) {
                    $hasTrackArtist = true;
                }
            }
        }

        if($hasTrackArtist) {
            $score += 10;
        }
        

        

        //Need artists name and track name on title 
        if ($hasTrackArtist) {
            $durationYt = $video['length']['simpleText'];
            $durationYt = $this->timeToMilliseconds($durationYt);
            $duration = (int) ($duration * 90) / 100;
            if ($durationYt >= $duration) {
                $score += 30;
            }
        }

        //Need artists name and track name on title 
        if ($score >= 80) {
            foreach ($allowedKeywords as $keyword) {
                if (stripos($title, strtolower($keyword)) !== false) {
                    $score += 20;
                }
            }
        }

        

        

        return $score;
    }

    public function importVideo(int $maxResult)
    {
        //Client Config

        $track = Track::with('artists')->findOrFail($this->trackId);
        $trackName = $track['name'];
        $trackArtists = $track['artists'];
        $trackDurationMs = $track['duration_ms'];
        $trackArtistsName = [];
        foreach ($trackArtists as $trackArtist) {
            $artistName = $trackArtist->name;
            array_push($trackArtistsName, $artistName);
        }

        $trackArtistsNameStr =  join(", ", $trackArtistsName);
        $searchStr = $trackName . " - " . $trackArtistsNameStr;

        try {
            $search = YoutubeSearchApi::GetListByKeyword(
                $searchStr, false, 
                $maxResult, 
                [['type' => 'video']]
            );
        } catch (Exception $e) {
            Log::critical('Error on youtube api: ' . $e);
            return;
        }

        // echo json_encode($search);


        $items = $search['items'];
        $results = [];
        // if (count($items) < 1) {
        //     $track->youtube_id = 'not_found';
        //     $track->save();
        //     return;
        // }

        foreach ($items as $item) {

            $title = $item['title'];
            // $video_info = $youtube->videos->listVideos('snippet,contentDetails', ['id' => $item['id']['videoId']]);
            // $duration = $video_info['items'][0]['contentDetails']['duration'];
            $score =  $this->scoreYoutubeVideo($item, $trackName, $trackArtists, $trackDurationMs);
            if ($score >= 70) {
                $results[$score] = $item;
            }
        }

        //Calculate max score available
        $tempScores = [];
        foreach ($results as $key => $value) {
            array_push($tempScores, $key);
        }

        if (count($tempScores) > 0) {
            $maxScores = max($tempScores);
            foreach ($results as $key => $value) {
                $item = $results[$maxScores];
                $youtubeId = $item['id'];
                $track->youtube_id = $youtubeId;
                $track->save();
            }
        }
    }
}
