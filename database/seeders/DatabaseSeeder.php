<?php

namespace Database\Seeders;

use App\Models\Track;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Storage;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        User::factory(10)->create();

        User::factory()->create([
            'name' => 'Test User',
            'email' => 'test@example.com',
            'admin' => true,
        ]);

        User::factory()->create([
            'name' => 'Admin',
            'email' => 'admin@example.com',
            'admin' => true,
        ]);

        foreach (File::files(database_path('seeders/files')) as $file) {
            $folder = $file->getExtension() === 'mp3' ? 'musics' : 'images';
            Storage::disk('public')->putFileAs('tracks/' . $folder, $file, $file->getFilename());
        }

        Track::factory(50)->create();
    }
}
