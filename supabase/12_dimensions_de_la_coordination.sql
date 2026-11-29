-- 12. « Mode de coordination » devient « dimension de la coordination » (29 novembre 2026)
-- Source : « Les trois dimensions de la coordination dans la STC ».

create or replace function pg_temp.cid(s text) returns uuid language sql as $$ select id from concept where slug = s $$;

-- 1. L'entrée et sa famille
update traduction set cle = 'dimensions-de-la-coordination' where cle = 'mode-de-coordination';
update concept set slug = 'dimensions-de-la-coordination', libelle = 'Dimensions de la coordination',
  resume = 'La coordination comporte trois dimensions : par l''accès spatio-temporel, relationnelle et interprétative. Elles sont toujours présentes ensemble dans une situation, comme les trois dimensions de l''organisation. Chacune associe un dispositif (d''accès, relationnel, interprétatif), qui contient ce que des coopérations antérieures ont produit, et trois formes, qui sont des opérations d''articulation et ne s''excluent pas.'
  where slug = 'mode-de-coordination';
update famille set libelle = 'Dimensions de la coordination',
  description = 'Trois dimensions toujours présentes ensemble, chacune avec une dominante ontologique : le milieu, les selfs, les artefacts médiateurs'
  where slug = 'mode-coordination';
update famille set description = 'Trois formes par dimension, qui ne s''excluent pas : une même situation les combine en proportions variables' where slug = 'forme-coordination';
update famille set description = 'Trois modes, alternatives selon ce qui est spécifié à l''avance : le procédé, le produit, ou rien' where slug = 'mode-cooperation';

insert into definition (concept_id, texte, version, date_version, est_courante, note)
select pg_temp.cid('dimensions-de-la-coordination'),
 'La coordination comporte trois dimensions : par l''accès spatio-temporel, relationnelle et interprétative. Elles sont toujours présentes ensemble dans une situation, comme les trois dimensions de l''organisation. Chacune associe un dispositif (d''accès, relationnel, interprétatif), qui contient ce que des coopérations antérieures ont produit, et trois formes, qui sont des opérations d''articulation et ne s''excluent pas. Chaque dimension de la coordination mobilise ainsi une part de ce que la coopération a produit : le milieu pour l''accès, les selfs pour la coordination relationnelle, l''œuvre pour la coordination interprétative. « Mode » est réservé à la coopération (procédural, par spécification, exploratoire), dont les modes sont des alternatives : une coopération relève principalement de l''un d''eux. Les dimensions de la coordination ne sont pas des alternatives, puisque toute situation combine les trois. Le changement de terme rend cette différence visible.',
 1, date '2026-11-29', true, 'Terme adopté le 29 novembre 2026, à la place de « mode de coordination ».'
where not exists (select 1 from definition where concept_id = pg_temp.cid('dimensions-de-la-coordination'));

insert into terme_ecarte (concept_id, terme, raison, date_ecart)
select pg_temp.cid('dimensions-de-la-coordination'), 'Mode de coordination',
 '« Mode » est réservé à la coopération, dont les modes sont des alternatives ; les dimensions de la coordination ne le sont pas, puisque toute situation combine les trois.',
 date '2026-11-29'
where not exists (select 1 from terme_ecarte where terme = 'Mode de coordination');

-- Les trois dimensions sont des composantes, non des types alternatifs
update relation set type_slug = 'composante_de'
 where type_slug = 'sous_type_de' and cible_id = pg_temp.cid('dimensions-de-la-coordination')
   and source_id in (pg_temp.cid('coordination-par-l-acces'), pg_temp.cid('coordination-relationnelle'), pg_temp.cid('coordination-interpretative'));

-- 2. Formulations à corriger
update concept set resume = replace(resume, 'Trois modes : par l''accès spatio-temporel, relationnelle, interprétative.', 'Trois dimensions, toujours présentes ensemble : par l''accès spatio-temporel, relationnelle, interprétative.') where slug = 'coordination';
update definition set texte = replace(texte, 'Trois modes de coordination : par l''accès spatio-temporel, relationnelle et interprétative.', 'La coordination comporte trois dimensions, toujours présentes ensemble : par l''accès spatio-temporel, relationnelle et interprétative.')
 where concept_id = pg_temp.cid('coordination');
update relation set commentaire = 'Variable transversale propre à la coordination ; traverse ses trois dimensions.' where commentaire = 'Variable transversale propre à la coordination ; traverse les trois modes.';
update concept set resume = 'Variable transversale propre à la coordination : force de l''articulation entre les contributions, à quel point l''activité de l''un contraint celle de l''autre, dans le temps, les positions et la lecture de l''œuvre (loose coupling de Weick, Orton et Weick). Trois repères : couplage étroit, couplage lâche, découplage. Il traverse les trois dimensions de la coordination et reste indépendant de l''autorité et de la convergence des valeurs visées.' where slug = 'gradient-de-couplage';
update illustration set titre = 'Les trois dimensions de la coordination',
  legende = 'Trois dimensions toujours présentes ensemble, chacune avec sa dominante et ses trois formes ; le gradient d''autorité traverse les formes relationnelles ; chaque dimension s''équipe d''une composante du dispositif conversationnel, dans sa fonction de cadrage.'
  where fichier = 'coordination.svg';

-- 3. Logique de coordination
insert into concept (slug, libelle, famille_slug, resume, statut, ordre) values
 ('logique-de-coordination', 'Logique de coordination', 'mode-coordination',
  'Combinaison cohérente d''une forme par dimension de la coordination, par exemple présence, partage et conceptualisation, proche de l''ajustement mutuel de Mintzberg. Une même activité peut passer d''une logique à l''autre selon les moments du parcours. À distinguer des logiques institutionnelles de Thornton et Ocasio, qui relèvent de l''organisation.',
  'provisoire', 10)
on conflict (slug) do nothing;
insert into relation (source_id, cible_id, type_slug, commentaire, ordre)
select pg_temp.cid('logique-de-coordination'), pg_temp.cid(c), t, com, 1 from (values
  ('dimensions-de-la-coordination', 'mobilise', 'Une forme par dimension.'),
  ('coordination', 'releve_de', null)) v(c, t, com)
where not exists (select 1 from relation x where x.source_id = pg_temp.cid('logique-de-coordination') and x.cible_id = pg_temp.cid(v.c));

-- 4. Traductions devenues inexactes
delete from traduction where table_nom = 'concept' and champ in ('resume', 'libelle') and cle in ('dimensions-de-la-coordination', 'coordination', 'gradient-de-couplage');
delete from traduction where table_nom = 'famille' and cle in ('mode-coordination', 'forme-coordination', 'mode-cooperation');
delete from traduction where table_nom = 'illustration' and cle like 'coordination.svg%';
