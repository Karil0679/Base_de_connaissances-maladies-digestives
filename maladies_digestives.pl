% ============================================================
% Projet de programmation logique - SWI-Prolog
% Groupe 4 : base de connaissances "maladies digestives"
% Chef de groupe : TCHAKOUNTE NYAMSI KARIL
%
% ATTENTION : outil exclusivement pedagogique. Il ne remplace pas
% un medecin et ne doit jamais servir a prendre en charge un vrai
% patient. Les examens proposes ne sont PAS des prescriptions.
% ============================================================

:- dynamic symptome/1.
:- discontiguous regle/4.
:- discontiguous examen/4.

% ------------------------------------------------------------
% 1. FORMAT DES CONNAISSANCES
% ------------------------------------------------------------
% symptome(S)                      : fait saisi pour le patient fictif
%                                    (symptome, signe ou resultat d'examen)
% regle(Id, Maladie, Conditions, Sources)
%     SI toutes les Conditions sont vraies ALORS Maladie est une hypothese.
%     Une condition peut etre S ou non(S) (S absent).
% examen(Maladie, Examen, Objectif, Sources)
% signe_gravite(Signe, Explication, Sources)
% source(Id, Reference)
%
% Remarque : ce format est a aligner avec celui defini par le groupe 1.

% ------------------------------------------------------------
% 2. SOURCES
% ------------------------------------------------------------
source(oms_diarrhee,  'OMS - Maladies diarrheiques (aide-memoire)').
source(oms_cholera,   'OMS - Cholera (aide-memoire)').
source(oms_hepatiteA, 'OMS - Hepatite A (aide-memoire)').
source(harrison,      'Harrison - Principes de medecine interne, 21e ed., McGraw-Hill, 2022').
source(chey2017,      'Chey WD et al. ACG Clinical Guideline: Treatment of Helicobacter pylori infection. Am J Gastroenterol 2017;112:212-239').
source(laine2021,     'Laine L et al. ACG Clinical Guideline: Upper GI and Ulcer Bleeding. Am J Gastroenterol 2021;116:899-917').
source(katz2022,      'Katz PO et al. ACG Clinical Guideline for the Diagnosis and Management of GERD. Am J Gastroenterol 2022;117:27-56').
source(alvarado1986,  'Alvarado A. A practical score for the early diagnosis of acute appendicitis. Ann Emerg Med 1986;15:557-564').
source(wses2020,      'Di Saverio S et al. WSES Jerusalem guidelines 2020 on acute appendicitis. World J Emerg Surg 2020;15:27').
source(easl2016,      'EASL Clinical Practice Guidelines on the prevention, diagnosis and treatment of gallstones. J Hepatol 2016;65:146-181').
source(tokyo2018,     'Yokoe M et al. Tokyo Guidelines 2018: diagnostic criteria and severity grading of acute cholecystitis. J Hepatobiliary Pancreat Sci 2018;25:41-54').

% ------------------------------------------------------------
% 3. MALADIES ETUDIEES
% ------------------------------------------------------------
maladie(gastro_enterite_aigue,  'Gastro-enterite aigue').
maladie(cholera,                'Cholera').
maladie(ulcere_gastroduodenal,  'Ulcere gastro-duodenal').
maladie(rgo,                    'Reflux gastro-oesophagien (RGO)').
maladie(hepatite_virale_a,      'Hepatite virale A').
maladie(appendicite_aigue,      'Appendicite aigue').
maladie(lithiase_biliaire,      'Lithiase biliaire (colique hepatique)').
maladie(cholecystite_aigue,     'Cholecystite aigue').

% ------------------------------------------------------------
% 4. REGLES SI... ALORS...
% ------------------------------------------------------------

% --- Gastro-enterite aigue ---
regle(r01, gastro_enterite_aigue,
      [diarrhee_aigue, vomissements], [oms_diarrhee, harrison]).
regle(r02, gastro_enterite_aigue,
      [diarrhee_aigue, fievre, douleurs_abdominales], [oms_diarrhee, harrison]).
regle(r03, gastro_enterite_aigue,
      [diarrhee_aigue, contact_cas_similaires], [oms_diarrhee]).
regle(r04, gastro_enterite_aigue,
      [diarrhee_aigue, aliment_ou_eau_suspect, nausees], [oms_diarrhee, harrison]).
regle(r05, gastro_enterite_aigue,
      [diarrhee_aigue, selles_sanglantes, fievre], [oms_diarrhee, harrison]).

% --- Cholera ---
regle(r06, cholera,
      [diarrhee_aqueuse_abondante, vomissements, deshydratation], [oms_cholera]).
regle(r07, cholera,
      [diarrhee_aqueuse_abondante, selles_eau_de_riz], [oms_cholera]).
regle(r08, cholera,
      [diarrhee_aigue, zone_epidemique_cholera, deshydratation, non(fievre)], [oms_cholera]).
regle(r09, cholera,
      [diarrhee_aigue, vibrio_cholerae_isole], [oms_cholera]).

% --- Ulcere gastro-duodenal ---
regle(r10, ulcere_gastroduodenal,
      [douleur_epigastrique, douleur_rythmee_par_repas], [harrison]).
regle(r11, ulcere_gastroduodenal,
      [douleur_epigastrique, douleur_nocturne, soulagee_par_alimentation], [harrison]).
regle(r12, ulcere_gastroduodenal,
      [douleur_epigastrique, prise_ains], [harrison, chey2017]).
regle(r13, ulcere_gastroduodenal,
      [douleur_epigastrique, test_h_pylori_positif], [chey2017]).
regle(r14, ulcere_gastroduodenal,
      [douleur_epigastrique, endoscopie_ulcere_visible], [harrison, chey2017]).
regle(r15, ulcere_gastroduodenal,
      [douleur_epigastrique, melena], [laine2021, harrison]).
regle(r16, ulcere_gastroduodenal,
      [douleur_epigastrique, hematemese], [laine2021, harrison]).

% --- Reflux gastro-oesophagien ---
regle(r17, rgo,
      [pyrosis, regurgitations_acides], [katz2022]).
regle(r18, rgo,
      [pyrosis, aggrave_allonge_ou_penche], [katz2022, harrison]).
regle(r19, rgo,
      [pyrosis, bonne_reponse_ipp], [katz2022]).
regle(r20, rgo,
      [pyrosis, toux_chronique, enrouement], [katz2022]).
regle(r21, rgo,
      [pyrosis, endoscopie_oesophagite], [katz2022]).

% --- Hepatite virale A ---
regle(r22, hepatite_virale_a,
      [ictere, urines_foncees, selles_decolorees], [oms_hepatiteA, harrison]).
regle(r23, hepatite_virale_a,
      [ictere, fievre, nausees, anorexie], [oms_hepatiteA, harrison]).
regle(r24, hepatite_virale_a,
      [ictere, aliment_ou_eau_suspect, fatigue], [oms_hepatiteA]).
regle(r25, hepatite_virale_a,
      [ictere, transaminases_elevees, fievre], [harrison]).
regle(r26, hepatite_virale_a,
      [ictere, igm_vha_positif], [oms_hepatiteA, harrison]).

% --- Appendicite aigue ---
regle(r27, appendicite_aigue,
      [douleur_fosse_iliaque_droite, fievre, nausees], [alvarado1986, wses2020]).
regle(r28, appendicite_aigue,
      [douleur_migratrice_fid, anorexie], [alvarado1986]).
regle(r29, appendicite_aigue,
      [douleur_fosse_iliaque_droite, defense_fosse_iliaque_droite], [alvarado1986, wses2020]).
regle(r30, appendicite_aigue,
      [douleur_fosse_iliaque_droite, vomissements, hyperleucocytose], [alvarado1986]).
regle(r31, appendicite_aigue,
      [douleur_fosse_iliaque_droite, scanner_appendice_inflamme], [wses2020]).

% --- Lithiase biliaire ---
regle(r32, lithiase_biliaire,
      [douleur_hypochondre_droit, nausees, apres_repas_gras], [easl2016, harrison]).
regle(r33, lithiase_biliaire,
      [douleur_hypochondre_droit, douleur_irradiant_epaule_droite], [easl2016, harrison]).
regle(r34, lithiase_biliaire,
      [douleur_hypochondre_droit, echo_calcul_vesiculaire], [easl2016]).

% --- Cholecystite aigue ---
regle(r35, cholecystite_aigue,
      [douleur_hypochondre_droit, fievre, signe_de_murphy], [tokyo2018]).
regle(r36, cholecystite_aigue,
      [douleur_hypochondre_droit, signe_de_murphy, hyperleucocytose], [tokyo2018]).
regle(r37, cholecystite_aigue,
      [signe_de_murphy, echo_paroi_vesiculaire_epaissie], [tokyo2018]).

% ------------------------------------------------------------
% 5. EXAMENS COMPLEMENTAIRES (a soumettre a un professionnel de sante)
% ------------------------------------------------------------
examen(gastro_enterite_aigue, ionogramme_sanguin,
       'Rechercher un trouble hydro-electrolytique en cas de deshydratation', [oms_diarrhee]).
examen(gastro_enterite_aigue, coproculture,
       'Identifier le germe si fievre, selles sanglantes ou forme prolongee', [oms_diarrhee, harrison]).

examen(cholera, coproculture_ou_test_rapide_vibrio,
       'Confirmer la presence de Vibrio cholerae', [oms_cholera]).
examen(cholera, ionogramme_sanguin,
       'Evaluer la deshydratation et les pertes electrolytiques', [oms_cholera]).

examen(ulcere_gastroduodenal, endoscopie_digestive_haute,
       'Visualiser l''ulcere et faire des biopsies', [harrison, chey2017]).
examen(ulcere_gastroduodenal, test_h_pylori,
       'Rechercher Helicobacter pylori (test respiratoire a l''uree ou antigene fecal)', [chey2017]).
examen(ulcere_gastroduodenal, nfs,
       'Rechercher une anemie en cas de saignement', [laine2021]).

examen(rgo, essai_ipp,
       'Evaluer la reponse a un traitement d''epreuve par inhibiteur de la pompe a protons', [katz2022]).
examen(rgo, endoscopie_digestive_haute,
       'A discuter si signes d''alarme ou absence d''amelioration', [katz2022]).

examen(hepatite_virale_a, igm_anti_vha,
       'Confirmer une infection recente par le virus de l''hepatite A', [oms_hepatiteA]).
examen(hepatite_virale_a, bilan_hepatique,
       'Doser transaminases et bilirubine ; evaluer la fonction hepatique (TP)', [harrison]).

examen(appendicite_aigue, nfs_crp,
       'Rechercher un syndrome inflammatoire', [alvarado1986, wses2020]).
examen(appendicite_aigue, echographie_abdominale,
       'Imagerie de premiere intention (surtout chez l''enfant et la femme jeune)', [wses2020]).
examen(appendicite_aigue, scanner_abdominal,
       'Confirmer le diagnostic en cas de doute', [wses2020]).

examen(lithiase_biliaire, echographie_abdominale,
       'Visualiser les calculs vesiculaires', [easl2016]).
examen(lithiase_biliaire, bilan_hepatique,
       'Rechercher une cholestase (bilirubine, GGT, PAL)', [easl2016]).

examen(cholecystite_aigue, echographie_abdominale,
       'Rechercher epaississement de la paroi et calcul bloque', [tokyo2018]).
examen(cholecystite_aigue, nfs_crp,
       'Rechercher un syndrome inflammatoire', [tokyo2018]).

% ------------------------------------------------------------
% 6. SIGNES DE GRAVITE (pour le module "urgence")
% ------------------------------------------------------------
signe_gravite(deshydratation_severe,
              'Risque de choc hypovolemique : urgence', [oms_diarrhee, oms_cholera]).
signe_gravite(hematemese,
              'Hemorragie digestive haute : urgence', [laine2021]).
signe_gravite(melena,
              'Saignement digestif haut probable : urgence', [laine2021]).
signe_gravite(contracture_abdominale,
              'Evoque une peritonite : urgence chirurgicale', [wses2020, harrison]).
signe_gravite(triade_de_charcot,
              'Fievre + ictere + douleur de l''hypochondre droit : angiocholite, urgence', [harrison]).
signe_gravite(confusion_avec_ictere,
              'Possible insuffisance hepatique aigue : urgence', [harrison]).
signe_gravite(dysphagie,
              'Signe d''alarme digestif : exploration necessaire', [katz2022]).
signe_gravite(amaigrissement_inexplique,
              'Signe d''alarme digestif : exploration necessaire', [katz2022]).

% ------------------------------------------------------------
% 7. PREDICATS DE RAISONNEMENT (version locale, pour tester)
%    Le vrai moteur d'inference est realise par le groupe 5.
% ------------------------------------------------------------

condition_vraie(non(S)) :- !, \+ symptome(S).
condition_vraie(S)      :- symptome(S).

regle_declenchee(Id, Maladie) :-
    regle(Id, Maladie, Conditions, _),
    forall(member(C, Conditions), condition_vraie(C)).

% hypothese(?Maladie, -ListeDesRegles)
hypothese(Maladie, Ids) :-
    setof(Id, regle_declenchee(Id, Maladie), Ids).

hypotheses(Liste) :-
    findall(M-Ids, hypothese(M, Ids), Liste).

% examens_suggeres(+Maladie, -Liste)
examens_suggeres(Maladie, Liste) :-
    findall(E-But, examen(Maladie, E, But, _), Liste).

% signes de gravite presents chez le patient
gravite_presente(Signe) :-
    signe_gravite(Signe, _, _),
    symptome(Signe).

% ------------------------------------------------------------
% 8. AFFICHAGE
% ------------------------------------------------------------
avertissement :-
    format("~n*** OUTIL PEDAGOGIQUE : ne remplace pas un medecin. ***~n"),
    format("Consultez un professionnel de sante. Les examens cites~n"),
    format("ne sont pas des prescriptions.~n~n").

afficher_hypotheses :-
    avertissement,
    forall(gravite_presente(S),
           ( signe_gravite(S, Expl, _),
             format("!!! SIGNE DE GRAVITE : ~w (~w)~n", [S, Expl]) )),
    (   hypotheses(L), L \== []
    ->  forall(member(M-Ids, L),
               ( maladie(M, Nom),
                 format("Hypothese : ~w~n", [Nom]),
                 forall(member(Id, Ids),
                        ( regle(Id, M, Conds, Srcs),
                          format("   regle ~w : SI ~w~n", [Id, Conds]),
                          format("             sources : ~w~n", [Srcs]) )),
                 examens_suggeres(M, Ex),
                 format("   examens a discuter avec un medecin : ~w~n~n", [Ex]) ))
    ;   format("Aucune hypothese avec les informations actuelles.~n"),
        format("Il faut davantage de symptomes ou un avis medical.~n")
    ).

% ------------------------------------------------------------
% 9. SAISIE
% ------------------------------------------------------------
ajouter(S)   :- ( symptome(S) -> true ; assertz(symptome(S)) ).
nouveau_patient :- retractall(symptome(_)).
