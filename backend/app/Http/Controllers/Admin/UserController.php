<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\CreateUserRequest;
use App\Http\Requests\EditUserRequest;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

class UserController extends Controller 
{
    public function add() 
    {
        return view('admin/users/add');
    }

    public function save(CreateUserRequest $request) 
    {
        $email = $request->post('email');
        $psw = $request->post('password');
        $role = $request->post('role');

        User::insert([
            'name' => $email,
            'email' => $email,
            'role' => $role,
            'password' => Hash::make($psw),
            'email_verified_at' => date("Y-m-d H:i:s"),
            'created_at' => date("Y-m-d H:i:s"),
            'updated_at' => date("Y-m-d H:i:s"),
        ]);

        return redirect()
         ->route('admin.add.user')
          ->with('success', ['msg' => 'Utente creato!']);
    }

    public function index() 
    {
        $users = User::paginate();
        $data = [
            'users' => $users
        ];
        return view('admin/users/manage', $data);
    }

    public function delete($slug) 
    {
        $users = User::find($slug);
        if($users == null) {
            return redirect()
              ->route('admin.manage.user')
                ->withErrors(['msg' => 'Utente non esistente']);
        }


        $delete = User::find($slug)->delete();
        return redirect()
              ->route('admin.manage.user')
                ->with('success', ['msg' => 'Utente eliminato!']);
    }

    public function edit($slug) 
    {
        $users = User::find($slug);
        if($users == null) {
            return redirect()
              ->route('admin.manage.user')
                ->withErrors(['msg' => 'Utente non esistente']);
        }

        $data = [
            'user_info' => $users
        ];
        return view('admin.users.edit', $data);
    }

    public function doEdit(Request $request) 
    {
        $validator = Validator::make($request->all(), [
            'user_id' => ['required', 'integer'],
            'email' => ['required'],
            'role' => ['required', Rule::in(['admin', 'customer'])],
            'password' => ['nullable', 'alpha_dash', 'min:6', 'max:20'],
        ]);

        if($validator->fails()) {
            return redirect()
              ->route('admin.edit.user', $request->post('user_id', 0))
                ->withErrors($validator);
        }

    
        $userId = $request->post('user_id');
        $email = $request->post('email');
        $psw = $request->post('password');
        $role = $request->post('role');

        $users = User::find($userId);
        if($users == null) {
            return redirect()
              ->route('admin.manage.user')
                ->withErrors(['msg' => 'Utente non esistente']);
        }

        if($psw == null) {
            $update = [
                'email' => $email,
                'role' => $role
            ];
        } else {
            $update = [
                'email' => $email,
                'password' => $psw,
                'role' => $role
            ];
        }

        $data = [
            'user_info' => $users
        ];

        $query = User::find($userId)->update($update);
        return redirect()
              ->route('admin.edit.user', $userId)
                ->with('success', ['msg' => 'Utente aggiornato!']);
    }
}