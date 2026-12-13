<?php

use App\Models\ApiKey;
use App\Models\Playlist;
use App\Models\Track;
use App\Models\User;

test('the api refuses a request without key', function () {
    $this->getJson('/api/playlists')
        ->assertUnauthorized()
        ->assertJson(['message' => 'Clé API manquante.']);
});

test('the api refuses a wrong key', function () {
    $this->getJson('/api/playlists', ['x-api-key' => 'mauvaise-cle'])
        ->assertUnauthorized()
        ->assertJson(['message' => 'Clé API invalide.']);
});

test('the hash stored in database is not a valid key', function () {
    $apiKey = ApiKey::factory()->create(['key' => hash('sha256', 'ma-cle')]);

    $this->getJson('/api/playlists', ['x-api-key' => $apiKey->key])->assertUnauthorized();
});

test('the api returns the playlists of the key owner with their tracks', function () {
    $user = User::factory()->create();
    ApiKey::factory()->create(['user_id' => $user->id, 'key' => hash('sha256', 'ma-cle')]);
    $track = Track::factory()->create();

    $playlist = Playlist::create(['uuid' => 'ply-1', 'user_id' => $user->id, 'title' => 'Rock']);
    $playlist->tracks()->attach($track->id);
    Playlist::create(['uuid' => 'ply-2', 'user_id' => User::factory()->create()->id, 'title' => 'Pas à moi']);

    $this->getJson('/api/playlists', ['x-api-key' => 'ma-cle'])
        ->assertOk()
        ->assertJsonCount(1)
        ->assertJsonPath('0.title', 'Rock')
        ->assertJsonPath('0.tracks.0.uuid', $track->uuid);
});
