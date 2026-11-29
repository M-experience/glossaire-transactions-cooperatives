-- 11. Coopération, coordination et organisation (textes du 29 novembre 2026)
-- Sources : « Coopération, coordination et organisation dans la STC », « La coopération dans la STC »,
-- « Les trois modes de coordination dans la STC », « L'organisation dans la STC »,
-- « La sémiose praxéologique dans la STC ».

create or replace function pg_temp.cid(s text) returns uuid language sql as $$ select id from concept where slug = s $$;
create or replace function pg_temp.rel(s text, t text, c text, com text default null) returns void language sql as $$
  insert into relation (source_id, cible_id, type_slug, commentaire, ordre)
  select pg_temp.cid(s), pg_temp.cid(c), t, com, 1
  where pg_temp.cid(s) is not null and pg_temp.cid(c) is not null
    and not exists (select 1 from relation x where x.source_id = pg_temp.cid(s) and x.cible_id = pg_temp.cid(c) and x.type_slug = t)
$$;
create or replace function pg_temp.c(s text, l text, f text, r text, st text, o int default 50) returns void language sql as $$
  insert into concept (slug, libelle, famille_slug, resume, statut, ordre) values (s, l, f, r, st, o)
  on conflict (slug) do update set libelle = excluded.libelle, famille_slug = excluded.famille_slug, resume = excluded.resume, statut = excluded.statut
$$;

-- 1. Familles
insert into famille (slug, libelle, description, ordre) values
 ('mode-cooperation', 'Modes de coopération', 'Trois modes selon ce qui est spécifié à l''avance : le procédé, le produit, ou rien', 13),
 ('dynamique-valeur', 'Valeur, patrimonialisation et légitimité', 'De la valeur visée à la valeur effectuée, sa patrimonialisation en dispositifs, sa légitimation par l''organisation, et la circulation des liens', 21)
on conflict (slug) do nothing;
update famille set libelle = 'Gradients de l''action collective',
  description = 'Variables transversales : convergence des valeurs visées (coopération), couplage (coordination), explicitation (organisation), autorité (les trois pôles)'
  where slug = 'gradient-autorite';
update famille set libelle = 'Positions narratives',
  description = 'Cinq positions du processus de valeur, transposées du schéma de Greimas (rôles transactionnels)'
  where slug = 'role';

-- 2. Les trois pôles de la sémiose praxéologique
update concept set resume = 'Porte sur l''action collective. Trois pôles : la coopération, qui produit la valeur ; la coordination, qui est cette valeur patrimonialisée mobilisée comme cadre, et le travail d''articulation qui l''actualise ; l''organisation, qui particularise une configuration institutionnelle. La conversation est au centre, reliée aux trois pôles dans les deux sens. Les facettes performative, narrative et cognitive caractérisent chacun des pôles.' where slug = 'semiose-praxeologique';

update concept set resume = 'Produit la valeur, de la valeur visée à la valeur effectuée, dans l''œuvre, les selfs et le milieu. Trois modes selon ce qui est spécifié à l''avance : procédural, par spécification, exploratoire. Variable transversale : le gradient de convergence des valeurs visées (régimes contributif, concurrentiel, antagoniste) ; coopérer ne veut pas dire s''entendre.' where slug = 'cooperation';

update concept set resume = 'Valeur effectuée une fois patrimonialisée, mobilisée comme cadre de nouvelles coopérations, et travail d''articulation qui l''actualise dans les conversations. Elle règle qui accède à qui et à quoi, qui occupe quelle position, comment chacun lit la situation. Deux faces : les gestes d''articulation (communication coordinatrice) et la fonction de cadrage (dispositif conversationnel). Trois logiques : par l''accès spatio-temporel, relationnelle, interprétative. Variable transversale : le gradient de couplage.' where slug = 'coordination';

update concept set resume = 'Particularise une configuration institutionnelle, qui légitime l''agencement collectif ; ce faisant, elle stabilise la coopération et la coordination, et institue les positions qui les cadrent. Son apport propre est la légitimité. Toute organisation pondère trois dimensions (primaire, secondaire, tertiaire), et se place sur le gradient d''explicitation.' where slug = 'organisation';

update concept set resume = 'Communication par laquelle la coopération se joue dans les conversations, à côté de la communication coordinatrice et de la communication organisante.' where slug = 'communication-cooperante';
update concept set resume = 'Communication par laquelle l''organisation se joue dans les conversations : ordinaires dans la dimension primaire, de participation dans la dimension secondaire, rituelles dans la dimension tertiaire, où elles font exister les positions et rechargent leur valeur instituée.' where slug = 'communication-organisante';
update concept set resume = 'Gestes d''articulation dans les conversations : proposer un rendez-vous, donner la parole, répartir une tâche, rappeler une procédure, signaler l''état d''un travail. Travail d''articulation au sens de Strauss, puis de Schmidt et Bannon.' where slug = 'communication-coordinatrice';
update concept set resume = 'Degré de transformation effective des termes d''une conversation. Il varie selon l''engagement des participants, la transformation de leur relation, la construction d''un sens partagé et les conséquences de l''échange sur les artefacts et le milieu. La coopération est d''autant plus axiogène qu''il est élevé ; il ordonne les modes de coopération, du plus reproductif au plus créateur.' where slug = 'intensite-transactionnelle';

