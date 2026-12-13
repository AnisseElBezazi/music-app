<?php

namespace App\Http\Controllers;

use App\Models\ApiKey;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Inertia\Inertia;

class ApiKeyController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $apiKeys = request()->user()->apiKeys()->orderBy('created_at', 'DESC')->get();

        return Inertia::render('ApiKeys/Index', [
            'apiKeys' => $apiKeys,
        ]);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return Inertia::render('ApiKeys/Create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'name' => ['required', 'string', 'max:255'],
        ]);

        $key = Str::random(64);

        ApiKey::create([
            'uuid' => 'key-'.Str::uuid(),
            'user_id' => $request->user()->id,
            'name' => $request->name,
            'key' => hash('sha256', $key),
        ]);

        // Bonus : on ne stocke que le hash, la clé en clair n'est affichée qu'une seule fois
        return redirect()->route('api-keys.index')->with('newApiKey', $key);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(ApiKey $apiKey)
    {
        if ($apiKey->user_id !== request()->user()->id) {
            abort(403);
        }

        return Inertia::render('ApiKeys/Edit', [
            'apiKey' => $apiKey,
        ]);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, ApiKey $apiKey)
    {
        if ($apiKey->user_id !== $request->user()->id) {
            abort(403);
        }

        $request->validate([
            'name' => ['required', 'string', 'max:255'],
        ]);

        $apiKey->name = $request->name;
        $apiKey->save();

        return redirect()->route('api-keys.index');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(ApiKey $apiKey)
    {
        if ($apiKey->user_id !== request()->user()->id) {
            abort(403);
        }

        $apiKey->delete();

        return redirect()->back();
    }
}
