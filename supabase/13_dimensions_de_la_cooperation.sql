-- 13. Ce que la coopération produit : dimensions poïétique, subjectivante, territorialisante (29 novembre 2026)

create or replace function pg_temp.cid(s text) returns uuid language sql as $$ select id from concept where slug = s $$;
create or replace function pg_temp.rel(s text, t text, c text, com text default null, o int default 1) returns void language sql as $$
  insert into relation (source_id, cible_id, type_slug, commentaire, ordre)
  select pg_temp.cid(s), pg_temp.cid(c), t, com, o
  where pg_temp.cid(s) is not null and pg_temp.cid(c) is not null
    and not exists (select 1 from relation x where x.source_id = pg_temp.cid(s) and x.cible_id = pg_temp.cid(c) and x.type_slug = t)
$$;

insert into concept (slug, libelle, famille_slug, resume, statut, ordre) values
('dimensions-de-la-cooperation', 'Dimensions de la coopération', 'notion',
 'Ce que la coopération produit. Selon la facette performative, toute coopération dépose de la valeur effectuée dans trois dimensions toujours présentes ensemble, qui correspondent aux trois pôles ontologiques de la STC : poïétique (l''œuvre, par la création), subjectivante (les selfs, par la subjectivation) et territorialisante (le milieu, par la territorialisation). Une fois patrimonialisée, cette valeur devient le contenu des dispositifs de coordination.',
 'stabilisé', 48),
('dimension-poietique', 'Dimension poïétique', 'notion',
 'Dimension de ce que la coopération produit qui correspond à l''œuvre, par la création. « Poïétique » s''entend au sens du faire qui produit une œuvre, la poïèsis d''Aristote, et non au sens de la poésie. Elle couvre la reproduction comme la création : des pâtissiers qui font ensemble un gâteau selon la recette habituelle en relèvent autant qu''un atelier de conception ; le gâteau lui-même et le tour de main affiné en sont la part poïétique.',
 'stabilisé', 1),
('dimension-subjectivante', 'Dimension subjectivante', 'notion',
 'Dimension de ce que la coopération produit qui correspond aux selfs, par la subjectivation. Dans l''exemple des pâtissiers : le savoir-faire acquis, la reconnaissance entre pâtissiers et le sentiment de former une équipe. Les liens interpersonnels et affiliatifs relèvent de cette dimension ; les formes de la coordination relationnelle les mobilisent sans les produire.',
 'stabilisé', 2),
('dimension-territorialisante', 'Dimension territorialisante', 'notion',
 'Dimension de ce que la coopération produit qui correspond au milieu, par la territorialisation. Dans l''exemple des pâtissiers : la cuisine aménagée, le créneau hebdomadaire où l''on se retrouve et le carnet de recettes enrichi.',
 'stabilisé', 3)
on conflict (slug) do nothing;

insert into definition (concept_id, texte, version, date_version, est_courante, note)
select pg_temp.cid('dimensions-de-la-cooperation'),
 'Selon la facette performative, toute coopération dépose de la valeur effectuée dans trois dimensions toujours présentes ensemble, qui correspondent aux trois pôles ontologiques de la STC : la dimension poïétique (l''œuvre, par la création), la dimension subjectivante (les selfs, par la subjectivation) et la dimension territorialisante (le milieu, par la territorialisation). « Poïétique » s''entend au sens du faire qui produit une œuvre, la poïèsis d''Aristote, et non au sens de la poésie ; la dimension poïétique couvre la reproduction comme la création. Le même gâteau, fait ensemble par des pâtissiers selon la recette habituelle, illustre les trois dimensions : le gâteau lui-même et le tour de main affiné (poïétique), le savoir-faire acquis, la reconnaissance entre pâtissiers et le sentiment de former une équipe (subjectivante), la cuisine aménagée, le créneau hebdomadaire où l''on se retrouve et le carnet de recettes enrichi (territorialisante). On peut noter la dimension dominante d''une coopération sans en faire un critère de classement : c''est la sémiose performative, et non la typologie des modes, qui traite de ces dimensions. La valeur effectuée, patrimonialisée, devient le contenu des dispositifs qui cadrent les coopérations suivantes. Ces dispositifs sont capacitants au sens d''instruments qui perdurent, et non de ressources consommées ; ils sont normatifs dans la mesure où ils portent une valeur visée héritée. Chaque dimension de la coordination réemploie ainsi une part de ce que la coopération a produit, sans se confondre avec elle : l''accès mobilise le milieu, la coordination relationnelle les selfs, la coordination interprétative l''œuvre. Les liens interpersonnels et affiliatifs relèvent donc de la coopération et de la construction des selfs ; les formes de la coordination relationnelle (direction, délégation, partage) les mobilisent sans les produire. Les liens positionnels font exception : ils ne naissent pas directement dans la coopération singulière, mais de la sédimentation de liens interpersonnels et affiliatifs, et c''est l''organisation qui les institue ; ils redescendent ensuite vers les selfs sous la forme de l''identité de rôle et du statut incorporé.',
 1, date '2026-11-29', true, 'Texte du 29 novembre 2026 : « Ce que la coopération produit ».'
where not exists (select 1 from definition where concept_id = pg_temp.cid('dimensions-de-la-cooperation'));