update relation set type_slug = 'pole_de' where type_slug = 'composante_de'
  and cible_id = pg_temp.cid('semiose-praxeologique') and source_id in (pg_temp.cid('cooperation'), pg_temp.cid('coordination'), pg_temp.cid('organisation'));
update relation set commentaire = 'La coopération produit la valeur ; la coordination est cette valeur patrimonialisée, mobilisée comme cadre.'
  where type_slug = 'distingue_de' and source_id = pg_temp.cid('coordination') and cible_id = pg_temp.cid('cooperation');
update relation set commentaire = 'L''organisation légitime : elle rend les dispositifs de coordination légitimes et durables à l''échelle de l''agencement collectif ; la légitimité d''une procédure relève de l''organisation.'
  where type_slug = 'distingue_de' and source_id = pg_temp.cid('coordination') and cible_id = pg_temp.cid('organisation');
update relation set commentaire = 'L''organisation particularise une configuration institutionnelle, qui légitime l''agencement collectif.'
  where source_id = pg_temp.cid('configuration-institutionnelle') and cible_id = pg_temp.cid('organisation');
select pg_temp.rel('semiose-performative', 'caracterise', 'semiose-praxeologique', 'Ce qui se dépose dans chacun des trois pôles.');
select pg_temp.rel('semiose-narrative', 'caracterise', 'semiose-praxeologique', 'Les positions et les moments dans chacun des trois pôles.');
select pg_temp.rel('semiose-cognitive', 'caracterise', 'semiose-praxeologique', 'Les registres de la lecture dans chacun des trois pôles.');
select pg_temp.rel('cooperation', 'distingue_de', 'organisation', 'La coopération produit ; l''organisation légitime.');

-- 3. Valeur, patrimonialisation et légitimité
select pg_temp.c('valeur-visee', 'Valeur visée', 'dynamique-valeur', 'Valeur anticipée au départ d''une coopération (notée Ca, d''après la théorie C-K de Hatchuel). Elle est héritée, portée par les dispositifs de coordination, ou formulée à l''engagement.', 'stabilisé', 1);
select pg_temp.c('valeur-visee-heritee', 'Valeur visée héritée', 'dynamique-valeur', 'Valeur visée portée par les dispositifs de coordination : une procédure, une spécification, une norme de qualité ou un rôle anticipent la valeur attendue.', 'stabilisé', 2);
select pg_temp.c('valeur-visee-formulee', 'Valeur visée formulée', 'dynamique-valeur', 'Valeur visée formulée à l''engagement d''une coopération donnée. Les modes de coopération se lisent par son rapport à la valeur visée héritée.', 'stabilisé', 3);
select pg_temp.c('valeur-effectuee', 'Valeur effectuée', 'dynamique-valeur', 'Valeur produite par la coopération (notée Va), déposée dans l''œuvre (création), les selfs (subjectivation) et le milieu (territorialisation).', 'stabilisé', 4);
select pg_temp.c('patrimonialisation', 'Patrimonialisation', 'dynamique-valeur', 'Stabilisation de la valeur effectuée, selon les trois pôles de la subjectivation, du milieu et de l''artefact (inscription, documentarisation). Elle fait de la valeur le contenu des dispositifs de coordination, qui cadrent les coopérations suivantes : boucle de production, patrimonialisation et cadrage.', 'stabilisé', 5);
select pg_temp.c('patrimonialisation-legitimee', 'Patrimonialisation légitimée', 'dynamique-valeur', 'Ce que produit l''organisation (facette performative), dans trois pôles : le self collectif (identité, nom, ethos) ; le patrimoine, au sens du capital dans toutes ses dimensions, dont le patrimoine documentaire ; le territoire, institutionnel et documentaire.', 'en discussion', 6);
select pg_temp.c('self-collectif', 'Self collectif', 'dynamique-valeur', 'L''agencement collectif devenu self, avec son propre parcours (facette narrative de l''organisation) : la fondation comme engagement, les moyens comme compétence, l''activité comme performance, la reddition de comptes comme bilan.', 'en discussion', 7);
select pg_temp.c('formes-de-legitimite', 'Formes de légitimité', 'dynamique-valeur', 'Facette cognitive de l''organisation : légitimité sensible (attachement, ethos, présence incarnée), pratique (coutumes, règles typifiées) ou conceptuelle (droit, doctrines, récits fondateurs). Proches des types de Weber, sans la problématique de la domination ; d''abord des formes de légitimité de l''autorité.', 'en discussion', 8);
select pg_temp.c('legitimite-sensible', 'Légitimité sensible', 'dynamique-valeur', 'Attachement, ethos, présence incarnée ; proche de la légitimité charismatique de Weber.', 'en discussion', 9);
select pg_temp.c('legitimite-pratique', 'Légitimité pratique', 'dynamique-valeur', 'Coutumes, règles typifiées ; proche de la légitimité traditionnelle de Weber.', 'en discussion', 10);
select pg_temp.c('legitimite-conceptuelle', 'Légitimité conceptuelle', 'dynamique-valeur', 'Droit, doctrines, récits fondateurs ; proche de la légitimité rationnelle-légale de Weber.', 'en discussion', 11);
select pg_temp.c('boucle-sedimentation-actualisation', 'Boucle de sédimentation et d''actualisation', 'dynamique-valeur', 'Circulation des trois types de lien. Sédimentation : des liens interpersonnels répétés se généralisent en appartenance, des appartenances codifiées par un tiers deviennent des positions. Actualisation : des personnes singulières occupent les positions et y font naître de nouveaux liens. Équivalent de la dualité du structurel de Giddens, avec trois pôles au lieu du couple action et structure.', 'stabilisé', 12);
select pg_temp.c('sedimentation', 'Sédimentation', 'dynamique-valeur', 'Du singulier à l''impersonnel : liens interpersonnels, puis appartenance, puis positions codifiées par un tiers (habitualisation, typification réciproque, institutionnalisation, selon Berger et Luckmann).', 'stabilisé', 13);
select pg_temp.c('actualisation-des-positions', 'Actualisation des positions', 'dynamique-valeur', 'De l''impersonnel au singulier : les positions sont occupées par des personnes qui coopèrent, et ces coopérations font naître de nouveaux liens interpersonnels et affiliatifs.', 'stabilisé', 14);

