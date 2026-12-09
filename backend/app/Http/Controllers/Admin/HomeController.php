<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Album;
use App\Models\Artist;
use App\Models\Track;
use App\Models\User;

class HomeController extends Controller 
{
    public function index() 
    {
        $artistModel = new Artist();
        $albumModel = new Album();
        $trackModel = new Track();
        $userModel = new User();

        $stats = [
            'artists_num' => $artistModel->count(),
            'albums_num' => $albumModel->count(),
            'tracks_num' => $trackModel->count(),
            'users' => $userModel->limit(5)->get()
        ];

        return view('admin/dashboard', $stats);
    }    
}