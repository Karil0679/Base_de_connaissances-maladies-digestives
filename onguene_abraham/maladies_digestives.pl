% Base de connaissances : 2 maladies digestives (SWI-Prolog)
%
% Lancer :   swipl onguene_abraham/maladies_digestives.pl
% Exemple :  ?- diagnostic([douleur_epigastrique, nausees]).
%
% Support pedagogique : ne remplace pas un avis medical.

% ---------------------------------------------------------------
% Faits
% ---------------------------------------------------------------

% maladie(Nom, Organe)
maladie(gastrite, estomac).
maladie(ulcere, estomac).

% symptome(Maladie, Symptome)
symptome(gastrite, douleur_epigastrique).
symptome(gastrite, nausees).
symptome(gastrite, vomissements).
symptome(gastrite, ballonnements).
symptome(gastrite, perte_appetit).

symptome(ulcere, douleur_epigastrique).
symptome(ulcere, brulure_estomac).
symptome(ulcere, douleur_nocturne).
symptome(ulcere, nausees).
symptome(ulcere, selles_noires).

% cause(Maladie, Cause)
cause(gastrite, helicobacter_pylori).
cause(gastrite, anti_inflammatoires).
cause(gastrite, alcool).

cause(ulcere, helicobacter_pylori).
cause(ulcere, anti_inflammatoires).

% examen(Maladie, Examen)
examen(gastrite, fibroscopie).
examen(ulcere, fibroscopie).
examen(ulcere, biopsie).

% traitement(Maladie, Traitement)
traitement(gastrite, antiacides).
traitement(gastrite, arret_anti_inflammatoires).

traitement(ulcere, inhibiteurs_pompe_protons).
traitement(ulcere, antibiotiques).

% complication(Maladie, Complication)
complication(gastrite, ulcere).
complication(ulcere, hemorragie_digestive).
complication(ulcere, perforation).

% ---------------------------------------------------------------
% Regles
% ---------------------------------------------------------------

% Quelles maladies ont ce symptome ?
%   ?- maladies_avec_symptome(nausees, L).
maladies_avec_symptome(Symptome, Maladies) :-
    findall(M, symptome(M, Symptome), Maladies).

% Nombre de symptomes d'une maladie.
nb_symptomes(Maladie, N) :-
    findall(S, symptome(Maladie, S), Liste),
    length(Liste, N).

% Score d'une maladie : pourcentage de ses symptomes que le patient a.
score(Maladie, SymptomesPatient, Score) :-
    findall(S, (symptome(Maladie, S), member(S, SymptomesPatient)), Communs),
    length(Communs, Nb),
    nb_symptomes(Maladie, Total),
    Score is 100 * Nb / Total.

% Diagnostic : affiche le score de chaque maladie.
%   ?- diagnostic([douleur_epigastrique, nausees]).
diagnostic(SymptomesPatient) :-
    forall(maladie(M, _),
           ( score(M, SymptomesPatient, Score),
             format("~w : ~0f %~n", [M, Score]) )).

% Fiche complete d'une maladie.
%   ?- fiche(ulcere).
fiche(Maladie) :-
    maladie(Maladie, Organe),
    findall(S, symptome(Maladie, S), Symptomes),
    findall(C, cause(Maladie, C), Causes),
    findall(E, examen(Maladie, E), Examens),
    findall(T, traitement(Maladie, T), Traitements),
    findall(C, complication(Maladie, C), Complications),
    format("Maladie      : ~w (~w)~n", [Maladie, Organe]),
    format("Symptomes    : ~w~n", [Symptomes]),
    format("Causes       : ~w~n", [Causes]),
    format("Examens      : ~w~n", [Examens]),
    format("Traitements  : ~w~n", [Traitements]),
    format("Complications: ~w~n", [Complications]).
