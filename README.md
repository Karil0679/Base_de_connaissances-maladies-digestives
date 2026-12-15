# Base de connaissances : maladies digestives

Projet de groupe pour le devoir de systèmes formels. Chaque membre ajoute sa partie en **SWI-Prolog** dans son propre dossier.

## Organisation

| Dossier | Contenu |
|---|---|
| `onguene_abraham/` | gastrite et ulcère gastro-duodénal |
| `prenom_nom/` | à compléter par chaque membre |

Un membre = un dossier (nom en minuscules, sans accents). Ne modifiez pas le dossier d'un autre : cela évite les conflits.

## Pousser son travail

```
git pull --rebase origin main
mkdir prenom_nom                # son dossier, avec ses fichiers .pl et un README.md
git add prenom_nom
git commit -m "Ajoute mes maladies"
git push origin main
```

Si `git push` est refusé, refaire `git pull --rebase origin main` puis `git push origin main`.

## Lancer une base

Installer SWI-Prolog ([swi-prolog.org](https://www.swi-prolog.org/Download.html)), puis :

```
swipl dossier/fichier.pl
```

Ces bases sont des supports pédagogiques et ne remplacent pas un avis médical.