select pg_temp.rel('valeur-visee-heritee', 'sous_type_de', 'valeur-visee');
select pg_temp.rel('valeur-visee-formulee', 'sous_type_de', 'valeur-visee');
select pg_temp.rel('valeur-visee', 'precede', 'valeur-effectuee', 'La coopération va de la valeur visée à la valeur effectuée.');
select pg_temp.rel('cooperation', 'produit', 'valeur-effectuee');
select pg_temp.rel('valeur-effectuee', 'precede', 'patrimonialisation');
select pg_temp.rel('patrimonialisation', 'produit', 'dispositif-conversationnel', 'La valeur patrimonialisée devient le contenu des dispositifs de coordination.');
select pg_temp.rel('patrimonialisation', 'mobilise', 'documentarisation', 'Pôle artefact de la patrimonialisation.');
select pg_temp.rel('dispositif-conversationnel', 'produit', 'valeur-visee-heritee', 'Les dispositifs portent une valeur visée héritée.');
select pg_temp.rel('patrimonialisation-legitimee', 'sous_type_de', 'patrimonialisation');
select pg_temp.rel('organisation', 'produit', 'patrimonialisation-legitimee', 'Facette performative de l''organisation.');
select pg_temp.rel('self-collectif', 'composante_de', 'patrimonialisation-legitimee');
select pg_temp.rel('self-collectif', 'sous_type_de', 'self');
select pg_temp.rel('self-collectif', 'releve_de', 'parcours-narratif', 'Facette narrative de l''organisation.');
select pg_temp.rel('formes-de-legitimite', 'caracterise', 'organisation', 'Facette cognitive de l''organisation.');
select pg_temp.rel('formes-de-legitimite', 'releve_de', 'semiose-cognitive');
select pg_temp.rel('legitimite-sensible', 'sous_type_de', 'formes-de-legitimite');
select pg_temp.rel('legitimite-pratique', 'sous_type_de', 'formes-de-legitimite');
select pg_temp.rel('legitimite-conceptuelle', 'sous_type_de', 'formes-de-legitimite');
select pg_temp.rel('legitimite-sensible', 'correspond_a', 'raison-sensible');
select pg_temp.rel('legitimite-pratique', 'correspond_a', 'raison-pratique');
select pg_temp.rel('legitimite-conceptuelle', 'correspond_a', 'raison-conceptuelle');
select pg_temp.rel('sedimentation', 'composante_de', 'boucle-sedimentation-actualisation');
select pg_temp.rel('actualisation-des-positions', 'composante_de', 'boucle-sedimentation-actualisation');
select pg_temp.rel('sedimentation', 'peut_relancer', 'actualisation-des-positions', 'La boucle : les liens actualisés peuvent à leur tour sédimenter.');
select pg_temp.rel('boucle-sedimentation-actualisation', 'intervient_dans', 'organisation');

