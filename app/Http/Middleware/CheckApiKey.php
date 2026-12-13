<?php

namespace App\Http\Middleware;

use App\Models\ApiKey;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class CheckApiKey
{
    /**
     * Handle an incoming request.
     *
     * @param  Closure(Request): (Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $key = $request->header('x-api-key');

        if (! $key) {
            abort(401, 'Clé API manquante.');
        }

        // La clé est stockée hashée, on cherche donc le hash de la clé reçue
        $apiKey = ApiKey::where('key', hash('sha256', $key))->first();

        if (! $apiKey) {
            abort(401, 'Clé API invalide.');
        }

        Auth::setUser($apiKey->user);

        return $next($request);
    }
}
