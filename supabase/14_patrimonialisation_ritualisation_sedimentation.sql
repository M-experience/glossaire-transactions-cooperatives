-- 14. Patrimonialisation (sens restreint), ritualisation, sédimentation ; facettes de l'organisation (29 novembre 2026)
-- Source : « L'organisation dans la STC » (version du 29 novembre 2026) et instructions associées.

create or replace function pg_temp.cid(s text) returns uuid language sql as $$ select id from concept where slug = s $$;
create or replace function pg_temp.rel(s text, t text, c text, com text default null, o int default 1) returns void language sql as $$
  insert into relation (source_id, cible_id, type_slug, commentaire, ordre)
  select pg_temp.cid(s), pg_temp.cid(c), t, com, o
  where pg_temp.cid(s) is not null and pg_temp.cid(c) is not null
    and not exists (select 1 from relation x where x.source_id = pg_temp.cid(s) and x.cible_id = pg_temp.cid(c) and x.type_slug = t)
$$;

-- 1. Sédimentation : la coordination est la valeur une fois sédimentée
update concept set resume = 'Stabilisation de la valeur effectuée par la coopération, qui en fait le contenu des dispositifs de coordination (d''accès, relationnel, interprétatif). Pour les liens, elle va du singulier à l''impersonnel : liens interpersonnels, puis appartenance, puis positions codifiées par un tiers (habitualisation, typification réciproque, institutionnalisation, selon Berger et Luckmann). Chaîne d''ensemble : la coopération produit ; la sédimentation en fait des dispositifs de coordination ; l''organisation institue par la ritualisation et la patrimonialisation.' where slug = 'sedimentation';
update concept set resume = replace(resume, 'Valeur effectuée une fois patrimonialisée', 'Valeur effectuée une fois sédimentée') where slug = 'coordination';
update concept set resume = replace(resume, 'cette valeur patrimonialisée mobilisée comme cadre', 'cette valeur sédimentée mobilisée comme cadre') where slug = 'semiose-praxeologique';
update concept set resume = replace(resume, 'qui contiennent la valeur effectuée patrimonialisée', 'qui contiennent la valeur effectuée sédimentée') where slug = 'dispositif-conversationnel';
update concept set resume = replace(resume, 'Une fois patrimonialisée, cette valeur devient', 'Une fois sédimentée, cette valeur devient') where slug = 'dimensions-de-la-cooperation';
update definition set texte = replace(replace(replace(texte,
   'la valeur une fois patrimonialisée', 'la valeur une fois sédimentée'),
   'une fois patrimonialisée', 'une fois sédimentée'),
   'La valeur effectuée, patrimonialisée, devient', 'La valeur effectuée, sédimentée, devient')
 where texte ilike '%patrimonialis%';
update relation set commentaire = 'La coopération produit la valeur ; la coordination est cette valeur sédimentée, mobilisée comme cadre.' where id = '7b44c3b0-057a-478a-8785-cd632a5eb3aa';
update relation set commentaire = replace(commentaire, 'Une fois patrimonialisé,', 'Une fois sédimenté,') where commentaire like 'Une fois patrimonialisé,%';
update relation set cible_id = pg_temp.cid('sedimentation'), commentaire = 'La valeur effectuée sédimente en dispositifs de coordination.' where id = 'f3c7a050-01ff-4c78-bd3a-be5be07167dd';
update relation set source_id = pg_temp.cid('sedimentation'), commentaire = 'La valeur sédimentée devient le contenu des dispositifs de coordination.' where id = '402eaccb-1787-434f-829c-5739f2af1aec';
update concept_attribut set valeur = replace(valeur, 'patrimonialis', 'sédiment') where valeur ilike '%patrimonialis%';

-- 2. Patrimonialisation : processus de l'organisation, deux formes
update concept set resume = 'Processus de l''organisation, qui institue les dimensions poïétique et territorialisante de la coopération. Elle prend deux formes : la patrimonialisation de l''œuvre, qui constitue un patrimoine d''artefacts (documents, archives, collections, marques, capital dans toutes ses dimensions), et la patrimonialisation du milieu, qui constitue un patrimoine du milieu (maison, local, siège, lieux, ressort, espaces documentaires). Elle ne concerne pas le pôle des selfs, que l''organisation institue par la ritualisation.', statut = 'stabilisé' where slug = 'patrimonialisation';
insert into concept (slug, libelle, famille_slug, resume, statut, ordre) values
 ('patrimonialisation-de-l-oeuvre', 'Patrimonialisation de l''œuvre', 'dynamique-valeur', 'Forme de la patrimonialisation qui constitue un patrimoine d''artefacts : documents, archives, collections, marques, capital dans toutes ses dimensions. Elle institue la dimension poïétique de la coopération.', 'stabilisé', 6),
 ('patrimonialisation-du-milieu', 'Patrimonialisation du milieu', 'dynamique-valeur', 'Forme de la patrimonialisation qui constitue un patrimoine du milieu : maison, local, siège, lieux, ressort, espaces documentaires. Elle institue la dimension territorialisante de la coopération.', 'stabilisé', 7)
