"""Versions anglaises des schémas SVG dont chaque ligne de texte est un élément <text>.

Usage : python3 schemas/en/traduire_schemas_texte.py (depuis la racine du dépôt).
Chaque ligne française doit avoir sa traduction : le script s'arrête sinon.
À relancer après toute modification d'un schéma français.
"""
import html, re, sys

T = {
"coordination": ("schemas/coordination.svg", """
Les trois dimensions de la coordination dans la STC|The three dimensions of coordination in the STC
Trois dimensions toujours présentes ensemble, neuf modes, un dispositif conversationnel|Three dimensions always present together, nine modes, one conversational dispositif
Coordination : les gestes et les dispositifs qui règlent les conditions dans lesquelles des contributions interdépendantes s’articulent|Coordination: the gestures and dispositifs that regulate the conditions under which interdependent contributions are articulated
MILIEU · TERRITORIALISATION|MILIEU · TERRITORIALIZATION
Coordination par l’accès|Coordination by
spatio-temporel|spatiotemporal access
Critère des modes : partage du lieu et du temps|Criterion of the modes: whether place and time are shared
Même lieu, même temps|Same place, same time
Synchrone en présence|Synchronous co-present
face-à-face, réunion|face to face, meeting
Même temps, sans partage du lieu|Same time, place not shared
Synchrone à distance|Synchronous remote
téléphone, visiophonie, direct|telephone, videoconference, live broadcast
Échange différé|Deferred exchange
Asynchrone|Asynchronous
textes, documents, messages, archives|texts, documents, messages, archives
SELFS · SUBJECTIVATION|SELVES · SUBJECTIVATION
Coordination|Coordination
relationnelle|(relational)
Critère des modes : qui conduit la réalisation, arbitre et en répond|Criterion of the modes: who conducts, decides and answers for it
Le commanditaire conduit et arbitre|The project owner conducts and decides
Supervision|Supervision
contrat de travail|employment contract
Le réalisateur conduit et en répond|The performer conducts and answers for it
Délégation|Delegation
contrat d’entreprise, mandat|contract for services, mandate
Les partenaires conduisent et arbitrent ensemble|The partners conduct and decide together
Collégialité|Collegiality
pacte, charte, statuts coopératifs|pact, charter, cooperative bylaws
ARTEFACTS MÉDIATEURS|MEDIATING ARTIFACTS
cognitive|(cognitive)
Critère des modes : registre de la sémiose cognitive|Criterion of the modes: register of cognitive semiosis
Raison sensible|Sensible reason
Coordination sensible|Sensible coordination
signaux, regards, rythme (awareness)|signals, glances, rhythm (awareness)
Raison pratique|Practical reason
Typification|Typification
routines, check-lists, livrables|routines, checklists, deliverables
Raison conceptuelle|Conceptual reason
Conceptualisation|Conceptualization
modèles, spécifications, récits|models, specifications, narratives
Dispositif conversationnel|Conversational dispositif
coordination stabilisée qui cadre les conversations, en position de tiers médiateur|stabilized coordination that frames conversations, in the position of a mediating third
cadrage|framing
Dispositif d’accès|Access dispositif
lieux et salles, agendas, visiophonie,|places and rooms, calendars, videoconferencing,
messageries, plateformes, espaces documentaires|messaging, platforms, document spaces
Dispositif relationnel|Relational dispositif
liens interpersonnels, affiliatifs, positionnels :|interpersonal, affiliative, positional ties:
organigrammes, contrats, statuts, délégations|organization charts, contracts, bylaws, delegations
Dispositif cognitif|Cognitive dispositif
procédures, référentiels, spécifications,|procedures, reference frameworks, specifications,
tableaux de bord, maquettes, prototypes|dashboards, mock-ups, prototypes
Dans chaque dimension, les modes ne s’excluent pas ; les trois dimensions sont toujours présentes ensemble dans une situation de coordination.|Within each dimension, the modes are not mutually exclusive; the three dimensions are always present together in a situation of coordination.
D’après M. Zacklad, Les trois dimensions de la coordination dans la STC (2026)|After M. Zacklad, The three dimensions of coordination in the STC (2026)
"""),
"configurations": ("schemas/configurations.svg", """
Configurations institutionnelles de l’action collective|Institutional configurations of collective action
Typologie en types idéaux|Typology of ideal types
Configuration institutionnelle : mode d’inscription des selfs dans l’action collective|Institutional configuration: the way selves are inscribed in collective action
Configurations primaires|Primary configurations
Inscription des selfs dans leur continuité|Inscription of the selves in their biographical
biographique et leur reproduction biologique ;|continuity and biological reproduction;
le self est engagé en totalité, dans sa singularité|the self is engaged as a whole, in its singularity
Domestiques|Domestic
Conjugales|Conjugal
Familiales|Family
Électives|Elective
Amitiés intimes|Intimate friendships
Configurations secondaires|Secondary configurations
Appartenance du self à un collectif institué|Belonging of the self to an instituted collective
visant des finalités spécifiques|pursuing specific ends
De sociabilité|Sociability
Foules et rassemblements|Crowds and gatherings
Amicales et réticulaires|Friendship and network
Groupales|Group
Communautaires|Community
Administratives|Administrative
et gestionnaires|and managerial
De l’économie sociale|Social economy
Entrepreneuriales|Entrepreneurial
Publiques|Public
Configurations tertiaires|Tertiary configurations
Inscription des selfs dans un ordre symbolique|Inscription of the selves in a symbolic order
relevant du droit, du sacré ou de l’œuvre d’art|of law, the sacred or the work of art
Civiques|Civic
Politiques|Political
Étatique et|State and
administrative|administrative
Citoyenne et|Citizen and
participative|participatory
Marchandes-|Market-
contractuelles|contractual
Client-|Customer-
fournisseur|supplier
Usager-|User-
prestataire|provider
Religieuses|Religious
Artistiques|Artistic
Autorité du droit|Authority of law
Autorité|Authority
du sacré|of the sacred
Autorité de|Authority of
l’œuvre d’art|the work of art
Ordre symbolique|Symbolic order
D’après M. Zacklad, typologie des configurations institutionnelles (version 9)|After M. Zacklad, typology of institutional configurations (version 9)
"""),
"boucle-performance": ("schemas/boucle-performance.svg", """
La performance transforme la valeur visée en valeur effectuée|Performance transforms intended value into effectuated value
Une boucle en cinq moments, du monde constitué au monde constitué|A loop in five moments, from constituted world to constituted world
1. Valeur visée|1. Intended value
visée reprise du monde constitué :|aim taken up from the constituted world:
cadre habilitant et contraignant,|an enabling and constraining frame,
adapté au préalable ou chemin faisant ;|adapted beforehand or along the way;
ou visée formulée à l’engagement|or aim formulated during commitment
2. Performance|2. Performance
accomplissement collectif|collective accomplishment
deux faces : réalisation et réception|two faces: realization and reception
trois processus indissociables : création,|three inseparable processes: creation,
subjectivation, territorialisation|subjectivation, territorialization
3. Valeur effectuée : trois porteurs de valeur|3. Effectuated value: three bearers of value
Œuvre|Work
artefacts porteurs de valeur|value-bearing artifacts
par la création|through creation
Selfs|Selves
individuels et collectifs|individual and collective
par la subjectivation|through subjectivation
Milieu|Milieu
partagé, spatial, temporel et artefactuel|shared, spatial, temporal and artifactual
par la territorialisation|through territorialization
5. Sédimentation|5. Sedimentation
la valeur devient le monde constitué :|value becomes the constituted world:
artefacts, organismes, environnement,|artifacts, organisms, environment,
dont les dispositifs de coordination|including coordination dispositifs
4. Expérience de la valeur effectuée|4. Experience of the effectuated value
faire et subir (Dewey) ; déjà en cours pendant|doing and undergoing (Dewey); already under
la performance, elle s’accomplit ici|way during performance, it is fulfilled here
et se réfléchit en valuation|and becomes reflective in valuation
oriente|orients
effectue|effectuates
est éprouvée|is experienced
se stabilise|is stabilized
repris par un nouveau projet|taken up by a new project
D’après M. Zacklad, sémiotique des transactions coopératives (2026)|After M. Zacklad, Semiotics of Cooperative Transactions (2026)
"""),
"semiose-praxeologique": ("schemas/source/semiose-praxeologique.svg", """
Trois facettes caractérisent chaque pôle praxéologique|Three facets characterize each praxeological pole
Sémiose praxéologique|Praxeological semiosis
Coopération|Cooperation
Coordination|Coordination
Organisation|Organization
Performative|Performative
ce qui s’effectue|what is effectuated
valeur effectuée dans|value effectuated in
l’œuvre, les selfs|the work, the selves
et le milieu|and the milieu
dispositifs d’accès,|access,
relationnel et|relational and
cognitif|cognitive dispositifs
patrimonialisation|legitimated
légitimée : self,|patrimonialization: self,
patrimoine, territoire|heritage, territory
Narrative|Narrative
positions et moments|positions and moments
modes de coopération,|modes of cooperation,
cinq positions,|five positions,
moments du parcours|moments of the trajectory
distribution des|distribution of
positions : supervision,|positions: supervision,
délégation, collégialité|delegation, collegiality
parcours du self|trajectory of the
collectif, positions|collective self, durably
fixées durablement|fixed positions
Cognitive|Cognitive
les trois raisons|the three reasons
habitudes, catégories|habits, categories
et concepts produits|and concepts produced
par la coopération|by cooperation
lecture : coordination|reading: sensible
sensible, typification,|coordination, typification,
conceptualisation|conceptualization
légitimité sensible,|sensible,
pratique ou|practical or
conceptuelle|conceptual legitimacy
Gradients|Gradients
propres à chaque pôle|specific to each pole
régime de|regime of
coopération|cooperation
couplage|coupling
explicitation|explicitation
transversaux|transversal
Gradient d’autorité : traverse les trois pôles, légitimé par l’organisation|Authority gradient: traverses the three poles, legitimated by organization
Gradient de valuation : traverse les trois pôles, de la valuation préalable à la valuation au bilan|Valuation gradient: traverses the three poles, from prior valuation to valuation at review
Conversation|Conversation
gestes et cadrage|gestures and framing
"""),
}

for nom, (source, table) in T.items():
    trad = dict(l.split("|", 1) for l in table.strip().split("\n"))
    svg = open(source, encoding="utf8").read()
    manquants = []
    def remplacer(m):
        fr = html.unescape(m.group(2))
        if fr not in trad:
            manquants.append(fr)
            return m.group(0)
        return m.group(1) + html.escape(trad[fr], quote=False) + m.group(3)
    svg = re.sub(r"(<text[^>]*>)([^<]+)(</text>)", remplacer, svg)
    if manquants:
        sys.exit(f"{nom} : sans traduction : {manquants}")
    # « Coordination / (relational) » se lit mieux en anglais dans l'autre ordre
    for adj in ("relational", "cognitive"):
        svg = re.sub(r">Coordination(</text><text[^>]*>)\(" + adj + r"\)<", lambda m: ">" + adj.capitalize() + m.group(1) + "coordination<", svg)
    open(f"schemas/en/{nom}.svg", "w", encoding="utf8").write(svg)
    print(nom, "ok")
