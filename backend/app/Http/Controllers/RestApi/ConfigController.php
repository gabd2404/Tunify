<?php

namespace App\Http\Controllers\RestApi;

use App\Http\Resources\ConfigResource;
use App\Models\Settings;
use App\Support\ApiResponse;
use Illuminate\Http\Request;

class ConfigController extends Controller
{
    public function index() 
    {
        $settings = Settings::first();

        $configResource = new ConfigResource($settings);
        return ApiResponse::success($configResource);
    }
}
