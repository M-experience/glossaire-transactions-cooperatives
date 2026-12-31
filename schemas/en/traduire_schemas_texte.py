"""Versions anglaises des schémas SVG dont chaque ligne de texte est un élément <text>.

Usage : python3 schemas/en/traduire_schemas_texte.py (depuis la racine du dépôt).
Chaque ligne française doit avoir sa traduction : le script s'arrête sinon.
À relancer après toute modification d'un schéma français.
"""
import html, re, sys

T = {
"coordination": ("schemas/coordination.svg", """
Les trois dimensions de la coordination dans la STC|The three dimensions of coordination in the STC
Trois dimensions toujours présentes ensemble, chacune face privilégiée d’une transformation constitutive ; neuf modes, un dispositif conversationnel|Three dimensions always present together, each the privileged face of a constitutive transformation; nine modes, one conversational dispositif
Coordination : les gestes et les dispositifs qui règlent les conditions dans lesquelles des contributions interdépendantes s’articulent|Coordination: the gestures and dispositifs that regulate the conditions under which interdependent contributions are articulated
FACE DE L’ŒUVRE · TRANSFORMATION POÏÉTIQUE|FACE OF THE WORK · POIETIC TRANSFORMATION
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
FACE DES SELFS · TRANSFORMATION SUBJECTIVANTE|FACE OF THE SELVES · SUBJECTIVATING TRANSFORMATION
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
FACE DU MILIEU · TRANSFORMATION TERRITORIALISANTE|FACE OF THE MILIEU · TERRITORIALIZING TRANSFORMATION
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
Une boucle en cinq moments, du monde constitué au monde constitué transformé|A loop in five moments, from the constituted world to the transformed constituted world
1. Valeur visée|1. Intended value
une part reprise du monde constitué|a part taken up from the constituted world
et une part formulée à l’engagement,|and a part formulated during commitment,
combinées en proportions variables ;|combined in varying proportions;
toute reprise est actualisée|every taking-up is updated
2. Performance|2. Performance
accomplissement collectif|collective accomplishment
deux faces : réalisation et réception|two faces: realization and reception
trois transformations indissociables : création,|three inseparable transformations: creation,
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
la valeur devient le monde constitué transformé :|value becomes the transformed constituted world:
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
"typologie-cooperation": ("schemas/typologie-cooperation.svg", """
La typologie de la coopération|The typology of cooperation
Trois transformations, trois logiques de la valeur, trois régimes|Three transformations, three logics of value, three regimes
Performance collective par laquelle des partenaires, partant du monde constitué,|Collective performance by which partners, starting from the constituted world,
produisent de manière indissociable des œuvres, des selfs et un milieu|inseparably produce works, selves and a milieu
SÉMIOSE PERFORMATIVE · CE QUE LA COOPÉRATION PRODUIT|PERFORMATIVE SEMIOSIS · WHAT COOPERATION PRODUCES
Transformations constitutives de la coopération|Constitutive transformations of cooperation
Toujours présentes ensemble, elles portent la valeur effectuée|Always present together, they carry the effected value
Poïétique|Poietic
l’œuvre|the work
par la création|through creation
artefacts porteurs de valeur|value-bearing artifacts
Subjectivante|Subjectivating
les selfs|the selves
par la subjectivation|through subjectivation
compétences, identités,|skills, identities,
reconnaissance|recognition
Territorialisante|Territorializing
le milieu|the milieu
par la territorialisation|through territorialization
monde propre, habité et rendu|a world of one's own, inhabited and
intelligible|made intelligible
Monde constitué|Constituted world
une fois sédimentée, la valeur effectuée devient le monde dont partent les coopérations suivantes|once sedimented, the effected value becomes the world from which later cooperations start
NATURE DE LA VISÉE · TRANSVERSALES AUX TROIS TRANSFORMATIONS|NATURE OF THE AIM · TRANSVERSAL TO THE THREE TRANSFORMATIONS
Logiques de la valeur|Logics of value
Critère : la nature de la visée ; une coopération se décrit par sa dominante|Criterion: the nature of the aim; a cooperation is described by its dominant
Immanente|Immanent
valeur en acte|value in act
la valeur est recherchée dans|value is sought in the
l’accomplissement même|accomplishment itself
rationalité par l’accomplissement|rationality by accomplishment
Projective|Projective
valeur attendue|expected value
la valeur est anticipée dans un|value is anticipated in an
résultat attendu|expected result
rationalité par la finalité|rationality by finality
Exploratoire|Exploratory
valeur émergente|emergent value
la valeur se précise au fil des|value becomes clearer through
réalisations intermédiaires|intermediate realizations
rationalité par l’enquête|rationality by inquiry
Formes propres à chaque transformation|Forms specific to each transformation
Œuvre : par le procédé, par la spécification, par l’esquisse. Selfs : par l’incorporation, par la|Work: by process, by specification, by sketch. Selves: by incorporation, by
qualification, par la reconnaissance. Milieu : par la convention, par l’aménagement, par le façonnement|qualification, by recognition. Milieu: by convention, by fitting out, by shaping
(le milieu prend forme chemin faisant).|(the milieu takes shape along the way).
RAPPORT ENTRE LES VALEURS VISÉES|RELATION BETWEEN THE AIMED VALUES
Régimes de coopération|Regimes of cooperation
Critère des régimes : convergence ou rivalité des valeurs visées|Criterion of the regimes: convergence or rivalry of the aimed values
Contributif|Contributive
une valeur partagée|a shared value
convergence vers une œuvre|convergence towards a common
commune|work
rédiger un rapport à plusieurs|writing a report together
Concurrentiel|Competitive
des valeurs rivales|rival values
sur une valeur rare, selon des|over a scarce value, under shared
règles partagées|rules
deux agences sur un appel d’offres|two agencies on a call for tenders
Antagoniste|Antagonistic
des valeurs opposées|opposed values
l’interaction continue par des|interaction goes on through
artefacts communs|common artifacts
négociation salariale tendue|tense wage negotiation
Variable transversale|Transversal variable
coopérer ne veut pas dire s’entendre|cooperating does not mean agreeing
Les trois transformations sont présentes dans toute coopération ; la logique de la valeur et le régime varient|The three transformations are present in every cooperation; the logic of value and the regime vary
d’une coopération à l’autre.|from one cooperation to another.
D’après M. Zacklad, sémiotique des transactions coopératives (2026)|After M. Zacklad, Semiotics of Cooperative Transactions (2026)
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