-- 4. Modes de coopération
select pg_temp.c('mode-de-cooperation', 'Mode de coopération', 'notion', 'Manière dont la coopération fixe la valeur visée. Trois modes, selon ce qui est spécifié à l''avance (le procédé, le produit, ou rien) et selon le rapport entre valeur visée héritée et valeur visée formulée. Ils vont du plus reproductif au plus créateur, donc selon l''intensité transactionnelle requise.', 'stabilisé', 49);
select pg_temp.rel('mode-de-cooperation', 'composante_de', 'cooperation');
select pg_temp.c('cooperation-procedurale', 'Coopération procédurale', 'mode-cooperation', 'La valeur visée porte sur la manière de faire. Le contrat fixe le procédé, le plus souvent hérité de procédures, de normes ou de savoir-faire ; le bilan juge la conformité au procédé. Exemples : chaîne de montage, protocole de soin, norme de qualité.', 'stabilisé', 1);
select pg_temp.c('cooperation-par-specification', 'Coopération par spécification', 'mode-cooperation', 'La valeur visée porte sur le produit à obtenir. Le contrat fixe une spécification, fonctionnelle plutôt que technique, et laisse le choix des moyens ; le bilan juge la conformité à la spécification. Exemples : maîtrise d''ouvrage et maîtrise d''œuvre, sous-traitance, commande publique.', 'stabilisé', 2);
select pg_temp.c('cooperation-exploratoire', 'Coopération exploratoire', 'mode-cooperation', 'Rien n''est fixé à l''avance : la valeur visée se construit en cours, dans l''espace des concepts de la théorie C-K. Le contrat reste ouvert et se renégocie pendant la performance ; le bilan juge la valeur émergente. Exemples : équipe projet en conception, recherche, atelier de co-design, commun en construction.', 'stabilisé', 3);
select pg_temp.rel('cooperation-procedurale', 'sous_type_de', 'mode-de-cooperation');
select pg_temp.rel('cooperation-par-specification', 'sous_type_de', 'mode-de-cooperation');
select pg_temp.rel('cooperation-exploratoire', 'sous_type_de', 'mode-de-cooperation');
select pg_temp.rel('cooperation-procedurale', 'precede', 'cooperation-par-specification', 'Du plus reproductif au plus créateur.');
select pg_temp.rel('cooperation-par-specification', 'precede', 'cooperation-exploratoire', 'Du plus reproductif au plus créateur.');
select pg_temp.rel('cooperation-procedurale', 'correspond_a', 'typification', 'Affinité, sans identité.');
select pg_temp.rel('cooperation-par-specification', 'correspond_a', 'conceptualisation', 'Affinité, sans identité : spécifications et indicateurs.');
select pg_temp.rel('cooperation-exploratoire', 'correspond_a', 'conscience-mutuelle', 'Affinité, sans identité.');
select pg_temp.rel('cooperation-exploratoire', 'correspond_a', 'synchrone-en-presence', 'Affinité avec l''accès synchrone, sans identité.');

-- 5. Gradients de l'action collective
update concept set resume = 'Distribution de l''autorité : qui peut prescrire, décider ou trancher. Il traverse les trois pôles : il s''attache aux positions narratives (coopération), module la direction, la délégation et le partage (coordination), se légitime et se fixe dans des positions (organisation). Trois repères : hiérarchie, hétérarchie, parité. Un axe qui traverse les formes, et non une forme parmi d''autres (à la différence de Fiske).' where slug = 'gradient-autorite';
update relation set commentaire = 'Le gradient croise les trois formes relationnelles.' where source_id = pg_temp.cid('gradient-autorite') and cible_id = pg_temp.cid('coordination-relationnelle');
select pg_temp.rel('gradient-autorite', 'intervient_dans', 'cooperation', 'S''attache aux positions narratives.');
select pg_temp.rel('gradient-autorite', 'intervient_dans', 'organisation', 'L''organisation le légitime et le fixe dans des positions.');

select pg_temp.c('gradient-de-convergence', 'Gradient de convergence des valeurs visées', 'gradient-autorite', 'Variable transversale propre à la coopération : rapport entre les valeurs que visent les partenaires. Trois repères : régimes contributif, concurrentiel, antagoniste. Il traverse les modes de coopération ; une même conversation peut changer de régime.', 'provisoire', 1);
select pg_temp.rel('gradient-de-convergence', 'caracterise', 'cooperation', 'Variable transversale propre à la coopération.');
update concept set famille_slug = 'gradient-autorite' where slug in ('regime-contributif', 'regime-concurrentiel', 'regime-antagoniste');
update relation set type_slug = 'pole_de', cible_id = pg_temp.cid('gradient-de-convergence')
  where type_slug = 'sous_type_de' and cible_id = pg_temp.cid('cooperation')
    and source_id in (pg_temp.cid('regime-contributif'), pg_temp.cid('regime-concurrentiel'), pg_temp.cid('regime-antagoniste'));
update concept set resume = 'Les partenaires visent une valeur partagée et convergent vers une œuvre commune, comme lorsqu''on rédige un rapport à plusieurs.' where slug = 'regime-contributif';
update concept set resume = 'Les partenaires visent des valeurs rivales sur une valeur rare, selon des règles partagées, comme deux agences sur un appel d''offres.' where slug = 'regime-concurrentiel';
update concept set resume = 'Les partenaires visent des valeurs opposées, mais continuent d''interagir à travers des artefacts communs, comme dans une négociation salariale tendue.' where slug = 'regime-antagoniste';

