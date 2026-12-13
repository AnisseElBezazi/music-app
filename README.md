# Music App - TD Clé API

Projet du cours Laravel / VueJS. Je suis reparti du repo du cours (jour 4) et j'ai ajouté le TD sur les clés API.

## Installation

Il faut PHP 8.4, Composer, Node et MySQL.

```bash
git clone https://github.com/AnisseElBezazi/music-app.git
cd music-app
composer install
npm install
cp .env.example .env
php artisan key:generate
```

Le `.env.example` est déjà configuré pour MySQL (base `music_app`) avec `FILESYSTEM_DISK=public`. Il faut juste mettre son `DB_USERNAME` / `DB_PASSWORD` si besoin.

```bash
php artisan migrate --seed
php artisan storage:link
npm run build
composer run dev
```

Le site est sur http://localhost:8000. Compte admin : `test@example.com` / `password`.

## Le TD

- Migration et model `ApiKey` (id, uuid, user_id, name, key, timestamps)
- CRUD des clés dans le dashboard : `ApiKeyController` et `resources/js/Pages/ApiKeys`
- Route `GET /api/playlists` dans `routes/api.php`, qui renvoie les playlists du user avec ses tracks
- Middleware `CheckApiKey` qui vérifie le header `x-api-key` et récupère le user
- Bonus : la clé est stockée hashée (`hash('sha256', ...)`) et elle n'est affichée qu'une fois après la création

Pour tester l'API, créer une clé dans Dashboard > Clés API puis :

```bash
curl -H "x-api-key: MA_CLE" -H "Accept: application/json" http://localhost:8000/api/playlists
```

## Tests

```bash
php artisan test
```

## Autres changements

En reprenant les diapos, j'ai aussi corrigé quelques points sur le code de base :

- le seeder copie des images et des sons de démo (`database/seeders/files`) pour que les musiques s'affichent et se lisent
- tri des musiques par titre (diapo 28) et `@click.stop` sur Modifier / Supprimer (diapo 30)
- validation front dans les formulaires de musique (diapo 25)
- `preventLazyLoading` dans `AppServiceProvider` (diapo 36)
- `TrackTest` (diapo 37) et correction des 2 tests de login/register qui attendaient `/dashboard`
- titre de la page de modification de playlist
