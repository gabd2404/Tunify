<?php

namespace Database\Seeders;

use App\Models\User;
use DateTime;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AddAdmin extends Seeder
{
    /**
     * Run the database seeds.
     */
    private $defaultPsw = "admin1234"; //Set default admin password

    public function run(): void
    {
        User::insert([
            "name" => "admin",
            "role" => "admin",
            "email" => "admin@admin.com",
            "email_verified_at" => date("Y-m-d H:i:s"),
            "password" => Hash::make($this->defaultPsw),
            "created_at" => date("Y-m-d H:i:s"),
            "updated_at" => date("Y-m-d H:i:s"),
            
        ]);
    }
}