select pg_temp.c('gradient-de-couplage', 'Gradient de couplage', 'gradient-autorite', 'Variable transversale propre à la coordination : force de l''articulation entre les contributions, à quel point l''activité de l''un contraint celle de l''autre, dans le temps, les positions et la lecture de l''œuvre (loose coupling de Weick, Orton et Weick). Indépendant de l''autorité et de la convergence des valeurs visées.', 'provisoire', 2);
select pg_temp.rel('gradient-de-couplage', 'caracterise', 'coordination', 'Variable transversale propre à la coordination ; traverse les trois logiques.');
select pg_temp.c('couplage-etroit', 'Couplage étroit', 'gradient-autorite', 'Les contributions s''ajustent pas à pas et tout écart se répercute aussitôt : bloc opératoire, régie de direct, quatuor.', 'provisoire', 3);
select pg_temp.c('couplage-lache', 'Couplage lâche', 'gradient-autorite', 'Les contributions restent liées mais disposent de marges ; les ajustements se font à des points de rendez-vous : projet en lots, ouvrage collectif.', 'provisoire', 4);
select pg_temp.c('decouplage', 'Découplage', 'gradient-autorite', 'Les contributions sont indépendantes et ne se rencontrent qu''à l''agrégation ou à l''évaluation : concours, contributions à un commun ouvert.', 'provisoire', 5);
select pg_temp.rel('couplage-etroit', 'pole_de', 'gradient-de-couplage');
select pg_temp.rel('couplage-lache', 'pole_de', 'gradient-de-couplage', 'Repère intermédiaire.');
select pg_temp.rel('decouplage', 'pole_de', 'gradient-de-couplage');
select pg_temp.rel('couplage-etroit', 'oppose_a', 'decouplage');

select pg_temp.c('gradient-d-explicitation', 'Gradient d''explicitation', 'gradient-autorite', 'Variable transversale propre à l''organisation, qui n''en est pas la définition. Formalisation et conscience de la configuration ne se recouvrent pas. Trois repères : tacite, réflexive, formalisée ; il prolonge la distinction entre agencement coutumier et agencement explicitement organisé.', 'provisoire', 6);
select pg_temp.rel('gradient-d-explicitation', 'caracterise', 'organisation', 'Variable transversale propre à l''organisation.');
select pg_temp.c('explicitation-tacite', 'Tacite', 'gradient-autorite', 'La configuration est vécue, sans être thématisée : l''agencement coutumier.', 'provisoire', 7);
select pg_temp.c('explicitation-reflexive', 'Réflexive', 'gradient-autorite', 'La configuration est thématisée, discutée, revendiquée, sans être inscrite.', 'provisoire', 8);
select pg_temp.c('explicitation-formalisee', 'Formalisée', 'gradient-autorite', 'La configuration est inscrite dans des statuts, des règlements, des contrats.', 'provisoire', 9);
select pg_temp.rel('explicitation-tacite', 'pole_de', 'gradient-d-explicitation');
select pg_temp.rel('explicitation-reflexive', 'pole_de', 'gradient-d-explicitation', 'Repère intermédiaire.');
select pg_temp.rel('explicitation-formalisee', 'pole_de', 'gradient-d-explicitation');
select pg_temp.rel('explicitation-tacite', 'oppose_a', 'explicitation-formalisee');

-- 6. Coordination relationnelle : direction, délégation, partage ; les liens passent dans le dispositif relationnel
update concept set resume = 'Distribue entre les partenaires les positions narratives du processus de valeur : commanditaire, entrepreneur, réalisateur, bénéficiaire, évaluateur. Dominante : les selfs (subjectivation). Formes : direction, délégation, partage, selon ce que le commanditaire fait de la position d''entrepreneur. Sens plus restreint que la relational coordination de Gittell.' where slug = 'coordination-relationnelle';

update traduction set cle = 'lien-interpersonnel' where cle = 'coordination-interpersonnelle';
update traduction set cle = 'lien-affiliatif' where cle = 'coordination-affiliative';
update traduction set cle = 'lien-positionnel' where cle = 'coordination-positionnelle';
update concept set slug = 'lien-interpersonnel', libelle = 'Lien interpersonnel', famille_slug = 'dispositif', ordre = 20,
  resume = 'Le rôle s''ajuste à la personne singulière de l''autre, irremplaçable (couple, amitiés intimes, collègues proches). Produit par la coopération et les conversations ordinaires ; l''organisation l''inscrit sans le produire.' where slug = 'coordination-interpersonnelle';
update concept set slug = 'lien-affiliatif', libelle = 'Lien affiliatif', famille_slug = 'dispositif', ordre = 21,
  resume = 'Le rôle découle de la place dans un collectif, y compris le rang que les membres accordent, fondé sur l''estime sociale (Honneth) : équipe, association, leader reconnu. Produit par la participation vécue à la coopération ; l''organisation le reconnaît et le convertit en appartenance.' where slug = 'coordination-affiliative';
update concept set slug = 'lien-positionnel', libelle = 'Lien positionnel', famille_slug = 'dispositif', ordre = 22,
  resume = 'Le rôle est une position préétablie, distribuée par un tiers en vertu de l''autorité du droit, du sacré ou de l''œuvre, occupable par quiconque remplit les conditions (client et fournisseur, usager et agent). Institué par l''organisation, il s''impose à la coopération, qui l''actualise ; il est aussi la sédimentation de liens interpersonnels et affiliatifs.' where slug = 'coordination-positionnelle';
