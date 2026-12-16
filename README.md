# Groupe 4 – Base de connaissances : maladies digestives

Projet de programmation logique (SWI-Prolog) – *Système d'aide au diagnostic médical*.

> ⚠️ **Avertissement** : ce projet est **exclusivement pédagogique**. Il ne remplace pas un médecin et ne doit pas servir à prendre en charge de vrais patients. Les examens cités ne sont **pas des prescriptions** : toute proposition d'examen doit être soumise à un professionnel de santé. Aucune donnée de patient réel n'est utilisée (patients fictifs uniquement).

## Rôle du groupe 4

Notre groupe est chargé d'étudier les maladies digestives et de les transformer en connaissances exploitables par le reste du système (règles `SI… ALORS…`, examens complémentaires, signes de gravité), chacune avec sa source.

**Chef de groupe :** Tchakounte Nyamsi Karil

**Membres :** Onguene Abraham, Djomeleu Larissa Lyne, Chelassi Tchopi Vedel Marius, Menyeng Onguene Gabriel Marie, Kouakep Yvan Brayan, Tchakounte Nyamsi Karil

## Maladies étudiées

1. Gastro-entérite aiguë
2. Choléra
3. Ulcère gastro-duodénal
4. Reflux gastro-œsophagien (RGO)
5. Hépatite virale A
6. Appendicite aiguë
7. Lithiase biliaire
8. Cholécystite aiguë

Au total : 37 règles, 17 examens complémentaires et 8 signes de gravité, tous associés à des références (OMS, Harrison, recommandations ACG, EASL, WSES, Tokyo Guidelines…).

## Contenu du dépôt

| Fichier | Rôle |
|---|---|
| `maladies_digestives.pl` | Base de connaissances (règles, examens, signes de gravité, sources) et petit moteur local pour tester |
| `tests_groupe4.pl` | Cas de test fictifs de notre module |
| `README.md` | Ce fichier |

## Format des connaissances

```prolog
regle(Id, Maladie, Conditions, Sources).
examen(Maladie, Examen, Objectif, Sources).
signe_gravite(Signe, Explication, Sources).
source(Id, Reference).
```

Exemple : la règle `r35` se lit « SI douleur de l'hypochondre droit ET fièvre ET signe de Murphy ALORS hypothèse : cholécystite aiguë ».

```prolog
regle(r35, cholecystite_aigue,
      [douleur_hypochondre_droit, fievre, signe_de_murphy], [tokyo2018]).
```

Les symptômes du patient fictif sont des faits `symptome(S)`. Une condition peut aussi être `non(S)` (symptôme absent). Les résultats d'examens sont saisis de la même manière (ex. `igm_vha_positif`), ce qui permet de reprendre le raisonnement après les examens.

> Le format doit rester compatible avec celui défini par le groupe 1.

## Utilisation

### 1. Installer SWI-Prolog

Télécharger depuis <https://www.swi-prolog.org/Download.html> (Windows, Mac, Linux).

### 2. Charger la base

Dans un terminal, depuis le dossier du projet :

```
swipl maladies_digestives.pl
```

### 3. Saisir un patient fictif et obtenir des hypothèses

```prolog
?- nouveau_patient.
?- ajouter(douleur_hypochondre_droit).
?- ajouter(fievre).
?- ajouter(signe_de_murphy).
?- afficher_hypotheses.
```

Le programme affiche les hypothèses, les règles déclenchées, leurs sources et les examens à discuter avec un médecin.

### 4. Lancer les tests

```
swipl tests_groupe4.pl
?- lancer_tests.
```

Pour quitter SWI-Prolog : `halt.`

## Organisation du travail

- Chaque membre travaille sur une partie des maladies et fait ses propres commits.
- Convention de messages de commit : `ajout: règles appendicite`, `correction: source RGO`, `test: cas cholera`.

## Références principales

- OMS – aide-mémoire : maladies diarrhéiques, choléra, hépatite A
- Harrison, *Principes de médecine interne*, 21e éd., 2022
- ACG : traitement de *H. pylori* (2017), hémorragie digestive haute (2021), RGO (2022)
- Alvarado (1986) ; WSES Jerusalem Guidelines (2020) – appendicite
- EASL (2016) – lithiase biliaire ; Tokyo Guidelines (2018) – cholécystite