on conflict (slug) do nothing;
select pg_temp.rel('patrimonialisation-de-l-oeuvre', 'sous_type_de', 'patrimonialisation', null, 1);
select pg_temp.rel('patrimonialisation-du-milieu', 'sous_type_de', 'patrimonialisation', null, 2);
select pg_temp.rel('patrimonialisation-de-l-oeuvre', 'correspond_a', 'dimension-poietique', 'Institue la dimension poïétique de la coopération.');
select pg_temp.rel('patrimonialisation-du-milieu', 'correspond_a', 'dimension-territorialisante', 'Institue la dimension territorialisante de la coopération.');
select pg_temp.rel('patrimonialisation-de-l-oeuvre', 'mobilise', 'documentarisation');
update relation set source_id = pg_temp.cid('patrimonialisation-de-l-oeuvre'), commentaire = null where id = 'b9bc9e11-d670-42e7-939f-9e832a938328'
  and not exists (select 1 from relation x where x.source_id = pg_temp.cid('patrimonialisation-de-l-oeuvre') and x.cible_id = pg_temp.cid('documentarisation'));
select pg_temp.rel('organisation', 'produit', 'patrimonialisation', 'L''organisation institue par la patrimonialisation.');
select pg_temp.rel('patrimonialisation', 'releve_de', 'semiose-performative', 'Facette performative de l''organisation.');
select pg_temp.rel('patrimonialisation', 'composante_de', 'facettes-de-l-organisation', 'Facette performative.', 2);

-- 3. Ritualisation : constitue et recharge le self collectif
update concept set resume = 'Processus organisationnel qui constitue et recharge le self collectif (un nom, une identité, un ethos) : assemblées, fêtes, cérémonies, concerts, repas de famille. Elle institue la dimension subjectivante de la coopération et s''appuie sur les conversations rituelles. Dans la communication orale, elle est aussi le pendant de la documentarisation, en l''absence de support pérenne.' where slug = 'ritualisation';
select pg_temp.rel('ritualisation', 'produit', 'self-collectif', 'Constitue et recharge le self collectif : nom, identité, ethos.');
select pg_temp.rel('ritualisation', 'mobilise', 'conversation-rituelle', 'Elle s''appuie sur les conversations rituelles.');
select pg_temp.rel('ritualisation', 'correspond_a', 'dimension-subjectivante', 'Institue la dimension subjectivante de la coopération.');
select pg_temp.rel('organisation', 'produit', 'ritualisation', 'L''organisation institue par la ritualisation.');
select pg_temp.rel('ritualisation', 'composante_de', 'facettes-de-l-organisation', 'Facette performative.', 1);
insert into concept_attribut (concept_id, attribut, valeur, ordre) select pg_temp.cid(s), 'aussi_sous', 'facettes-de-l-organisation', 98 from (values ('ritualisation'),('patrimonialisation')) x(s)
 on conflict (concept_id, attribut) do update set valeur = excluded.valeur;