update relation set type_slug = 'composante_de', cible_id = pg_temp.cid('dispositif-relationnel')
  where type_slug = 'sous_type_de' and cible_id = pg_temp.cid('coordination-relationnelle')
    and source_id in (pg_temp.cid('lien-interpersonnel'), pg_temp.cid('lien-affiliatif'), pg_temp.cid('lien-positionnel'));
select pg_temp.rel('cooperation', 'produit', 'lien-interpersonnel');
select pg_temp.rel('cooperation', 'produit', 'lien-affiliatif', 'Par la participation vécue.');
select pg_temp.rel('organisation', 'produit', 'lien-positionnel', 'L''organisation institue le lien positionnel.');
select pg_temp.rel('lien-interpersonnel', 'precede', 'lien-affiliatif', 'Sédimentation : des liens interpersonnels répétés se généralisent en appartenance.');
select pg_temp.rel('lien-affiliatif', 'precede', 'lien-positionnel', 'Sédimentation : des appartenances codifiées par un tiers deviennent des positions.');
select pg_temp.rel('lien-positionnel', 'peut_relancer', 'lien-interpersonnel', 'Actualisation : les positions occupées font naître de nouveaux liens.');

update concept set resume = 'Rassemble les liens interpersonnels, affiliatifs et positionnels que des coopérations antérieures ont produits et que l''organisation a, pour certains, institués, inscrits dans des organigrammes, contrats, statuts, délégations et règles d''appartenance.' where slug = 'dispositif-relationnel';
update concept set resume = 'Contient le milieu que des coopérations antérieures ont produit : lieux et salles, agendas et plannings, outils de visiophonie, messageries, plateformes et espaces documentaires.' where slug = 'dispositif-acces';
update concept set resume = 'Contient les habitudes, les catégories et les concepts que des coopérations antérieures ont produits, inscrits dans des procédures, référentiels, spécifications, tableaux de bord, maquettes et prototypes.' where slug = 'dispositif-interpretatif';
update concept set resume = 'Agencement stabilisé des trois pôles ontologiques, en position de tiers médiateur. Côté coordination, trois composantes (accès, relationnel, interprétatif) qui contiennent la valeur effectuée patrimonialisée et deviennent capacitantes, au sens d''instruments qui perdurent. Côté organisation, trois fonctions : inscription, appartenance, position et interface.' where slug = 'dispositif-conversationnel';
select pg_temp.rel('dispositif-conversationnel', 'correspond_a', 'capacitant', 'Capacitant au sens d''instruments qui perdurent, et non de ressources consommées.');

select pg_temp.c('direction', 'Direction', 'forme-coordination', 'Le commanditaire garde l''engagement et la définition des moyens ; il transfère la seule réalisation et évalue en continu. Le réalisateur dispose d''une marge d''exécution. Figure juridique : le contrat de travail (lien de subordination).', 'stabilisé', 4);
select pg_temp.c('delegation', 'Délégation', 'forme-coordination', 'Le commanditaire transfère l''engagement, donc la position d''entrepreneur ; il retient la définition des fins et l''évaluation au bilan. Le mandataire choisit ses moyens et rend des comptes. Figures juridiques : contrat d''entreprise, mandat. Pose le problème de la théorie de l''agence.', 'stabilisé', 5);
select pg_temp.c('partage', 'Partage', 'forme-coordination', 'Les positions sont tenues en commun ; chacun est co-responsable des fins et des moyens. Figures : pacte, charte, statuts coopératifs. Le cumul, où un même self tient toutes les positions, est un cas limite : il n''y a rien à distribuer.', 'stabilisé', 6);
select pg_temp.rel('direction', 'sous_type_de', 'coordination-relationnelle');
select pg_temp.rel('delegation', 'sous_type_de', 'coordination-relationnelle');
select pg_temp.rel('partage', 'sous_type_de', 'coordination-relationnelle');
select pg_temp.rel('direction', 'mobilise', 'dispositif-relationnel', 'Les formes mobilisent les liens sans les produire.');
select pg_temp.rel('direction', 'correspond_a', 'cooperation-procedurale', 'Affinité, sans identité : type pur.');
select pg_temp.rel('delegation', 'correspond_a', 'cooperation-par-specification', 'Affinité, sans identité : type pur (MOA et MOE, sous-traitance).');
select pg_temp.rel('partage', 'correspond_a', 'cooperation-exploratoire', 'Affinité, sans identité : type pur (équipe projet, commun).');
select pg_temp.rel('direction', 'correspond_a', 'regime-antagoniste', 'Tend vers le régime antagoniste (conflit du travail), sans le déterminer.');
select pg_temp.rel('delegation', 'correspond_a', 'regime-concurrentiel', 'Tend vers la mise en concurrence des mandataires, parfois l''antagonisme.');
select pg_temp.rel('partage', 'correspond_a', 'regime-contributif', 'Tend vers le régime contributif.');

