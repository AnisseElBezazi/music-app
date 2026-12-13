# Music App - TD Clé API

Projet du cours **Laravel - VueJS** (IIM).

Le projet part du code vu en cours (repo [AntoineDrsl/cours-iim-07-12-2026](https://github.com/AntoineDrsl/cours-iim-07-12-2026), jour 4). J'y ai ajouté le **TD : Clé API**.

## Stack

- Laravel 13 + Jetstream (Inertia)
- Vue 3 (Options API) + Inertia.js
- Tailwind CSS
- MySQL

## Ce qui vient du cours

- Liste des musiques avec lecture audio et recherche
- Admin (middleware `IsAdmin`) : création, modification et suppression des musiques
- Playlists : CRUD pour un utilisateur connecté, avec la table pivot `playlist_track`

## Ce que j'ai fait pour le TD

| Consigne | Fichiers |
|---|---|
| Migration de la table `api_keys` | `database/migrations/2026_12_13_184846_create_api_keys_table.php` |
| Model `ApiKey` : id, uuid, user_id, name, key, created_at, updated_at | `app/Models/ApiKey.php` (+ relation `apiKeys()` dans `User`) |
| CRUD des clés API dans le dashboard (index, création, modification du nom, suppression) | `app/Http/Controllers/ApiKeyController.php`, `resources/js/Pages/ApiKeys/` |
| Route API `GET /api/playlists` : les playlists du user avec leurs tracks en JSON | `routes/api.php`, `app/Http/Controllers/Api/PlaylistController.php` |
| Middleware qui vérifie le header `x-api-key` et récupère le user | `app/Http/Middleware/CheckApiKey.php` |
| Bonus : clé stockée hashée et affichée une seule fois | `ApiKeyController@store` + `HandleInertiaRequests` |

### La clé API

- La clé est une chaîne aléatoire de 64 caractères générée avec `Str::random(64)`.
- En base, on ne stocke que son hash : `hash('sha256', $key)`.
- Après la création, la clé en clair est envoyée une seule fois à la page avec `->with('newApiKey', $key)`. Elle est partagée dans `HandleInertiaRequests`, comme `isAdmin`. Si on recharge la page, elle n'est plus affichée.
- J'ai utilisé `sha256` et pas `Hash::make()` : `Hash::make()` donne un résultat différent à chaque fois, donc on ne pourrait pas retrouver la clé avec un `where`.
- Un utilisateur ne peut modifier ou supprimer que ses propres clés (sinon erreur 403).

### Le middleware `CheckApiKey`

1. Pas de header `x-api-key` : erreur `401` « Clé API manquante. »
2. On hashe la clé reçue et on cherche ce hash dans la table `api_keys`. Si on ne trouve rien : erreur `401` « Clé API invalide. »
3. Sinon, on connecte le user de la clé avec `Auth::setUser()`, et le controller peut utiliser `$request->user()`.

Comme `bootstrap/app.php` renvoie du JSON pour les routes `api/*`, les erreurs sont aussi en JSON.

## Prérequis

- PHP >= 8.4
- Composer
- Node (avec npm)
- MySQL (Wamp, Mamp, Laragon, Herd…) ou Docker

## Installation

```bash
git clone https://github.com/AnisseElBezazi/music-app.git
cd music-app

composer install
npm install

cp .env.example .env
php artisan key:generate
```

### Configurer le `.env`

Le `.env` n'est pas dans le repo (il est dans le `.gitignore`), on le crée à partir de `.env.example` avec la commande `cp` ci-dessus.

Le `.env.example` est déjà configuré pour le projet :

```
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=music_app
DB_USERNAME=root
DB_PASSWORD=

FILESYSTEM_DISK=public
```

- `FILESYSTEM_DISK=public` permet d'accéder aux musiques et images uploadées sur `/storage`.
- La base `music_app` n'a pas besoin d'exister : `php artisan migrate` propose de la créer.
- `APP_KEY` est remplie par `php artisan key:generate` et `APP_URL` vaut déjà `http://localhost:8000`.

La seule chose à adapter si besoin : `DB_USERNAME` et `DB_PASSWORD`, qui doivent correspondre à ton MySQL (Wamp, Mamp, Laragon, Herd ou Docker).

Si tu n'as pas MySQL, tu peux en lancer un avec Docker, et mettre alors `DB_PASSWORD=secret` dans le `.env` :

```bash
docker run -d --name music-app-mysql -e MYSQL_ROOT_PASSWORD=secret -p 3306:3306 mysql:8.4
```

### Base de données et fichiers

```bash
php artisan migrate --seed
php artisan storage:link
npm run build
```

Le seeder crée un admin : `test@example.com` / `password`.

## Lancer le projet

```bash
composer run dev
```

Le site est sur http://localhost:8000

## Tester l'API

1. Se connecter, puis aller dans **Dashboard → Clés API**.
2. Créer une clé et la copier (elle ne sera plus affichée).
3. Appeler l'API avec la clé dans le header `x-api-key` :

```bash
curl -H "x-api-key: MA_CLE" -H "Accept: application/json" http://localhost:8000/api/playlists
```

## Tests

```bash
php artisan test
```

Tests du TD : `tests/Feature/ApiKeyTest.php` et `tests/Feature/ApiPlaylistTest.php`.

## Points connus (venant du code de base du cours)

- **Images et sons cassés sur la page Musiques** après le seed : la `TrackFactory` pointe vers des fichiers qui n'existent pas (`tracks/images/test.jpg`, `tracks/musics/test.mp3`). Pour avoir de vraies musiques, se connecter en admin et utiliser **Créer une musique**.
- **2 tests en échec** : `users can authenticate using the login screen` et `new users can register`. Ils attendent une redirection vers `/dashboard` après la connexion, alors que le projet redirige vers `/` (`'home' => '/'` dans `config/fortify.php`).

Ces deux points ne concernent pas le TD Clé API : tous ses tests passent.