insert into concept_attribut (concept_id, attribut, valeur, ordre)
select pg_temp.cid(s), a, v, o from (values
('dimension-poietique','pole','œuvre',1),
('dimension-poietique','processus','création',2),
('dimension-poietique','produit_coop','des artefacts porteurs de valeur ; selon les trois registres de la sémiose cognitive, des habitudes et des schèmes (sensible), des catégories et des genres (pratique), des concepts, des récits et des théories (conceptuel)',3),
('dimension-poietique','devient','dispositif interprétatif, qui rend les œuvres et les savoirs reconnaissables, interprétables et réutilisables (genres et formats, modèles et gabarits, recettes et procédures, glossaires et référentiels, exemples et corpus de référence, critères de qualité) ; par sédimentation, des normes et des standards, que l''organisation peut instituer',4),
('dimension-subjectivante','pole','selfs',1),
('dimension-subjectivante','processus','subjectivation',2),
('dimension-subjectivante','produit_coop','des compétences et des savoir-faire incorporés ; de la reconnaissance mutuelle et des réputations ; des identités et des rôles narratifs (qui fait quoi, qui sait quoi), amorces des futures positions ; des liens interpersonnels (confiance, familiarité) et affiliatifs (sentiment d''appartenance, nom du collectif, signes, codes et rituels produits par le collectif)',3),
('dimension-subjectivante','devient','dispositif relationnel, qui rend les partenaires identifiables et mobilisables (annuaires, profils, listes de membres, signes d''appartenance) ; par sédimentation des rôles narratifs, des liens positionnels (rôles attitrés, positions impersonnelles), que l''organisation institue',4),
('dimension-territorialisante','pole','milieu',1),
('dimension-territorialisante','processus','territorialisation',2),
('dimension-territorialisante','produit_coop','des lieux et des salles aménagés, des infrastructures ; des agendas, des plannings et des rythmes partagés (réunions régulières, points de rendez-vous) ; des plateformes, des bases et espaces documentaires, des archives ; des communs',3),
('dimension-territorialisante','devient','dispositif d''accès, qui distribue les conversations dans l''espace et le temps (synchrone en présence, synchrone à distance, asynchrone)',4)
) x(s,a,v,o) on conflict (concept_id, attribut) do update set valeur = excluded.valeur, ordre = excluded.ordre;

select pg_temp.rel('dimensions-de-la-cooperation', 'composante_de', 'cooperation');
select pg_temp.rel('dimension-poietique', 'composante_de', 'dimensions-de-la-cooperation', null, 1);
select pg_temp.rel('dimension-subjectivante', 'composante_de', 'dimensions-de-la-cooperation', null, 2);
select pg_temp.rel('dimension-territorialisante', 'composante_de', 'dimensions-de-la-cooperation', null, 3);
select pg_temp.rel('dimensions-de-la-cooperation', 'releve_de', 'semiose-performative', 'C''est la sémiose performative, et non la typologie des modes, qui traite de ces dimensions.');
select pg_temp.rel('dimensions-de-la-cooperation', 'correspond_a', 'valeur-effectuee', 'La valeur effectuée se dépose dans les trois dimensions.');
select pg_temp.rel('dimensions-de-la-cooperation', 'pendant_de', 'dimensions-de-la-coordination', 'Chaque dimension de la coordination réemploie une part de ce que la coopération a produit, sans se confondre avec elle.');
select pg_temp.rel('dimensions-de-la-cooperation', 'distingue_de', 'mode-de-cooperation', 'La dimension dominante n''est pas un critère de classement des modes.');

select pg_temp.rel('dimension-poietique', 'correspond_a', 'creation', 'Processus.');
select pg_temp.rel('dimension-poietique', 'correspond_a', 'oeuvre', 'Pôle ontologique.');
select pg_temp.rel('dimension-subjectivante', 'correspond_a', 'subjectivation', 'Processus.');
select pg_temp.rel('dimension-subjectivante', 'correspond_a', 'self', 'Pôle ontologique.');
select pg_temp.rel('dimension-territorialisante', 'correspond_a', 'territorialisation', 'Processus.');
select pg_temp.rel('dimension-territorialisante', 'correspond_a', 'milieu', 'Pôle ontologique.');
select pg_temp.rel('dimension-poietique', 'produit', 'dispositif-interpretatif', 'Une fois patrimonialisé, ce qu''elle produit devient le dispositif interprétatif.');
select pg_temp.rel('dimension-subjectivante', 'produit', 'dispositif-relationnel', 'Une fois patrimonialisé, ce qu''elle produit devient le dispositif relationnel.');
select pg_temp.rel('dimension-territorialisante', 'produit', 'dispositif-acces', 'Une fois patrimonialisé, ce qu''elle produit devient le dispositif d''accès.');
select pg_temp.rel('dimension-poietique', 'produit', 'artefact-porteur-de-valeur');
select pg_temp.rel('dimension-subjectivante', 'produit', 'lien-interpersonnel', 'Confiance, familiarité.');
select pg_temp.rel('dimension-subjectivante', 'produit', 'lien-affiliatif', 'Sentiment d''appartenance, nom du collectif, signes, codes et rituels.');
select pg_temp.rel('dimension-poietique', 'correspond_a', 'coordination-interpretative', 'La coordination interprétative réemploie l''œuvre.');
select pg_temp.rel('dimension-subjectivante', 'correspond_a', 'coordination-relationnelle', 'La coordination relationnelle réemploie les selfs.');
select pg_temp.rel('dimension-territorialisante', 'correspond_a', 'coordination-par-l-acces', 'L''accès réemploie le milieu.');

update concept set resume = resume || ' Il redescend ensuite vers les selfs sous la forme de l''identité de rôle et du statut incorporé.'
 where slug = 'lien-positionnel' and resume not like '%statut incorporé%';
delete from traduction where table_nom = 'concept' and cle = 'lien-positionnel' and champ = 'resume';
