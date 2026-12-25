# Lab 13 : CI/CD avec GitHub Actions

## Pipeline
push sur main -> CI (tests + MySQL) -> Docker Build (GHCR) -> CD Demo (Render + test de fumée).
Chaque API suit la chaîne quand sa CI réussit.

## Mise en place
1. Copier vos trois API dans `spring-api`, `express-api` et `laravel-api` (sans écraser les Dockerfile).
2. Prérequis :
   - Spring : pilote MySQL dans le pom.xml.
   - Express : `package-lock.json`, `server.js`, scripts `lint` et `test` (Jest), configuration ESLint.
   - Laravel : `composer.lock`, `.env.example`, compatible PHP 8.2.
3. Pousser sur main, puis suivre l’onglet Actions.
4. Images : profil GitHub, onglet Packages.

## Démo (facultatif)
Dans Settings > Secrets and variables > Actions :
- secrets `HOOK_SPRING`, `HOOK_EXPRESS`, `HOOK_LARAVEL` (deploy hooks Render)
- variables `URL_SPRING`, `URL_EXPRESS`, `URL_LARAVEL`
Chaque API doit exposer `/api/health`. Sans ces valeurs, le déploiement est ignoré.

## Corrections par rapport à l’énoncé
- `php artisan test --working-dir` n’existe pas : remplacé par `working-directory`.
- Le Dockerfile Spring compile le jar (absent sur le runner de build).
- Le Dockerfile Laravel installe Composer et sert le dossier `public`.
- `workflow_run` se déclenche aussi après un échec : une condition a été ajoutée.
