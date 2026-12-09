<?php

namespace App\Http\Controllers\RestApi;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function auth(Request $request) 
    {
        $request->validate([
        'email' => 'required|email',
        'password' => 'required',
        'device_name' => 'required',
        ]);
    
        $user = User::where('email', $request->email)->first();
        if (! $user || ! Hash::check($request->password, $user->password) || $user->role != "customer") {
            throw ValidationException::withMessages([
                'email' => ['The provided credentials are incorrect.'],
            ]);
        }
        
        $accessToken = $user->createToken($request->device_name)->plainTextToken;
        return [
            'access_token' => $accessToken
        ];
    }
}
