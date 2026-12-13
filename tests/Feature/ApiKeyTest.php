<?php

use App\Models\ApiKey;
use App\Models\User;

test('a guest cannot see the api keys', function () {
    $this->get(route('api-keys.index'))->assertRedirect(route('login'));
});

test('a user only sees his own api keys', function () {
    $user = User::factory()->create();
    ApiKey::factory()->create(['user_id' => $user->id, 'name' => 'Ma clé']);
    ApiKey::factory()->create(['name' => 'Pas à moi']);

    $this->actingAs($user)
        ->get(route('api-keys.index'))
        ->assertInertia(fn ($page) => $page
            ->component('ApiKeys/Index')
            ->has('apiKeys', 1)
            ->where('apiKeys.0.name', 'Ma clé')
            ->missing('apiKeys.0.key'));
});

test('a user can create an api key and sees it only once', function () {
    $user = User::factory()->create();

    $response = $this->actingAs($user)
        ->post(route('api-keys.store'), ['name' => 'Mon appli'])
        ->assertRedirect(route('api-keys.index'));

    $key = $response->getSession()->get('newApiKey');
    $apiKey = $user->apiKeys()->first();

    expect($key)->toHaveLength(64)
        ->and($apiKey->name)->toBe('Mon appli')
        ->and($apiKey->key)->toBe(hash('sha256', $key));

    $this->get(route('api-keys.index'))->assertInertia(fn ($page) => $page->where('newApiKey', $key));
    $this->get(route('api-keys.index'))->assertInertia(fn ($page) => $page->where('newApiKey', null));
});

test('the name is required', function () {
    $this->actingAs(User::factory()->create())
        ->post(route('api-keys.store'), ['name' => ''])
        ->assertSessionHasErrors('name');
});

test('a user can rename his api key', function () {
    $apiKey = ApiKey::factory()->create();

    $this->actingAs($apiKey->user)
        ->put(route('api-keys.update', $apiKey), ['name' => 'Nouveau nom'])
        ->assertRedirect(route('api-keys.index'));

    expect($apiKey->fresh()->name)->toBe('Nouveau nom');
});

test('a user can delete his api key', function () {
    $apiKey = ApiKey::factory()->create();

    $this->actingAs($apiKey->user)->delete(route('api-keys.destroy', $apiKey));

    $this->assertModelMissing($apiKey);
});

test('a user cannot touch the api key of someone else', function () {
    $apiKey = ApiKey::factory()->create(['name' => 'Pas à moi']);

    $this->actingAs(User::factory()->create());
    $this->get(route('api-keys.edit', $apiKey))->assertForbidden();
    $this->put(route('api-keys.update', $apiKey), ['name' => 'Piraté'])->assertForbidden();
    $this->delete(route('api-keys.destroy', $apiKey))->assertForbidden();

    expect($apiKey->fresh()->name)->toBe('Pas à moi');
});
