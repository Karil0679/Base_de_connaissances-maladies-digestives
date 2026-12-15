# ONGUENE Abraham : gastrite et ulcère gastro-duodénal

Base de connaissances SWI-Prolog sur 2 maladies de l'estomac.

```
swipl onguene_abraham/maladies_digestives.pl
```

Faits : `maladie/2`, `symptome/2`, `cause/2`, `examen/2`, `traitement/2`, `complication/2`.
Règles : `maladies_avec_symptome/2`, `score/3`, `diagnostic/1`, `fiche/1`.

```prolog
?- diagnostic([douleur_epigastrique, nausees]).
gastrite : 40 %
ulcere : 40 %

?- fiche(ulcere).
```

Support pédagogique, qui ne remplace pas un avis médical.