-- 4. Facettes de l'organisation
update concept set resume = 'Comme la coopération et la coordination, l''organisation se caractérise selon les trois facettes de la sémiose. Elles répondent à trois questions, valables pour toute organisation (famille, communauté, public d''un artiste, entreprise). Performative : qu''est-ce qui se conserve et se transmet au nom du collectif ? La ritualisation du self collectif et la patrimonialisation de l''œuvre et du milieu. Narrative : quelles positions le collectif occupe-t-il, quel parcours traverse-t-il, quelles places fixe-t-il ? Cognitive : au nom de quoi l''ensemble est-il tenu pour légitime ?' where slug = 'facettes-de-l-organisation';
update concept set resume = 'Facette narrative de l''organisation. Le self collectif se constitue par la ritualisation (facette performative) et occupe des positions dans la facette narrative : commanditaire, entrepreneur, bénéficiaire ou évaluateur dans d''autres transactions. Il traverse son propre parcours : un engagement fondateur, des moyens, une activité, des moments de bilan. En son sein, il fixe durablement des places impersonnelles, qui ne dépendent plus des personnes qui les occupent.' where slug = 'self-collectif';
update relation set commentaire = 'Facette narrative : il y occupe des positions.' where type_slug = 'composante_de' and source_id = pg_temp.cid('self-collectif') and cible_id = pg_temp.cid('facettes-de-l-organisation');
update relation set ordre = 3 where type_slug = 'composante_de' and source_id = pg_temp.cid('self-collectif') and cible_id = pg_temp.cid('facettes-de-l-organisation');
update relation set ordre = 4 where type_slug = 'composante_de' and source_id = pg_temp.cid('registres-de-legitimation') and cible_id = pg_temp.cid('facettes-de-l-organisation');
update concept set resume = 'Facette cognitive de l''organisation : ce au nom de quoi le collectif est reconnu, selon les registres de la sémiose cognitive. Sensible : attachement, émotion partagée, présence incarnée. Pratique : coutumes, règles partagées. Conceptuel : droit, doctrines, récits fondateurs, autorité d''une œuvre. Ils sont proches des légitimités charismatique, traditionnelle et rationnelle-légale de Weber, sans la problématique de la domination.' where slug = 'registres-de-legitimation';
insert into concept_attribut (concept_id, attribut, valeur, ordre) select pg_temp.cid('registres-de-legitimation'), 'synonymes', 'formes de légitimité', 0
 on conflict (concept_id, attribut) do update set valeur = excluded.valeur;
update concept set resume = 'Registre de légitimation sensible : attachement, émotion partagée, présence incarnée ; il recoupe la légitimité charismatique de Weber.' where slug = 'legitimite-sensible';
update concept set resume = 'Registre de légitimation pratique : coutumes, règles partagées ; il recoupe la légitimité traditionnelle de Weber.' where slug = 'legitimite-pratique';
update concept set resume = 'Registre de légitimation conceptuel : droit, doctrines, récits fondateurs, autorité d''une œuvre ; il recoupe la légitimité rationnelle-légale de Weber.' where slug = 'legitimite-conceptuelle';
update relation set commentaire = 'Facette performative : ce qui s''effectue dans chaque pôle (valeur effectuée ; dispositifs ; ritualisation et patrimonialisation).' where id = '1b4542b8-bcf6-4d84-b5cd-cfe5b88d70f9';

-- 5. Libellés
update concept set libelle = 'Fonctions des conversations et de leurs dispositifs',
  resume = 'Côté organisation, les conversations et leurs dispositifs exercent trois fonctions, qui caractérisent les trois dimensions de l''organisation : inscription (dimension primaire), appartenance (dimension secondaire), position et interface (dimension tertiaire). Elles ne sont pas des sous-types du dispositif conversationnel, dont les composantes restent l''accès, le relationnel et l''interprétatif.'
  where slug = 'fonctions-du-dispositif';
update concept set resume = replace(resume, 'Fonction du dispositif conversationnel,', 'Fonction des conversations et de leurs dispositifs,') where slug in ('fonction-inscription', 'fonction-appartenance', 'fonction-position-interface');
update concept set libelle = 'Régime de coopération',
  resume = 'Gradient propre à la coopération, qui mesure la convergence des valeurs visées par les partenaires. Trois repères : régimes contributif, concurrentiel, antagoniste. Il traverse les modes de coopération ; une même conversation peut changer de régime.'
  where slug = 'gradient-de-convergence';
update concept_attribut set valeur = 'gradient du régime de coopération, gradient de convergence des valeurs visées' where attribut = 'synonymes' and concept_id = pg_temp.cid('gradient-de-convergence');
update famille set description = 'De la valeur visée à la valeur effectuée, sa sédimentation en dispositifs, son institution par l''organisation (ritualisation, patrimonialisation), et la circulation des liens' where slug = 'dynamique-valeur';

-- 6. Traductions devenues inexactes
delete from traduction where table_nom = 'concept' and champ in ('resume', 'libelle') and cle in (
 'sedimentation','coordination','semiose-praxeologique','dispositif-conversationnel','dimensions-de-la-cooperation','patrimonialisation','ritualisation',
 'facettes-de-l-organisation','self-collectif','registres-de-legitimation','legitimite-sensible','legitimite-pratique','legitimite-conceptuelle',
 'fonctions-du-dispositif','fonction-inscription','fonction-appartenance','fonction-position-interface','gradient-de-convergence');
delete from traduction where table_nom = 'famille' and cle = 'dynamique-valeur';