-- 7. Fonctions du dispositif conversationnel (côté organisation)
select pg_temp.c('fonction-inscription', 'Inscription', 'dispositif', 'Fonction du dispositif conversationnel, dimension primaire de l''organisation : le dispositif inscrit le lien interpersonnel dans une durée sociale et matérielle transmissible, sans le produire. Exemples : état civil, régime matrimonial, rituels familiaux.', 'stabilisé', 30);
select pg_temp.c('fonction-appartenance', 'Appartenance', 'dispositif', 'Fonction du dispositif conversationnel, dimension secondaire de l''organisation : le dispositif fait appartenir les partenaires au collectif institué, sans faire exister le lien à la place de la participation vécue. Exemples : statut de membre, contrat de travail, cotisation, fiche de poste.', 'stabilisé', 31);
select pg_temp.c('fonction-position-interface', 'Position et interface', 'dispositif', 'Fonction du dispositif conversationnel, dimension tertiaire de l''organisation : le dispositif fait appel à l''autorité du droit, du sacré ou de l''œuvre pour découper et distribuer des positions préétablies et impersonnelles, occupables par tout partenaire. L''autorité n''y est pas propre : elle y est fixée.', 'stabilisé', 32);
select pg_temp.rel('fonction-inscription', 'face_de', 'dispositif-conversationnel', 'Fonction côté organisation.');
select pg_temp.rel('fonction-appartenance', 'face_de', 'dispositif-conversationnel', 'Fonction côté organisation.');
select pg_temp.rel('fonction-position-interface', 'face_de', 'dispositif-conversationnel', 'Fonction côté organisation.');
select pg_temp.rel('fonction-inscription', 'correspond_a', 'lien-interpersonnel', 'Inscrit un lien que la coopération produit.');
select pg_temp.rel('fonction-appartenance', 'correspond_a', 'lien-affiliatif', 'Reconnaît un lien que la participation produit.');
select pg_temp.rel('fonction-position-interface', 'correspond_a', 'lien-positionnel', 'Institue un lien que la coopération actualise.');
select pg_temp.rel('fonction-inscription', 'correspond_a', 'configuration-primaire');
select pg_temp.rel('fonction-appartenance', 'correspond_a', 'configuration-secondaire');
select pg_temp.rel('fonction-position-interface', 'correspond_a', 'configuration-tertiaire');
select pg_temp.rel('fonction-position-interface', 'correspond_a', 'conversation-rituelle', 'Les conversations rituelles font exister les positions.');
select pg_temp.rel('fonction-inscription', 'intervient_dans', 'boucle-sedimentation-actualisation', 'Les trois fonctions sont les opérateurs de la boucle.');
select pg_temp.rel('fonction-appartenance', 'intervient_dans', 'boucle-sedimentation-actualisation', 'Les trois fonctions sont les opérateurs de la boucle.');
select pg_temp.rel('fonction-position-interface', 'intervient_dans', 'boucle-sedimentation-actualisation', 'Les trois fonctions sont les opérateurs de la boucle.');

-- 8. Positions narratives
update concept set resume = 'Formule le besoin et mandate, à l''engagement ; peut retenir l''évaluation. Destinateur-mandateur chez Greimas.' where slug = 'commanditaire';
update concept set resume = 'Prend en charge la valeur visée et choisit les moyens, à l''engagement. Sujet qui accepte le contrat chez Greimas. La coordination relationnelle se définit par ce que le commanditaire fait de cette position.' where slug = 'entrepreneur';
update concept set resume = 'Accomplit l''œuvre, à la compétence et à la performance (réalisation). Sujet opérateur chez Greimas.' where slug = 'realisateur';
update concept set resume = 'Reçoit l''œuvre, en fait usage et se l''approprie, à la performance (réception). Destinataire chez Greimas.' where slug = 'beneficiaire';
select pg_temp.c('evaluateur', 'Évaluateur', 'role', 'Juge la valeur effectuée au bilan : évaluation et rétribution. Destinateur-judicateur chez Greimas. Il peut être une autorité instituante ou un pair ; un évaluateur tiers (jury, marché, concours) tend vers le régime concurrentiel, mais peut aussi arbitrer.', 'stabilisé', 5);
select pg_temp.rel('evaluateur', 'intervient_dans', 'bilan');
select pg_temp.rel('evaluateur', 'composante_de', 'self-reception');
select pg_temp.rel('coordination-relationnelle', 'mobilise', 'commanditaire', 'Distribue les positions narratives.');

