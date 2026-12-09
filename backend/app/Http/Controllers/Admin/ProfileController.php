<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\EditProfileRequest;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class ProfileController extends Controller 
{
    public function index()
    {

        return view('admin.profile.edit');
    }

    public function doEdit(EditProfileRequest $request)
    {
        $userID = Auth::id();
        $oldPassword = $request->post('old_password');
        $newPassword = $request->post('new_password');
        $currPassword = Auth::user()->password;

        if(!Hash::check($oldPassword, $currPassword)) {
            return redirect()
             ->route('admin.profile')
              ->withErrors(['msg' => 'Password vecchia non corretta!']);
        }

        $user = User::find($userID);
        $user->password = Hash::make($newPassword);
        $user->save();

        return redirect()
         ->route('admin.profile')
           ->with('success', ['msg' => 'Password modificata!']);
    }
}