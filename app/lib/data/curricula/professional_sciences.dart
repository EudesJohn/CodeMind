part of '../catalog.dart';

const _sciencePrograms = <String, ProfessionalProgram>{
  'physics': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Calculatrice, Python déjà installé ou tableur pour vérifier les calculs. '
        'Les activités de simulation sont des calculs numériques définis dans le carnet; aucun simulateur externe ni matériel réel n’est supposé disponible. '
        'Les unités, hypothèses et incertitudes sont consignées; les données d’exercice restent théoriques ou fictives.',
    reference: 'https://openstax.org/subjects/science',
    project: 'Dossier de simulation d’un chariot sur une piste',
    requirements: [
      'Définir système, référentiel, unités et domaine de validité de chaque modèle.',
      'Confronter résultats numériques, dimensions et cas limites.',
      'Séparer mesure, incertitude, hypothèse et interprétation.',
      'Livrer simulation, calculs vérifiables et bilan des limites.',
    ],
    modules: [
      ProfessionalModule(
        'Grandeurs et dimensions',
        'Une grandeur associe un nombre à une unité. Pour notre chariot, le Système international (SI) utilise le mètre pour la longueur et la seconde pour le temps. On écrit L et T pour les dimensions correspondantes. Les crochets donnent la dimension de la grandeur. Ainsi [v] = L/T pour une vitesse. Pour convertir, remplace 1 km par 1 000 m et 1 h par 3 600 s. Le temps étant au dénominateur, on divise par 3 600. À vitesse constante, la distance parcourue vaut la vitesse en valeur absolue multipliée par la durée.',
        'v = 36 km/h = 36 × 1000 / 3600 m/s = 10 m/s\nd = v × t ; [d] = L et [v × t] = (L/T) × T = L',
        'Pour une marche rectiligne à 36 km/h pendant 5 s, barre les unités qui se simplifient et retrouve 50 m. Refais le calcul à vitesse nulle. Compare ensuite v × t et v / t en écrivant leurs dimensions. Explique pourquoi cette vérification ne détecterait pas un facteur 2 oublié.',
        'Insérer une vitesse en km/h dans une formule attendue en m/s peut produire une erreur d’un facteur 3,6.',
        documentTopics: [
          'physics-book-a82596d7d7b3c5201b71',
          'physics-book-0cfbf6fd49b7a628d150',
        ],
        questions: [
          QuizQuestion(
            'Quelle distance parcourt le chariot à 18 km/h pendant 4 s à vitesse constante ?',
            ['72 m', '20 m', '1,25 m'],
            1,
            '18 × 1 000 / 3 600 donne 5 m/s. Multiplier par 4 s donne 20 m. Diviser par le temps donnerait des m/s².',
          ),
        ],
      ),
      ProfessionalModule(
        'Mesures et incertitudes',
        'Une mesure dépend d’une méthode et possède une incertitude. Dispersion aléatoire et biais systématique se traitent différemment ; les chiffres affichés ne sont pas tous significatifs. Pour n observations indépendantes dans les mêmes conditions, distingue moyenne, écart-type expérimental s et incertitude type de la moyenne uA=s/√n. s utilise le diviseur n−1 ; il décrit la dispersion des observations, pas celle de leur moyenne. Une contribution commune d’étalonnage ne se divise pas par √n.',
        'Temps fictifs : 1,9 s ; 2,0 s ; 2,1 s\nn=3 ; moyenne=2,0 s ; s=0,1 s ; uA≈0,057735 s\nContribution type d’étalonnage fournie ucal=0,040 s, indépendante de la moyenne\nu combinée=√(uA²+ucal²)≈0,070238 s\nUn décalage commun de +0,2 s change la moyenne en 2,2 s sans changer s.',
        'Calcule à la main les trois écarts à la moyenne, leur carré, leur somme puis s et uA. Lance le fichier Python fourni et rapproche les résultats. Refuse zéro ou une observation pour estimer s, un temps non positif, booléen ou NaN et une incertitude négative. Décale tous les temps de +0,2 s : la dispersion identique ne révèle pas ce biais. Annonce les hypothèses d’indépendance avant toute interprétation.',
        'Répéter une mesure ne supprime pas un biais commun comme un instrument mal étalonné. Copier artificiellement les mêmes lignes ne crée pas de nouvelles observations indépendantes.',
        documentTopics: [
          'https://physics.nist.gov/cuu/Uncertainty/typea.html',
          'https://physics.nist.gov/cuu/Uncertainty/combination.html',
          'https://docs.python.org/3.14/library/statistics.html#statistics.stdev',
        ],
        sections: [
          LessonSection(
            'Du carré des écarts à l’incertitude de la moyenne',
            'Les écarts −0,1, 0 et +0,1 s donnent une somme des carrés de 0,02 s². Diviser par n−1=2 puis prendre la racine donne s=0,1 s. uA=0,1/√3 s décrit la moyenne selon les hypothèses annoncées. L’incertitude type d’étalonnage de 0,040 s est une donnée fictive déjà exprimée comme écart-type, pas une résolution ni une borne maximale. Pour ce modèle additif et ces deux composantes supposées non corrélées, les variances s’additionnent. Un biais connu doit être corrigé ; ucal décrit l’incertitude résiduelle de cette correction. La valeur calculée ne fixe aucun intervalle à 95 % : effectif et loi demanderaient un raisonnement supplémentaire.',
          ),
          LessonSection(
            'Programme complet sans dépendance externe',
            'Enregistre ce bloc sous mesures.py et lance python -B mesures.py avec un Python 3 disponible. math.sqrt prend la racine et hypot calcule √(a²+b²) ; statistics.stdev emploie le diviseur n−1. Le calcul vérifie les nombres de ce jeu théorique. Il ne prouve ni indépendance des observations ni étalonnage d’un instrument réel.',
            code: r'''"""Theoretical times in seconds; no physical measurement is claimed."""
import math
import statistics


def analyser_temps(temps, u_etalonnage):
    if type(temps) is not list or len(temps) < 2:
        raise ValueError("Au moins deux observations independantes")
    if any(type(t) not in (int, float) or not math.isfinite(t) or t <= 0
           for t in temps):
        raise ValueError("Temps positifs finis en secondes")
    if (type(u_etalonnage) not in (int, float)
            or not math.isfinite(u_etalonnage) or u_etalonnage < 0):
        raise ValueError("Incertitude type non negative en secondes")
    moyenne = statistics.mean(temps)
    dispersion = statistics.stdev(temps)  # Diviseur n-1, pas n.
    u_a = dispersion / math.sqrt(len(temps))
    u_combinee = math.hypot(u_a, u_etalonnage)
    return {"n": len(temps), "moyenne_s": moyenne, "s_s": dispersion,
            "u_a_s": u_a, "u_combinee_s": u_combinee}


if __name__ == "__main__":
    temps = [1.9, 2.0, 2.1]
    for observations in [temps, [t + 0.2 for t in temps]]:
        print(analyser_temps(observations, 0.04))
''',
          ),
          LessonSection(
            'Documentation',
            'NIST — Evaluating uncertainty components: Type A, Mean and standard deviation, https://physics.nist.gov/cuu/Uncertainty/typea.html ; Combining uncertainty components, https://physics.nist.gov/cuu/Uncertainty/combination.html. Python Software Foundation — statistics.stdev, https://docs.python.org/3.14/library/statistics.html. Sources consultées le 11 décembre 2026 ; pages NIST sans édition datée affichée, documentation Python 3.14.11. Les formules et explications sont rédigées pour ce cours ; aucune image NIST n’est reproduite. Documentation Python PSF License v2, exemples également 0BSD. Les fichiers et reçus précisent le runtime effectivement utilisé.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Ajouter le même décalage à tous les temps permet-il de le détecter avec leur seul écart-type ?',
            ['Non, la moyenne se déplace mais les écarts à cette moyenne restent identiques.', 'Oui, s augmente toujours du décalage.', 'Oui, répéter trois fois élimine tout biais.'],
            0,
            'La translation conserve la dispersion. Elle montre pourquoi répétition et étalonnage répondent à deux problèmes distincts.',
          ),
        ],
      ),
      ProfessionalModule(
        'Cinématique et référentiel',
        'Fixe l’origine et le sens positif sur la piste, au repos par rapport au sol. x(t) est la position à l’instant t, x0 et v0 sont les valeurs au départ. Une vitesse négative indique un mouvement en sens inverse. Sur une durée Δt positive, la vitesse moyenne algébrique vaut (x final − x initial) / Δt. Si l’accélération a reste constante, la vitesse change de a × Δt et sa moyenne sur cet intervalle vaut la demi-somme des vitesses de départ et d’arrivée. Multiplier cette moyenne par Δt donne le déplacement.',
        'x(t) = x0 + v0 t + ½ a t²\nv(t) = v0 + a t\nAvec a = 2 m/s² et v0 = 0, v(3 s) = 6 m/s.',
        'Avec x0 = 0 m, v0 = 0 m/s et a = 2 m/s², remplis trois colonnes t, x et v de 0 à 3 s par pas de 1 s. Retrouve les positions 0, 1, 4 et 9 m. Insère les demi-secondes avec les mêmes formules et compare les instants communs. Repars avec a = 0 et v0 = −2 m/s. Quel est le signe du déplacement ?',
        'Utiliser une formule à accélération constante lorsque la force varie demande une justification ou un autre modèle.',
        documentTopics: [
          'physics-book-b7ff4260b0592f200caf',
          'physics-book-9049f6f28d6cf5bc80ff',
          'physics-book-32ed442f4fe125552014',
        ],
        questions: [
          QuizQuestion(
            'Du repos à 6 m/s en 3 s à accélération constante, quelle est la vitesse moyenne ?',
            ['6 m/s', '2 m/s', '3 m/s'],
            2,
            'Le chariot se déplace de 9 m en 3 s. On retrouve (0 + 6) / 2 = 3 m/s. La valeur finale seule surestime la moyenne.',
          ),
        ],
      ),
      ProfessionalModule(
        'Forces et lois de Newton',
        'On suppose le sol galiléen pendant cet essai, ce qui signifie qu’un objet libre y garderait une vitesse constante. Isole le chariot de masse fixe et dessine les forces exercées sur lui. Sur une piste horizontale avec traction horizontale, poids vers le bas et appui vers le haut se compensent si le chariot reste au même niveau. Sur l’axe x orienté vers l’avant, ΣFx désigne la somme signée des composantes horizontales. Divise-la par la masse positive pour obtenir ax. Un newton (N) vaut 1 kg·m/s².',
        'ΣFx = m ax\nSi m = 2 kg et ΣFx = 6 N, ax = 3 m/s².\nLe poids et la réaction verticale sont à traiter sur l’autre axe.',
        'Le chariot de 2 kg avance. Dessine une traction de +8 N et un frottement de −2 N. Retrouve le bilan de l’exemple. Ramène ensuite la traction à +2 N puis à zéro. Calcule ax pendant que le chariot avance encore. Une fois arrêté, réexamine le frottement avant de prolonger le modèle.',
        'Confondre une force et sa réaction sur l’autre objet conduit à les annuler à tort dans le bilan d’un seul objet.',
        documentTopics: [
          'physics-book-44f71dd2e2bc0717b76a',
          'physics-book-158df742c38ea55fe975',
          'physics-book-11a0a2602a68af1d1fd2',
        ],
        questions: [
          QuizQuestion(
            'Le chariot avance à 2 m/s. Que devient sa vitesse si la somme des forces reste nulle pendant 1 s ?',
            ['Elle reste à 2 m/s.', 'Elle devient nulle.', 'Elle augmente de 2 m/s.'],
            0,
            'Une résultante nulle donne une accélération nulle. La vitesse initiale est donc conservée.',
          ),
        ],
      ),
      ProfessionalModule(
        'Travail et énergie',
        'Pour un déplacement rectiligne Δx et une force constante de composante Fx, son travail vaut Fx × Δx en joules (1 J = 1 N·m). Une force opposée au mouvement fournit un travail négatif. Une force perpendiculaire au déplacement ne travaille pas. Pour le chariot assimilé à un point, ΔEc signifie énergie cinétique finale moins énergie cinétique initiale. Elle égale la somme des travaux. On peut ainsi retrouver la vitesse en valeur absolue par √(2 Ec / m).',
        'Ec = ½ m v²\nPour m = 2 kg et v = 3 m/s, Ec = 9 J.\nΔEc = somme des travaux des forces.',
        'Avec m = 2 kg et v initiale = 3 m/s, étudie un déplacement de +2 m sans traction. Compare le cas sans frottement et celui d’une force constante de −2 N. Vérifie les énergies finales 9 J et 5 J. Dans le second cas, retrouve la vitesse par une autre voie avec a = Fx / m et v finale² = v initiale² + 2 a Δx. Vérifie que le chariot ne s’arrête pas avant la fin du trajet.',
        'L’énergie mécanique n’est pas conservée sans tenir compte des transferts et dissipations du système choisi.',
        documentTopics: [
          'physics-book-da228dc7b249ade82d6a',
          'physics-book-8b1322d99b9eaa4e12ca',
        ],
        questions: [
          QuizQuestion(
            'Quel travail fournit une force de −2 N lors du déplacement de +2 m ?',
            ['+4 J', '−4 J', '−2 J'],
            1,
            'Le produit (−2 N) × (+2 m) vaut −4 J. Il retire donc 4 J aux 9 J initiaux si les autres travaux sont nuls.',
          ),
        ],
      ),
      ProfessionalModule(
        'Quantité de mouvement',
        'Choisis les deux chariots comme système et le même axe pour les deux vitesses. La quantité de mouvement sur cet axe vaut p = m × v en kg·m/s. Son signe indique le sens. L’impulsion extérieure est l’effet cumulé des forces extérieures pendant le choc. Pour une force constante elle vaut force × durée. Si elle est négligeable, le total des deux quantités de mouvement est conservé. Quand les chariots restent attachés, ils partagent la même vitesse finale. Pour comparer les énergies, additionne les deux valeurs de ½ m v² calculées séparément.',
        'Avant : p = m1 v1 + m2 v2\nChoc parfaitement inélastique isolé :\nv_finale = (m1 v1 + m2 v2) / (m1 + m2)',
        'Deux chariots de 1 kg arrivent à +3 et −1 m/s puis restent attachés. Calcule leur vitesse commune et vérifie que le total reste à +2 kg·m/s. Compare les énergies cinétiques avant et après. Recommence à +3 et −3 m/s. Explique comment un total de mouvement nul peut coexister avec une énergie cinétique positive.',
        'Un choc qui conserve la quantité de mouvement peut dissiper une partie de l’énergie cinétique.',
        documentTopics: [
          'physics-book-e7b729b50edfc5d1eb84',
          'physics-book-9ace4484d72a27fbe922',
        ],
        questions: [
          QuizQuestion(
            'Pour deux masses de 1 kg à +3 et −1 m/s qui restent attachées sans impulsion extérieure, quelle énergie cinétique reste-t-il ?',
            ['5 J', '4 J', '1 J'],
            2,
            'La vitesse commune vaut (3 − 1) / 2 = 1 m/s. Il reste ½ × 2 × 1² = 1 J sur les 5 J initiaux. La diminution vaut 4 J.',
          ),
        ],
      ),
      ProfessionalModule(
        'Rotation et oscillations',
        'Autour d’un axe fixe, la valeur du moment d’une force dans le plan perpendiculaire à cet axe vaut force × distance perpendiculaire de l’axe à la ligne d’action. Une force de 4 N à 0,25 m donne 1 N·m. Son moment est nul si sa ligne d’action traverse l’axe. Pour le chariot en translation, x mesure l’écart à la position d’équilibre. Le signe moins dans F = −k x indique le rappel vers cette position. La raideur k et la masse m sont positives. La période T sépare deux passages à la même position dans le même sens.',
        'Ressort idéal : F = -k x\nPériode sans amortissement : T = 2π √(m/k)\nVérifier k en N/m et m en kg.',
        'Prends m = 1 kg, k = 4 N/m et un départ au repos à x = 0,10 m. Calcule la force initiale, puis la période. En mode radians, trace x(t) = 0,10 cos(2πt/T) aux instants 0, T/4, T/2, 3T/4 et T. Double le nombre d’intervalles. Compare avec des maxima fictifs de 0,10 puis 0,08 m. Quelle hypothèse du modèle idéal faut-il réexaminer ?',
        'Appliquer une loi de petit déplacement ou d’angle faible hors de son domaine change la validité du résultat.',
        documentTopics: [
          'physics-book-a712e2c6d25324340705',
          'physics-book-96e596c4821714912e94',
          'physics-book-4371e6a103af86350eb2',
        ],
        questions: [
          QuizQuestion(
            'À raideur inchangée, comment varie la période idéale quand la masse passe de 1 à 4 kg ?',
            ['Elle double.', 'Elle quadruple.', 'Elle est divisée par deux.'],
            0,
            'Le rapport des périodes vaut √(4 / 1) = 2. Pour k = 4 N/m, la période passe de π s à 2π s.',
          ),
        ],
      ),
      ProfessionalModule(
        'Chaleur et bilans',
        'Un transfert thermique Q et un travail échangent de l’énergie avec un système. La température décrit un état ; la chaleur est un transfert. Pour un système fermé dont les variations d’énergie cinétique et potentielle sont négligées, choisissons ΔU = Q - W : Q est positif quand le système reçoit de la chaleur et W est positif quand il fournit du travail. U désigne ici l’énergie interne, pas une tension électrique. Sans changement de phase ni travail, avec une capacité thermique massique c constante, Q = m × c × ΔT est une approximation. Annonce système, convention et hypothèses avant le calcul.',
        'Chauffage d’un solide sans changement de phase ni travail :\nm = 0,50 kg ; c = 900 J/(kg·K), supposé constant ; ΔT = +10 K\nQ = 0,50 × 900 × 10 = +4500 J.\nRefroidissement du même solide avec ΔT = -10 K : Q = -4500 J.\nBilan distinct : un système fermé reçoit Q = +120 J et fournit W = +30 J.\nΔU = Q - W = 120 - 30 = +90 J.\nS’il reçoit aussi un travail de 30 J, W = -30 J et ΔU = +150 J.',
        'Établis un bilan d’énergie incluant dissipation du frottement et discute les hypothèses thermiques.',
        'Une formule de capacité thermique seule ne décrit pas un changement de phase avec chaleur latente. Sans convention de signe, le même symbole W peut être interprété dans deux sens opposés.',
        documentTopics: [
          'https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58387/index.cnxml#fs-id1170902183417',
          'https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58397/index.cnxml#fs-id1172100560107',
        ],
        questions: [
          QuizQuestion(
            'Avec ΔU = Q - W, Q = +120 J et W = +30 J (travail fourni), que vaut ΔU ?',
            ['+90 J', '+150 J', '-90 J'],
            0,
            'Le système fournit le travail, donc W est positif dans cette convention : 120 - 30 = +90 J.',
          ),
          QuizQuestion(
            'Quelle situation sort des hypothèses simples de Q = m c ΔT ?',
            ['Objet sans changement de phase, c constant', 'Changement de phase à température constante', 'Masse en kilogrammes et ΔT en kelvins'],
            1,
            'Lors d’un changement de phase, un transfert thermique peut avoir lieu sans variation de température; le modèle simple doit être remplacé ou complété.',
          ),
        ],
      ),
      ProfessionalModule(
        'Électricité et ondes',
        'Un circuit idéal doit respecter les bilans de courant et tension. Une loi linéaire comme U = R I s’applique au composant et au domaine choisis ; une onde transporte une perturbation avec fréquence et longueur d’onde.',
        'Résistance ohmique : U = R I et P = U I\nSi R = 100 Ω et U = 5 V, I = 0,05 A et P = 0,25 W.\nOnde : v = λ f.',
        'Modélise un capteur électrique idéal ou une mesure par onde, puis vérifie unités et domaine.',
        'Assimiler tout composant à une résistance constante ignore des comportements non linéaires et dépendants de la température.',
        documentTopics: [
          'https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58729/index.cnxml#fs-id1170903024076',
          'https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58430/index.cnxml#fs-id1167584979364',
          'https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58732/index.cnxml#fs-id1170902129518',
        ],
        questions: [
          QuizQuestion(
            'Que permet de conclure U/I pour un point de fonctionnement où I ≠ 0 ?',
            ['Le rapport définit une résistance à ce point; sa constance demande plusieurs points et un domaine ohmique.', 'Le composant est nécessairement ohmique à toute température.', 'Le rapport vaut zéro dès que la tension est mesurée entre deux points.'],
            0,
            'Une paire U,I donne un rapport à ce point. La proportionnalité sur plusieurs valeurs est une propriété empirique du composant et de ses conditions.',
          ),
        ],
      ),
      ProfessionalModule(
        'Simulation et validation physique',
        'La méthode d’Euler explicite remplace une évolution continue par de courts intervalles de durée Δt. Dans un tableau, écris une ligne par instant avec t, x et v. Calcule les deux nouvelles valeurs à partir de la même ancienne ligne, puis avance t de Δt. La position utilise donc la vitesse du début de l’intervalle. Par exemple, pour x = 0 m, v = 0 m/s, a = 2 m/s² et Δt = 1 s, la première ligne calculée donne x = 0 m et v = 2 m/s. La solution exacte donne déjà 1 m. Cet écart mesure ici l’effet de la discrétisation.',
        'x_suivant = x + v × Δt\nv_suivante = v + a × Δt\nComparer Δt, Δt/2 et Δt/4 au même instant final.',
        'Repars du repos à l’origine avec a = 2 m/s². À t = 2 s, compare x exact = ½ a t² aux résultats pour 2, 4 puis 8 pas égaux. Relève les écarts absolus et contrôle aussi v = a t. Recommence à vitesse constante de 3 m/s. Livre le dossier du chariot en distinguant erreur de calcul, incertitude des mesures et limites du modèle.',
        'Une courbe lisse peut provenir d’un algorithme numériquement instable ou d’hypothèses physiques erronées.',
        documentTopics: [
          'https://raw.githubusercontent.com/openstax/osbooks-calculus-bundle/55fad958b22c98c54323ff3cf984b9558725bedb/modules/m53701/index.cnxml#fs-id1170571260237',
          'physics-book-32ed442f4fe125552014',
        ],
        questions: [
          QuizQuestion(
            'Du repos à l’origine avec a = 2 m/s², quelle position donnent deux pas d’Euler explicite de 1 s ?',
            ['4 m', '2 m', '6 m'],
            1,
            'Les vitesses de début de pas sont 0 puis 2 m/s. Les déplacements s’ajoutent pour donner 2 m. La solution exacte donne 4 m. Utiliser chaque nouvelle vitesse donnerait 6 m.',
          ),
        ],
      ),
    ],
  ),
  'chemistry': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Table périodique, calculatrice et carnet papier ou tableur pour les calculs théoriques. '
        'Aucun simulateur externe, laboratoire réel ni matériel de chimie n’est supposé disponible; aucune substance n’est manipulée.',
    reference: 'https://openstax.org/details/books/chemistry-2e',
    project: 'Dossier théorique de réaction et bilan de matière',
    requirements: [
      'Identifier espèces, unités et hypothèses du modèle chimique.',
      'Équilibrer réactions et calculer quantités, concentrations et réactif limitant.',
      'Examiner énergie, équilibre et vitesse sans les confondre.',
      'Livrer calculs traçables, cas limites et sources des constantes utilisées.',
    ],
    modules: [
      ProfessionalModule(
        'Atomes, isotopes et ions',
        'Dans le noyau, chaque proton porte une charge positive et chaque neutron est neutre. Chaque électron porte une charge négative. Z compte les protons et identifie l’élément. Le nombre de masse A compte les protons et neutrons, donc il y a A − Z neutrons. Deux isotopes d’un élément ont le même Z et des nombres de neutrons différents. Un ion a une charge nette. En unités de charge élémentaire, elle vaut Z moins le nombre d’électrons. Une charge +1 correspond donc à un électron de moins que dans l’atome neutre.',
        'Carbone-14 : Z = 6, A = 14\nProtons = 6 ; neutrons = 14 - 6 = 8\nUn atome neutre possède 6 électrons.',
        'Prépare les colonnes Z, A, protons, neutrons, électrons et charge. Compare les atomes neutres de carbone-12 et de carbone-14, puis le sodium-23 neutre (Z = 11) et son ion Na⁺. Vérifie chaque ligne en recalculant A et la charge. Explique pourquoi la ligne Z = 11, A = 10 est impossible.',
        'Changer le nombre d’électrons ne change pas l’élément ; changer le nombre de protons le change.',
        documentTopics: [
          'chemistry-book-db000e953efeee3620ee',
          'chemistry-book-e682f3d8833703b84a68',
        ],
        questions: [
          QuizQuestion(
            'L’ion sodium-23 de charge +1 a Z = 11. Combien a-t-il de neutrons et d’électrons ?',
            ['11 neutrons et 12 électrons', '12 neutrons et 11 électrons', '12 neutrons et 10 électrons'],
            2,
            '23 − 11 donne 12 neutrons. Pour que 11 protons donnent une charge nette de +1, il faut 10 électrons.',
          ),
        ],
      ),
      ProfessionalModule(
        'Périodicité et configurations',
        'Dans 2p⁶, le 2 indique la couche, p la sous-couche et le 6 en exposant son nombre d’électrons. Une sous-couche s en accueille au plus deux et une sous-couche p six. Pour les atomes étudiés ici, remplis 1s, 2s, 2p puis 3s. La somme des exposants doit retrouver l’effectif électronique. Une période est une ligne du tableau. Dans une même colonne, les atomes de lithium et de sodium ont chacun un électron externe. En descendant de Li à Na, une couche s’ajoute et le rayon covalent augmente. Sur une période, il diminue en général vers la droite.',
        'Sodium neutre : 11 électrons\nConfiguration fondamentale usuelle : 1s² 2s² 2p⁶ 3s¹\nIon Na+ : perte de l’électron externe.',
        'Écris les configurations des atomes neutres Li (Z = 3), Na (11) et Mg (12). Entoure la couche externe et compare Li à Na, puis Na à Mg. Prédis dans chaque paire le plus grand rayon covalent. Vérifie les comptes après perte de l’électron externe de Na. Une tendance permet-elle de déduire un rayon en picomètres ?',
        'Une règle de tendance ne remplace pas une donnée expérimentale ni les exceptions liées à la structure fine.',
        documentTopics: [
          'chemistry-book-eab99caa44ee106b413d',
          'chemistry-book-8be2e26f807d9add7bc2',
          'chemistry-book-b847525d5376326fff02',
          'chemistry-book-e0ee9965d8acf74ec6b3',
        ],
        questions: [
          QuizQuestion(
            'Quelle configuration fondamentale correspond à Na⁺ ?',
            ['1s² 2s² 2p⁶', '1s² 2s² 2p⁶ 3s¹', '1s² 2s² 2p⁵ 3s¹'],
            0,
            'On retire l’électron externe 3s du sodium neutre. La troisième proposition compte aussi dix électrons mais laisse une place en 2p tout en occupant 3s.',
          ),
        ],
      ),
      ProfessionalModule(
        'Liaisons et géométrie',
        'Pour une molécule neutre, additionne les électrons de valence, ceux de la couche externe des atomes étudiés. H en apporte 1, C en apporte 4 et O en apporte 6. Dans le dessin de Lewis, un trait représente deux électrons partagés et un doublet libre deux électrons portés par un seul atome. Ici H s’entoure de deux électrons, C et O de huit. Autour de l’atome central, compte une direction par liaison, même double, et une par doublet libre. Ces régions s’écartent les unes des autres. Pour nommer la forme moléculaire, regarde seulement les positions des noyaux.',
        'H2O : deux liaisons O–H et deux doublets non liants sur O\nGéométrie moléculaire coudée ; les moments de liaison ne s’annulent pas.',
        'Pour H₂O, répartis 8 électrons entre deux liaisons simples et deux doublets libres sur O. Les quatre régions s’orientent vers les sommets d’un tétraèdre et les trois noyaux dessinent un angle. Compare avec O=C=O, où 16 électrons donnent deux doubles liaisons et deux doublets libres sur chaque O. Trace des flèches vers O, qui attire davantage les électrons. Dans quelle molécule les deux flèches identiques se compensent-elles ?',
        'Des liaisons polaires ne rendent pas toujours la molécule polaire si leurs contributions se compensent par symétrie.',
        documentTopics: [
          'chemistry-book-a89c8aee5c191254fef9',
          'chemistry-book-f6c68c34dee0d9667d1a',
          'chemistry-book-4fdb6e051cfc2203ea20',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi les deux liaisons polaires de CO₂ se compensent-elles ?',
            ['Chaque double liaison compte pour deux directions.', 'Les deux directions sont opposées et les contributions égales.', 'Le carbone porte deux doublets libres.'],
            1,
            'Le carbone central a deux régions de liaison et aucun doublet libre. La géométrie linéaire place les oxygènes de part et d’autre du carbone. La forme coudée de l’eau empêche cette compensation.',
          ),
        ],
      ),
      ProfessionalModule(
        'Mole et masse molaire',
        'Commence par nommer les entités comptées, par exemple des molécules d’eau. Une mole de ces entités en contient environ 6,022 × 10²³. Pour une quantité n en mol, leur nombre vaut N = n × Nₐ avec Nₐ ≈ 6,022 × 10²³ mol⁻¹. La masse molaire M est la masse par mole. Avec les valeurs arrondies H = 1,0, O = 16,0 et C = 12,0 en g/mol, H₂O donne 2 × 1,0 + 16,0 = 18,0 g/mol. Pour calculer n, exprime d’abord la masse m en grammes afin que les grammes se simplifient dans m / M.',
        'n = m / M\nAvec m = 18,0 g et M(H2O) ≈ 18,0 g/mol : n ≈ 1,00 mol.\nConsigner les masses atomiques et les arrondis.',
        'Convertis 9,00 g d’eau en moles puis en molécules. Déduis le nombre d’atomes H en lisant l’indice 2. Recommence avec 22,0 g de CO₂ et compte cette fois les atomes O. Compare les nombres de molécules malgré les masses différentes. Vérifie le cas de masse nulle et explique pourquoi M doit être positive.',
        'Utiliser la masse d’un atome comme masse molaire d’une molécule oublie les indices de sa formule.',
        documentTopics: [
          'chemistry-book-e115a49d47c538a8b4d3',
          'chemistry-book-ebb3214e6f3afb11b862',
        ],
        questions: [
          QuizQuestion(
            'Combien de moles d’atomes H y a-t-il dans 9,00 g de H₂O avec M = 18,0 g/mol ?',
            ['0,500 mol', '2,00 mol', '1,00 mol'],
            2,
            '9,00 / 18,0 donne 0,500 mol de molécules. Chacune contient deux atomes H, d’où 2 × 0,500 = 1,00 mol d’atomes H.',
          ),
        ],
      ),
      ProfessionalModule(
        'Équations et stœchiométrie',
        'Une réaction équilibrée conserve les éléments et la charge selon le système décrit. Les coefficients donnent des rapports de quantités de matière ; on ne modifie pas les indices d’une espèce pour équilibrer.',
        '2 H2 + O2 → 2 H2O\nPour 3 mol de H2 et 1 mol de O2 : O2 est limitant.\nFormation maximale : 2 mol de H2O ; reste 1 mol de H2.',
        'Équilibre une réaction puis construis tableau d’avancement avec excès, limite exacte et réactif absent.',
        'Comparer directement les masses des réactifs ne permet pas de trouver le limitant sans les rapports molaires.',
        documentTopics: [
          'chemistry-book-188542a25aa52134facd',
          'chemistry-book-4ee693532bc6502ed9cd',
        ],
        questions: [
          QuizQuestion(
            'Pour 3,0 mol H2 et 1,0 mol O2 avec 2 H2 + O2 → 2 H2O, quelle quantité maximale de H2O est permise ?',
            ['2,0 mol', '3,0 mol', '4,0 mol'],
            0,
            'Chaque mole de O2 permet deux moles d’eau; 1,0 mol O2 borne le produit à 2,0 mol et laisse 1,0 mol H2.',
          ),
        ],
      ),
      ProfessionalModule(
        'Solutions et dilutions',
        'La concentration molaire rapporte quantité de soluté au volume de solution. Une dilution conserve la quantité de soluté transférée si aucune réaction ou perte n’intervient ; le volume final doit être défini.',
        'c = n / V\nDilution idéale : c1 V1 = c2 V2\n10 mL à 1,0 mol/L dilués à 100 mL donnent 0,10 mol/L.',
        'Sur papier, convertis les deux volumes en litres en divisant les millilitres par 1 000. Vérifie que c₁V₁ et c₂V₂ donnent tous deux 0,010 mol. Refais le calcul pour un volume final de 200 mL. Explique pourquoi un volume final nul interdit le calcul.',
        'Confondre volume de solvant ajouté et volume final de solution change la concentration calculée.',
        documentTopics: [
          'chemistry-book-28b0606700801f7591cd',
          'chemistry-book-0acc89dae4f2b89c85a1',
        ],
        questions: [
          QuizQuestion(
            'Pour 0,010 mol dans un volume final de 200 mL, quelle concentration obtient-on ?',
            ['0,050 mol/L', '0,10 mol/L', '2,0 mol/L'],
            0,
            'Le volume final vaut 0,200 L. Le quotient 0,010 / 0,200 donne 0,050 mol/L. Doubler le volume à quantité égale divise la concentration par deux.',
          ),
        ],
      ),
      ProfessionalModule(
        'Énergie et thermochimie',
        'La variation d’enthalpie ΔH est la différence entre valeurs finale et initiale. Elle se rapporte aux quantités et aux états indiqués. Inverser le sens de la transformation inverse le signe de ΔH. Multiplier toutes les quantités par deux double la variation totale. D’après la loi de Hess, on peut additionner les variations de deux étapes si leur état intermédiaire est identique et s’élimine du bilan.',
        'Si A → B possède ΔH = -50 kJ/mol de réaction,\nB → A possède ΔH = +50 kJ/mol de réaction.\nDeux fois la transformation implique deux fois l’énergie.',
        'Pour une mole transformée dans chaque étape, prends A → B avec −50 kJ et C → B avec −20 kJ. Les deux B sont dans le même état. Retourne la seconde flèche, puis additionne les deux bilans pour obtenir A → C. Reprends le calcul pour deux moles et compare kJ et kJ/mol.',
        'Une réaction exothermique n’est pas nécessairement rapide ; bilan énergétique et cinétique sont distincts.',
        documentTopics: [
          'chemistry-book-485c113bedf6488b2824',
          'chemistry-book-a15e8fd0785b605bc354',
          'chemistry-book-4c7c97db01405fae367e',
        ],
        questions: [
          QuizQuestion(
            'Avec A → B à −50 kJ et C → B à −20 kJ pour les quantités données, que vaut ΔH pour A → C ?',
            ['−70 kJ', '+30 kJ', '−30 kJ'],
            2,
            'Le trajet passe par B → C, qui vaut +20 kJ. La somme donne −50 + 20 = −30 kJ pour une mole et −60 kJ pour deux.',
          ),
        ],
      ),
      ProfessionalModule(
        'Équilibre et acide-base',
        'Un équilibre dynamique relie vitesses directe et inverse ; sa constante dépend de la température et des activités. Le quotient réactionnel permet de comparer l’état courant à l’équilibre et de prévoir le sens d’évolution. Les approximations de concentrations doivent être annoncées, notamment pour les solutions diluées et les acides faibles.',
        'Pour une réaction modèle, calcule d’abord le quotient avec les concentrations fournies puis compare-le à K : Q < K indique une évolution vers les produits, Q > K vers les réactifs. Dans une approximation diluée : pH ≈ -log10([H3O+]/(1 mol/L)); [H3O+] = 10^-3 mol/L donne pH ≈ 3.',
        'Analyse un équilibre simple avec données fixées puis discute limites des approximations.',
        'Le pH n’est pas une échelle linéaire et les formules simplifiées ne couvrent pas toutes les concentrations.',
        documentTopics: [
          'chemistry-book-9da217484f45913a940e',
          'chemistry-book-6862cb905fafb4dc221b',
          'chemistry-book-204545b3e12d101fe3c8',
        ],
        questions: [
          QuizQuestion(
            'À température fixée, si le quotient réactionnel Q est inférieur à K, quelle évolution nette le modèle prévoit-il ?',
            ['Vers les produits', 'Vers les réactifs', 'Aucune direction nette, car seulement Q = K convient'],
            0,
            'Q < K indique que l’état courant n’a pas encore le rapport de produits associé à l’équilibre; l’évolution nette va vers les produits.',
          ),
          QuizQuestion(
            'Le pH ≈ -log10([H3O+]/(1 mol/L)) peut-il être utilisé sans annoncer ses hypothèses ?',
            ['Oui, à toute concentration et pour tout système', 'Non, c’est une approximation dont le domaine doit être annoncé', 'Oui, mais uniquement si Q = K'],
            1,
            'Le modèle de concentration diluée et les approximations d’acide/base doivent être explicites; les activités et concentrations très différentes peuvent modifier le calcul.',
          ),
        ],
      ),
      ProfessionalModule(
        'Cinétique et oxydoréduction',
        'La vitesse dépend du mécanisme et des conditions, pas seulement de l’équation globale. Une réaction d’oxydoréduction échange des électrons dont le bilan doit rester cohérent entre les demi-équations.',
        'Oxydation : Zn → Zn2+ + 2 e-\nRéduction : Cu2+ + 2 e- → Cu\nBilan : Zn + Cu2+ → Zn2+ + Cu',
        'Équilibre un échange d’électrons théorique puis distingue potentiel, avancement et vitesse.',
        'Les coefficients globaux ne donnent pas automatiquement les ordres d’une loi de vitesse expérimentale.',
        documentTopics: [
          'chemistry-book-1da3077b70ee1863a111',
          'chemistry-book-668a04e7972dab4bf507',
        ],
        questions: [
          QuizQuestion(
            'Les coefficients d’une équation globale donnent-ils nécessairement les ordres d’une loi de vitesse ?',
            ['Oui, toujours', 'Non, les ordres doivent venir d’un modèle mécanistique ou de données cinétiques adaptées', 'Oui, si la réaction est équilibrée'],
            1,
            'La stœchiométrie conserve les espèces; elle ne détermine pas en général les ordres cinétiques observés.',
          ),
        ],
      ),
      ProfessionalModule(
        'Analyse et bilan critique',
        'Pour un rendement, compare deux quantités de la même espèce dans la même unité. Au dénominateur, place le maximum permis par le réactif limitant. Au numérateur, compte seulement le produit visé. Une pureté massique est la masse du produit visé divisée par la masse totale de l’échantillon. La conversion d’un réactif rapporte sa quantité consommée à sa quantité initiale. Pour un dénominateur nul, indique que le rapport est indéfini.',
        'Rendement = quantité de produit obtenue / quantité théorique × 100 %\nSi le maximum théorique vaut 2 mol et la quantité attribuée au produit 1,6 mol : 80 %.',
        'Dans un dossier fictif, le maximum est de 2,00 mol d’un produit de masse molaire 50,0 g/mol. La masse totale attribuée à l’échantillon est de 110 g, dont 80 % de produit en masse. Compare le rendement apparent à celui corrigé de la pureté. Reprends ton bilan au cas où le réactif limitant est absent. Livre le dossier avec les unités, le bilan de matière et le bilan énergétique justifié séparément.',
        'Un rendement supérieur à 100 % peut révéler impuretés, erreur d’unité ou mauvais modèle ; il ne démontre pas une création de matière.',
        documentTopics: [
          'chemistry-book-188542a25aa52134facd',
          'chemistry-book-a49c687aff713c941ba3',
        ],
        questions: [
          QuizQuestion(
            'Pour 110 g à 80 % de pureté massique et un maximum théorique de 100 g de produit pur, quel rendement retenir ?',
            ['88 %', '80 %', '110 %'],
            0,
            'Le produit représente 110 × 0,80 = 88 g, soit 1,76 mol à 50,0 g/mol. Le rendement vaut 88 / 100 = 0,88. Utiliser toute la masse donnerait à tort 110 %.',
          ),
        ],
      ),
    ],
  ),
  'cybersecurity': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Application de laboratoire locale en Python avec la bibliothèque standard, SQLite, une page HTML/JavaScript locale, comptes et données fictifs, navigateur et outils de test autorisés. '
        'Les activités expliquent HTTP, JSON, SQL, cookies et journaux au moment où ils sont nécessaires. Elles vérifient des protections sur ce laboratoire et consignent périmètre, résultat et correction; aucune cible externe, identité réelle ou infrastructure de production n’est utilisée.',
    reference: 'https://owasp.org/www-project-top-ten/',
    project:
        'Durcissement et revue d’un service de notes privées de laboratoire',
    requirements: [
      'Identifier actifs, acteurs, frontières de confiance et abus pertinents.',
      'Vérifier identité, autorisations et traitement des entrées.',
      'Protéger configuration, sessions et données sans masquer les erreurs.',
      'Livrer tests de refus, correctifs, dépendances recensées et procédure de réponse.',
    ],
    modules: [
      ProfessionalModule(
        'Périmètre et modèle de menace',
        'Un actif est une chose à protéger, ici le texte privé d’une note. Le navigateur présente la demande, l’API la reçoit côté service et le dépôt conserve la note. Une frontière de confiance sépare des composants qui ne disposent pas des mêmes garanties. Pour décrire une règle, nomme la personne, la note, le droit attendu et ce qui doit rester privé.',
        'Actif : contenu d’une note privée\nFrontière : navigateur → API → dépôt\nAbus à tester : un compte tente de lire une note appartenant à un autre compte.',
        'Dessine le flux du laboratoire puis associe chaque menace à une vérification concrète.',
        'Une liste générale de risques ne prouve pas qu’un contrôle existe sur le parcours réel du produit.',
        documentTopics: [
          'owasp-web-0c22e781eb44959d3ba2',
          'owasp-web-344230f03a3eeb2c896d',
          'owasp-web-aa42bedb0afe37624051',
        ],
        questions: [
          QuizQuestion(
            'Dans le schéma navigateur → API → dépôt, quel actif la règle de confidentialité protège-t-elle ?',
            ['Le nom du navigateur', 'Le contenu de la note privée', 'Le nombre de composants'],
            1,
            'Le contenu appartient à la personne qui a créé la note. Le schéma montre les composants qui le traitent et permet d’indiquer qui doit pouvoir le lire.',
          ),
        ],
      ),
      ProfessionalModule(
        'Authentification et mots de passe',
        'L’authentification établit une identité selon une preuve ; elle ne décide pas de tous les accès. Les mots de passe demandent un hachage adapté avec paramètres et sel gérés par une bibliothèque reconnue.',
        '# Pseudocode seulement : password_hasher n’est pas défini ni inclus ici.\n# Choisir et versionner une bibliothèque dédiée avant d’exécuter le projet.\n# empreinte = bibliothèque.hash_password(mot_de_passe)\n# valide = bibliothèque.verify_password(tentative, empreinte)',
        'Définis inscription, connexion, réinitialisation et limitation des essais avec comptes fictifs.',
        'Un hachage rapide général comme SHA-256 seul n’est pas un stockage approprié de mots de passe.',
        documentTopics: [
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/04-Authentication_Testing/07-Testing_for_Weak_Password_Policy.html',
        ],
        questions: [
          QuizQuestion(
            'Quelle conclusion tirer du pseudocode présenté dans ce module ?',
            ['Il décrit le rôle d’une bibliothèque qui reste à choisir.', 'Il prouve que la bibliothèque est installée.', 'Il autorise la lecture de toutes les notes.'],
            0,
            'Les lignes commentées décrivent le contrat attendu. Aucune bibliothèque concrète n’est appelée et la décision d’accès à une note reste distincte.',
          ),
        ],
      ),
      ProfessionalModule(
        'Sessions et révocation',
        'Une session associe les requêtes à une identité et possède un cycle de vie. Rotation, expiration, déconnexion et protection des cookies doivent être testées ; un token valide peut devenir inapproprié après un changement de droits.',
        'Set-Cookie: session=valeur-opaque; Secure; HttpOnly; SameSite=Lax; Path=/\n# Politique d’expiration et révocation à implémenter côté service.',
        'Teste session absente, expirée, remplacée et révoquée puis documente les décisions de protection CSRF.',
        'HttpOnly réduit l’accès depuis JavaScript mais ne dispense pas de traiter XSS, CSRF et autorisations.',
        documentTopics: [
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/06-Session_Management_Testing/06-Testing_for_Logout_Functionality.html',
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/06-Session_Management_Testing/02-Testing_for_Cookies_Attributes.html',
        ],
        questions: [
          QuizQuestion(
            'Quel résultat vérifie le mieux que la déconnexion a invalidé l’ancienne session ?',
            ['La page d’accueil est visible après le clic', 'Une requête ultérieure avec l’ancienne session ne peut plus lire une note privée', 'Le cookie a un autre nom dans l’inspecteur'],
            1,
            'Le contrôle porte sur l’état serveur et l’accès à une ressource authentifiée; un changement d’écran ou de cookie seul ne suffit pas.',
          ),
        ],
      ),
      ProfessionalModule(
        'Autorisations par objet',
        'Chaque accès doit vérifier que l’identité a le droit d’effectuer l’opération sur l’objet demandé. L’identifiant reçu n’est pas une preuve de propriété et un bouton masqué ne protège pas une API.',
        'note = depot.lire(note_id)\nif note.proprietaire_id != utilisateur.id:\n    refuser_acces()\nreturn note',
        'Teste lecture, modification et suppression entre deux comptes, y compris des identifiants valides appartenant à l’autre.',
        'Vérifier seulement que le compte est connecté laisse un accès possible aux objets d’un autre utilisateur.',
        documentTopics: [
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/05-Authorization_Testing/02-Testing_for_Bypassing_Authorization_Schema.html',
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/05-Authorization_Testing/04-Testing_for_Insecure_Direct_Object_References.html',
        ],
        questions: [
          QuizQuestion(
            'Que doit faire Lina lorsqu’elle demande une note de Noe avec un identifiant valide ?',
            ['Refuser l’accès à l’objet sans exposer son texte.', 'Autoriser, puisque le compte est connecté.', 'Faire confiance au bouton qui a produit la demande.'],
            0,
            'Le contrôle porte sur cette identité, cette opération et cet objet; un identifiant valide ne confère aucun droit.',
          ),
        ],
      ),
      ProfessionalModule(
        'Entrées et injection SQL',
        'Les entrées demandent un contrat de type, taille et domaine. Les paramètres SQL séparent données et syntaxe ; les identifiants de tables et clauses dynamiques doivent suivre une liste contrôlée.',
        'SELECT id, texte FROM notes\nWHERE id = :note_id AND proprietaire_id = :utilisateur_id\n-- Lier les deux valeurs avec le pilote, sans concaténation.',
        'Écris des tests de caractères spéciaux et de taille puis vérifie à la fois paramètres et filtre de propriété.',
        'Une requête paramétrée protège sa syntaxe mais ne remplace pas le contrôle des droits sur les lignes.',
        documentTopics: [
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/07-Input_Validation_Testing/05-Testing_for_SQL_Injection.html',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi une requête paramétrée avec id=? doit-elle encore vérifier le propriétaire ?',
            ['Les paramètres séparent données et syntaxe, mais n’accordent pas les droits sur la ligne.', 'Un paramètre rend chaque ligne accessible.', 'Le contrôle de propriétaire est uniquement une validation de format.'],
            0,
            'La liaison de paramètres protège l’interprétation SQL; le filtre d’autorisation décide séparément quelle ligne l’identité peut lire ou modifier.',
          ),
        ],
      ),
      ProfessionalModule(
        'Affichage et XSS',
        'Une sortie doit être adaptée au contexte d’interprétation. textContent affiche du texte ; du HTML volontairement riche demande une politique de nettoyage maintenue et des tests de contexte.',
        'const element = document.querySelector("#note");\nelement.textContent = texteRecu;\n// Le texte n’est pas traité comme du balisage HTML.',
        'Affiche des notes avec caractères de balisage et vérifie qu’elles restent du texte dans le laboratoire.',
        'Un encodage valable dans le contenu HTML n’est pas automatiquement valable dans une URL ou du code JavaScript.',
        documentTopics: [
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/07-Input_Validation_Testing/01-Testing_for_Reflected_Cross_Site_Scripting.html',
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/07-Input_Validation_Testing/02-Testing_for_Stored_Cross_Site_Scripting.html',
        ],
        questions: [
          QuizQuestion(
            'Quel est le meilleur premier traitement pour une note montrée comme texte simple dans un paragraphe ?',
            ['Affecter la donnée avec textContent.', 'Concaténer la donnée dans innerHTML.', 'Encoder pour JavaScript puis la réinterpréter comme HTML.'],
            0,
            'Le puits doit correspondre au contexte. textContent conserve la chaîne comme texte; HTML riche exige une politique de nettoyage et des contrôles distincts.',
          ),
        ],
      ),
      ProfessionalModule(
        'Requêtes sortantes et fichiers',
        'Une URL ou un chemin fourni traverse une frontière d’accès. Les destinations, redirections, résolutions et répertoires autorisés doivent être vérifiés selon la capacité réellement exposée.',
        '# Préférer un identifiant de document à un chemin fourni.\nchemin = documents_autorises[document_id]\nverifier_droit(utilisateur, document_id)\nreturn lire_document(chemin)',
        'Construis un téléchargement par identifiant et teste document absent, interdit et nom ambigu sans accéder hors du laboratoire.',
        'Vérifier une chaîne de chemin ou d’URL avant une transformation différente peut laisser un accès hors du périmètre prévu.',
        documentTopics: [
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/05-Authorization_Testing/01-Testing_Directory_Traversal_File_Include.html',
          'https://owasp.org/www-project-web-security-testing-guide/v42/4-Web_Application_Security_Testing/07-Input_Validation_Testing/19-Testing_for_Server-Side_Request_Forgery.html',
        ],
        questions: [
          QuizQuestion(
            'Quelle information manque encore pour décider de la lecture quand le document a été identifié ?',
            ['La longueur du nom du document', 'La date de création du navigateur', 'Le droit de la personne sur ce document'],
            2,
            'L’identifiant désigne le document. La décision de lecture dépend aussi de la personne et des droits qui lui sont accordés.',
          ),
        ],
      ),
      ProfessionalModule(
        'Secrets, transport et dépendances',
        'Une dépendance est un composant utilisé par le service. Note son nom et sa version réellement livrée. Un secret donne accès à une fonction et doit être réservé aux personnes ou services autorisés. Sa rotation organise son remplacement et sa révocation retire son droit d’usage. TLS protège les données en transit si la connexion et l’identité du service sont vérifiées. Les journaux et les fichiers livrés restent à examiner séparément.',
        'Configuration publique : nom du service, version\nConfiguration secrète : jeton limité au service nécessaire\nJournal : identifiant d’opération, statut, durée ; aucun jeton.',
        'Dans une fiche fictive, classe nom du service, version de bibliothèque, durée et marqueur « PRIVÉ-EXEMPLE » entre inventaire, journal et données à exclure. Rédige une ligne de journal avec identifiant d’opération, statut et durée. Vérifie que la ligne et le rapport partageable excluent le marqueur. Explique ce qu’il reste à contrôler même si la transmission est protégée.',
        'Retirer un secret de la dernière version d’un fichier ne révoque pas sa capacité et n’efface pas les copies antérieures.',
        documentTopics: [
          'https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf#page=23',
          'https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf#page=25',
          'https://github.com/OWASP/CheatSheetSeries/blob/f9bd7a92563e79f8e2e5c5da727ca0929fe4cd89/cheatsheets/Secrets_Management_Cheat_Sheet.md#L189-L229',
          'https://github.com/OWASP/CheatSheetSeries/blob/f9bd7a92563e79f8e2e5c5da727ca0929fe4cd89/cheatsheets/Logging_Cheat_Sheet.md#L182-L200',
        ],
        questions: [
          QuizQuestion(
            'Quel relevé permet de diagnostiquer une opération lente en limitant les données conservées ?',
            ['Une copie du contenu privé de la note', 'L’identifiant d’opération, le statut et la durée', 'La version de la bibliothèque seule'],
            1,
            'La durée mesure le délai. L’identifiant rattache le constat à une opération et le statut en précise l’issue. Le contenu privé est inutile pour ce diagnostic.',
          ),
        ],
      ),
      ProfessionalModule(
        'Tests, limites et journalisation',
        'Les tests de sécurité doivent vérifier des refus et leurs effets, pas seulement une page heureuse. Les limites de ressources préviennent certains abus ; les logs doivent permettre une investigation sans collecter inutilement des données sensibles.',
        'Cas : compte A lit sa note → autorisé\nCas : compte B lit la même note → refusé\nCas : nombreuses requêtes → politique bornée, erreur observable',
        'Sur papier, la règle autorise la lecture de sa propre note et limite une période fictive à deux lectures acceptées par compte. Une lecture refusée ne change ni la note ni le compteur. Pars des compteurs à zéro. Déroule trois lectures de A sur sa note, puis une lecture de B sur celle de A. Pour chacune, prédis décision, compteur avant et après et ligne de journal sans contenu privé. Vérifie aussi le début d’une nouvelle période.',
        'Un statut d’erreur ne suffit pas si l’opération a quand même modifié les données avant de répondre.',
        documentTopics: [
          'https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf#page=25',
          'https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf#page=26',
          'https://github.com/OWASP/CheatSheetSeries/blob/f9bd7a92563e79f8e2e5c5da727ca0929fe4cd89/cheatsheets/Logging_Cheat_Sheet.md#L132-L166',
        ],
        questions: [
          QuizQuestion(
            'Une API renvoie « accès refusé » après avoir déjà modifié la note. Le test passe-t-il ?',
            ['Oui, parce que le statut est une erreur.', 'Non, le test doit vérifier que l’état protégé n’a pas été modifié.', 'Oui, si le journal contient le statut.'],
            1,
            'Un refus doit préserver les données; vérifier uniquement la réponse HTTP manque un effet de bord interdit.',
          ),
          QuizQuestion(
            'Dans cet exercice, après deux lectures acceptées de A, que doit montrer la troisième dans la même période ?',
            ['Une acceptation avec compteur à 3', 'Un refus avec compteur remis à 0', 'Un refus avec compteur à 2 et note intacte'],
            2,
            'Seules les lectures acceptées incrémentent ce compteur. La limite du scénario vaut deux et la période est toujours en cours.',
          ),
        ],
      ),
      ProfessionalModule(
        'Revue et réponse aux incidents',
        'Une correction relie cause, scénario reproductible et test de régression. La procédure d’incident conserve une trace des actions, de leur provenance et des observations. Une sauvegarde doit être créée, protégée, maintenue et testée; vérifie son intégrité avant de l’employer. Après restauration, contrôle séparément les données restaurées, les droits et le fonctionnement du service avant de déclarer la reprise. Ces objectifs du CSF 2.0 guident le laboratoire; ils ne constituent pas une certification ni une procédure universelle.',
        'Fiche : scénario, impact, preuve locale, cause, correction, test et limite restante.\nReprise : version connue, données restaurées, droits et parcours contrôlés.',
        'Livre le service de notes avec rapport de revue, correctifs vérifiés et exercice de reprise en laboratoire.',
        'L’absence de défaut dans une revue ne constitue pas une garantie d’absence de vulnérabilités dans tous les usages.',
        documentTopics: [
          'https://doi.org/10.6028/NIST.CSWP.29',
        ],
        questions: [
          QuizQuestion(
            'À quel moment faut-il vérifier l’intégrité d’une sauvegarde selon les résultats de reprise étudiés ?',
            ['Avant emploi, puis vérifier séparément les éléments restaurés et le service.', 'Seulement après suppression de la copie source.', 'Le nom et la date du fichier suffisent.'],
            0,
            'La sauvegarde candidate est contrôlée avant emploi; après restauration, vérifier les actifs, les droits et le fonctionnement est un contrôle distinct.',
          ),
        ],
      ),
    ],
  ),
};