-- 9. Définitions courantes (texte du 29 novembre 2026)
insert into definition (concept_id, texte, version, date_version, est_courante, note)
select pg_temp.cid(s), t, coalesce((select max(version) from definition where concept_id = pg_temp.cid(s)), 0) + 1, date '2026-11-29', true, 'Texte du 29 novembre 2026.'
from (values
 ('cooperation', 'La coopération est l''un des trois pôles de l''action collective, avec la coordination et l''organisation. Elle désigne la manière dont les contributions produisent la valeur, de la valeur visée à la valeur effectuée, dans l''œuvre, les selfs et le milieu. Elle se distingue de la coordination, qui est la valeur une fois patrimonialisée, mobilisée comme cadre de nouvelles coopérations, et le travail d''articulation qui l''actualise ; et de l''organisation, qui particularise une configuration institutionnelle légitimant l''agencement collectif, et stabilise ainsi coopération et coordination. La coopération produit ; la coordination cadre avec ce qui a été produit ; l''organisation légitime.'),
 ('coordination', 'La coordination est l''un des trois pôles de l''action collective, avec la coopération et l''organisation. Elle est la valeur effectuée par la coopération une fois patrimonialisée, mobilisée comme cadre de nouvelles coopérations, et le travail d''articulation qui l''actualise dans les conversations. Elle règle les conditions dans lesquelles les partenaires conduisent ensemble leurs conversations : qui accède à qui et à quoi, qui occupe quelle position, comment chacun lit la situation et les artefacts en jeu. Elle se lit sous deux faces : des gestes d''articulation dans les conversations (communication coordinatrice) et une fonction de cadrage, qui relève d''une approche dispositive (dispositifs d''accès, relationnel et interprétatif). Trois logiques de coordination : par l''accès spatio-temporel, relationnelle et interprétative. Les gestes d''articulation s''appuient sur les dispositifs, et ils les produisent, les entretiennent et les transforment.'),
 ('organisation', 'L''organisation est l''un des trois pôles de l''action collective, avec la coopération et la coordination. Elle particularise une configuration institutionnelle, qui légitime l''agencement collectif ; ce faisant, elle stabilise la coopération et la coordination, et institue les positions qui les cadrent. Son apport propre est la légitimité : les dispositifs de coordination tiennent localement, l''organisation les rend légitimes et durables à l''échelle de l''agencement collectif. Elle n''est pas un type à part : toute organisation est une particularisation d''une configuration institutionnelle, où prédominent certaines fonctions du dispositif conversationnel (inscription, appartenance, position et interface) et certains types de lien (interpersonnel, affiliatif, positionnel), sans exclure les autres.'),
 ('semiose-praxeologique', 'La sémiose praxéologique porte sur l''action collective. Elle a trois pôles : la coopération, qui produit la valeur, de la valeur visée à la valeur effectuée, dans l''œuvre, les selfs et le milieu ; la coordination, qui est cette valeur une fois patrimonialisée, mobilisée comme cadre de nouvelles coopérations, et le travail d''articulation qui l''actualise ; l''organisation, qui particularise une configuration institutionnelle légitimant l''agencement collectif, et stabilise ainsi la coopération et la coordination. La conversation est au centre : faite de gestes matériels et sémiosiques, elle nourrit les trois pôles, qui en retour l''encadrent. Les trois autres sémioses ne sont pas des pôles supplémentaires, mais des facettes qui caractérisent chacun des trois pôles : ce qui se dépose (performative), les positions et les moments (narrative), les registres de la lecture (cognitive).')
) v(s, t)
where not exists (select 1 from definition d where d.concept_id = pg_temp.cid(v.s) and d.date_version = date '2026-11-29');
update definition d set est_courante = false
 where d.date_version < date '2026-11-29' and d.concept_id in (pg_temp.cid('cooperation'), pg_temp.cid('coordination'), pg_temp.cid('organisation'), pg_temp.cid('semiose-praxeologique'));

-- 9 bis. « Mode de coordination » devient « Logique de coordination »
update traduction set cle = 'logique-de-coordination' where cle = 'mode-de-coordination';
update concept set slug = 'logique-de-coordination', libelle = 'Logique de coordination',
  resume = 'Manière dont la coordination règle la conduite commune des conversations. La STC en distingue trois : par l''accès spatio-temporel, relationnelle et interprétative. Chacune a une dominante ontologique, sans exclusivité (le milieu, les selfs, les artefacts médiateurs), mobilise à travers son dispositif une dimension de ce que la coopération a produit, et se décline en trois formes, qui sont des opérations d''articulation et ne s''excluent pas ; les logiques se combinent dans toute situation de coordination.'
  where slug = 'mode-de-coordination';
update famille set libelle = 'Logiques de coordination', description = replace(replace(description, 'modes', 'logiques'), 'Modes', 'Logiques') where slug = 'mode-coordination';
update concept set resume = replace(resume, 'Trois modes de coordination', 'Trois logiques de coordination') where resume like '%Trois modes de coordination%';

-- 10. Traductions devenues inexactes
delete from traduction where table_nom = 'concept' and champ in ('resume', 'libelle') and cle in (
 'semiose-praxeologique','cooperation','coordination','organisation','communication-cooperante','communication-organisante','communication-coordinatrice',
 'intensite-transactionnelle','gradient-autorite','regime-contributif','regime-concurrentiel','regime-antagoniste','coordination-relationnelle',
 'lien-interpersonnel','lien-affiliatif','lien-positionnel','dispositif-relationnel','dispositif-acces','dispositif-interpretatif','dispositif-conversationnel',
 'commanditaire','entrepreneur','realisateur','beneficiaire','logique-de-coordination');
delete from traduction where table_nom = 'famille' and cle = 'mode-coordination';
delete from traduction where table_nom = 'famille' and cle in ('gradient-autorite', 'role');
