<?php

use App\Models\Track;
use App\Models\User;

test('tracks are sorted by title', function () {
    Track::factory()->create(['title' => 'B', 'display' => true]);
    Track::factory()->create(['title' => 'A', 'display' => true]);

    $this->get(route('tracks.index'))
        ->assertInertia(fn ($page) => $page
            ->where('tracks.0.title', 'A')
            ->where('tracks.1.title', 'B'));
});

test('admin can delete a track', function () {
    $admin = User::factory()->create(['admin' => true]);
    $track = Track::factory()->create();

    $this->actingAs($admin)
        ->from(route('tracks.index'))
        ->delete(route('tracks.destroy', $track))
        ->assertRedirect(route('tracks.index'));

    $this->assertModelMissing($track);
});

test('a user who is not admin cannot delete a track', function () {
    $track = Track::factory()->create();

    $this->actingAs(User::factory()->create())
        ->delete(route('tracks.destroy', $track))
        ->assertForbidden();

    $this->assertModelExists($track);
});
