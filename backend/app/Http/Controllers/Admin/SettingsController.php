<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Settings;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

class SettingsController extends Controller
{
    public function index() 
    {
        $data = [
            'settings' => Settings::first(),
        ];
        return view('admin.settings.index', $data);
    }

    public function doEdit(Request $request) 
    {
        $validator = Validator::make($request->all(), [
            'app_version' => ['required'],
            'app_changelog' => ['required'],
            'apk_link' => ['required'],
        ]);

        if($validator->fails()) {
            return redirect()
              ->route('admin.settings.index')
                ->withErrors($validator);
        }

        $appVersion = $request->post('app_version');
        $appChangelog = $request->post('app_changelog');
        $linkApk = $request->post('apk_link');

        $data = [
            'app_version' => $appVersion,
            'app_changelog' => $appChangelog,
            'apk_link' => $linkApk
        ];

        $settings = Settings::first();

        if ($settings) {
           $settings->update($data);
        }
        return redirect()
              ->route('admin.settings.index')
                ->with('success', ['msg' => 'Impostazioni Aggiornate!']);



    }
}
