part of '../catalog.dart';

const _scienceAccelerationLessons = <String, List<Lesson>>{
  "physics": [
    Lesson(
      id: "physics-deep-first-law-signs",
      title: "Conserver une convention de travail",
      body:
          "Un système est la partie du monde dont on fait le bilan. Un système fermé n’échange pas de matière; il peut recevoir de la chaleur ou du travail. Ici ΔU = Q − W : Q est positif si le système reçoit de la chaleur et W est positif s’il fournit du travail. Δ signifie final moins initial. U désigne l’énergie interne, en joules, et non une tension. En négligeant les variations d’énergie de mouvement et d’altitude, la convention doit être conservée jusqu’au résultat. La température décrit un état; la chaleur désigne un transfert.",
      example:
          "Q=+120 J; W=+30 J fourni : ΔU=120−30=+90 J.\nQ=+120 J; travail reçu de 30 J donc W=−30 J : ΔU=+150 J.\nSystème adiabatique, Q=0 et W=+30 J fourni : ΔU=−30 J.",
      question: "Dans ΔU=Q−W, quel W représente 30 J de travail reçu ?",
      answers: ["W=−30 J", "W=+30 J", "W=30 K"],
      correct: 0,
      explanation:
          "Le signe est défini par le sens de l’échange : le travail fourni est positif; le travail reçu est négatif.",
      chapter: "08 · Chaleur et bilans",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Un joule mesure une énergie; une différence se calcule final moins initial. Adiabatique signifie sans chaleur transférée; cela n’interdit pas un travail.",
          code: "",
        ),
        LessonSection(
          "Capacité thermique",
          "Sans changement de phase, sans travail et à capacité massique c constante, Q≈mcΔT. Avec m=0,50 kg, c=900 J/(kg·K), ΔT=+10 K, Q=+4500 J. À −10 K, Q=−4500 J. Cette approximation ne fournit ni la durée du transfert ni le comportement d’un changement de phase.",
          code: "",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "L’écriture ΔU=Q+W peut aussi être valable si W désigne le travail reçu. On ne mélange pas les deux conventions : on traduit d’abord le sens de W.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "ΔU=+90 J, +150 J et −30 J. La version ΔU=Q+w_reçu donne les mêmes résultats après traduction w_reçu=−W_fourni. Ces trois égalités sont vérifiées séparément dans validate_lessons.dart; les calculs chaleur historiques exacts restent liés à leur reçu, sans répétition de suite.",
      task:
          "Rédige les trois bilans 120/30 fourni, 120/30 reçu, 0/30 fourni; ajoute système et convention. Reproduis le raisonnement sans recopier les seuls résultats.",
      independentPractice:
          "Choisis Q=−80 J et un travail reçu de 20 J. Écris d’abord W=−20 J puis ΔU=−60 J. Explique pourquoi l’énergie interne peut baisser alors que le système reçoit un travail.",
      estimatedMinutes: 50,
      requiresPractice: true,
      documentTopics: [
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58397/index.cnxml#fs-id1172100560107",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58397/index.cnxml#fs-id1172098797330",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "physics-accel-entropy",
      title: "Faire le bilan d’entropie du système et du milieu",
      body:
          "L’entropie S est une fonction d’état : sa variation dépend des états initial et final. Son unité est J/K. Pour un échange réversible à température constante, ΔS=Qrev/T avec T en kelvins. Pour un chemin réversible où T varie, on additionne de petits Qrev/T; l’intégrale note cette limite. Un objet peut perdre de l’entropie. C’est pour un ensemble isolé, comprenant les partenaires des échanges, que l’on exige ΔStotal≥0. Fermé signifie sans échange de matière; isolé signifie sans échange d’énergie ni de matière. Ces deux mots ne sont pas interchangeables.",
      example:
          "Deux réservoirs idéaux restent à 400 K et 300 K. Q=1200 J passe du chaud au froid.\nΔSchaud=−1200/400=−3 J/K; ΔSfroid=+1200/300=+4 J/K.\nEnsemble isolé : ΔStotal=+1 J/K. Le transfert à différence finie de température est irréversible.",
      question:
          "Le réservoir chaud perd 3 J/K. Que faut-il examiner pour le second principe ?",
      answers: [
        "Le bilan de l’ensemble isolé, ici +1 J/K",
        "Le seul signe de ΔSchaud rend le transfert impossible",
        "Le bilan énergétique suffit à imposer ΔStotal=0",
      ],
      correct: 0,
      explanation:
          "Le milieu gagne 4 J/K; la somme vaut +1 J/K. Une perte locale n’est pas une baisse de l’entropie totale de l’ensemble isolé.",
      chapter: "08 · Chaleur et bilans",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Une température absolue vaut T(K)=température(°C)+273,15. On ne divise pas Q par une température en °C. Réversible est une limite idéale : chaque étape peut être inversée sans effet net sur l’ensemble.",
          code: "",
        ),
        LessonSection(
          "Température variable",
          "Pour un objet de capacité totale C=mc constante, le chemin réversible de calcul donne ΔSobjet=C ln(Tf/Ti). ln est le logarithme naturel; ln(1)=0. Même si le transfert réel est irréversible, ce chemin fictif donne la variation d’état. On n’y remplace pas Qrev par une chaleur réelle divisée arbitrairement par Tf.",
          code: "",
        ),
        LessonSection(
          "Exemple calculé",
          "Un objet de C=100 J/K passe de 300 à 400 K au contact d’un bain idéal à 400 K, sans travail ni phase. Qobjet=10000 J. ΔSobjet=100 ln(400/300)=28,7682 J/K; ΔSbain=−25 J/K; total=3,7682 J/K. L’hypothèse C constante est une donnée pédagogique, pas une mesure.",
          code: "",
        ),
        LessonSection(
          "Lecture critique de la source",
          "Le corps m58407 écrit par endroits « closed system never decreases », puis calcule une baisse d’entropie d’objet refroidi. On conserve l’original et on précise ici l’ensemble isolé. Les exemples Stirling et leurs signes ne sont pas utilisés comme solution de ce banc.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "−3/+4/+1 J/K pour les réservoirs. Objet chauffé : +10000 J; 28,7682−25=3,7682 J/K. Réservoirs à même température : somme=0 dans la limite du modèle. projects/physics_models.py::reservoir_transfer/object_heating et execution/physics-v1.json vérifient ces valeurs.",
      task:
          "Reproduis le transfert 1200 J, puis le chauffage à capacité constante. Teste Q=0, Th=Tc et T=0 K refusé. Donne Q et ΔS séparément avec leurs unités.",
      independentPractice:
          "Inverse le chauffage : objet 400→300 K, bain à 300 K. Qobjet=−10000 J, ΔSobjet=−28,7682 J/K; ΔSbain=33,3333 J/K, total=4,5651 J/K. Explique pourquoi le refroidissement ne viole pas le bilan.",
      estimatedMinutes: 60,
      requiresPractice: true,
      documentTopics: [
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58407/index.cnxml#fs-id1167584952313",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58407/index.cnxml#fs-id1167585181220",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58407/index.cnxml#fs-id1167584740582",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "physics-accel-kirchhoff",
      title: "Résoudre un nœud puis contrôler deux mailles",
      body:
          "Un nœud idéal relie des branches au même potentiel; une maille est un trajet fermé. Dans notre modèle continu stationnaire à composants localisés, la charge ne s’accumule pas au nœud : somme des courants entrants=somme des sortants. Dans une maille sans induction magnétique variable, la somme algébrique des variations de potentiel est nulle. On fixe les flèches avant de calculer. Un courant négatif indique le sens opposé à la flèche. Ce modèle ignore les résistances des fils, les transitoires et les effets électromagnétiques répartis.",
      example:
          "Topologie : source idéale 12 V entre 0 et s; Ra=100 Ω entre s et n; Rb=200 Ω entre n et 0; Rc=200 Ω entre n et 0.\nFlèches : Ia de s vers n; Ib et Ic de n vers 0.\n(12−Vn)/100=Vn/200+Vn/200 ⇒ Vn=6 V.\nIa=0,060 A; Ib=Ic=0,030 A.\nMaille b : 12−100Ia−200Ib=0; maille c : 12−100Ia−200Ic=0.",
      question:
          "Quel contrôle porte directement sur la conservation de charge au nœud n ?",
      answers: [
        "Ia−Ib−Ic=0 A",
        "Ia=Ib=Ic dans toutes les branches",
        "Additionner 12 V et 0,030 A",
      ],
      correct: 0,
      explanation:
          "Le résidu s’exprime en ampères : 0,060−0,030−0,030=0. Les courants d’une dérivation ne sont pas nécessairement égaux au courant principal.",
      chapter: "09 · Électricité et ondes",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "I=Δq/Δt en ampères mesure un débit de charge; V en volts est une énergie par charge entre deux points. Pour une résistance ohmique R>0, tension orientée dans le sens de la chute=RI. Ω×A=V. Le point 0 est la référence de potentiel, pas une réserve de courant.",
          code: "",
        ),
        LessonSection(
          "Résolution pas à pas",
          "Multiplie l’équation du nœud par 200 Ω : 2(12−Vn)=Vn+Vn. Donc 24=4Vn et Vn=6 V. Réinjecte cette valeur dans chaque loi d’Ohm, puis dans le nœud et les deux mailles : cela éprouve le modèle et le calcul.",
          code: "",
        ),
        LessonSection(
          "Frontières",
          "Avec source 0 V, les trois courants sont nuls. Si Rc est ouverte, Ic=0, Vn=8 V et Ia=Ib=0,040 A. Une branche ouverte ne s’écrit pas R=0 : R=0 est un court-circuit et sort du calculateur R>0. Il faut un autre modèle pour une inductance et un flux variable.",
          code: "",
        ),
        LessonSection(
          "Signe inversé",
          "Si Vs=−12 V et les flèches restent identiques, Vn=−6 V et les trois courants changent de signe. Ne change pas les flèches après coup pour masquer le résultat.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "Cas normal : Vn=6 V, 60/30/30 mA; trois résidus=0 dans l’arithmétique du banc. Rc ouverte : 8 V,40/40/0 mA. Vs=−12 : −6 V et −60/−30/−30 mA. Voir projects/physics_models.py::circuit, execution/physics-v1.json.",
      task:
          "Dessine exactement les quatre connexions décrites. Calcule Vn et les trois courants, puis les résidus du nœud et des deux mailles. Recommence avec source0, source−12 et branche Rc ouverte. Refuse R≤0 et NaN.",
      independentPractice:
          "Prends Rc=400 Ω. Prédis Vn avant exécution (environ6,85714 V), calcule les courants et vérifie les trois résidus. Discute pourquoi ouvrir une branche change aussi le courant dans Ra.",
      estimatedMinutes: 60,
      requiresPractice: true,
      documentTopics: [
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58455/index.cnxml#fs-id1172100596281",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58455/index.cnxml#fs-id1172096076856",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58455/index.cnxml#fs-id1172098379534",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58455/index.cnxml#fs-id1172098643648",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "physics-accel-power",
      title: "Contrôler puissance, énergie et signe de la source",
      body:
          "Une puissance est une énergie transférée par seconde : 1 W=1 J/s. Pour un dipôle, fixe u=potentiel de la borne d’entrée moins potentiel de sortie, et i entrant par cette borne. La puissance reçue vaut p=ui. Elle est positive pour une résistance dissipative et négative pour une source qui fournit de l’énergie. Pour une résistance ohmique, p=Ri²=u²/R. L’énergie est E=Pt seulement si P est constante; sinon on additionne les énergies de petits intervalles. Le watt et le kilowattheure ne mesurent pas la même grandeur.",
      example:
          "Circuit précédent : Ra100 Ω porte60 mA; Rb et Rc200 Ω portent30 mA.\nPa=0,060²×100=0,36 W; Pb=Pc=0,18 W. Total reçu=0,72 W.\nSource : i entrant à la borne positive=−0,060 A; psource=12×(−0,060)=−0,72 W. Somme=0 W.\nUne heure : E=0,72×3600=2592 J=0,00072 kWh.",
      question: "Que signifie psource=−0,72 W dans la convention récepteur ?",
      answers: [
        "La source fournit 0,72 J chaque seconde au reste du circuit",
        "La source détruit une énergie négative",
        "Le circuit a une résistance négative",
      ],
      correct: 0,
      explanation:
          "Le signe décrit le sens du transfert. Les résistances reçoivent ensemble +0,72 W et la source −0,72 W; leur somme vaut0.",
      chapter: "09 · Électricité et ondes",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Mettre au carré signifie multiplier une valeur par elle-même. 60 mA=0,060 A. Une heure=3600 s; un kilowatt=1000 W. Donc1 kWh=3,6 millions de joules.",
          code: "",
        ),
        LessonSection(
          "Erreur concrète",
          "Écrire P=0,72 kWh mélange puissance et énergie. Avec R constante, doubler la tension aux bornes d’une résistance multiplie sa puissance par4; cela ne reste pas vrai si le composant chauffe et change de résistance.",
          code: "",
        ),
        LessonSection(
          "Limite physique",
          "Le calcul vérifie un modèle idéal de dissipation. Il ne mesure pas une température et ne choisit ni une résistance réelle ni une protection électrique. Aucun montage n’est réalisé.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "Pa/Pb/Pc=0,36/0,18/0,18 W, psource=−0,72 W, bilan0 W; E=2592 J=0,00072 kWh. La source inversée donne encore des dissipations positives. projects/physics_models.py, execution/physics-v1.json.",
      task:
          "Calcule les quatre puissances signées et leur somme. Convertis l’énergie d’une heure dans les deux unités. Refais le bilan pour Vs=0 et Vs=−12 V en conservant les conventions.",
      independentPractice:
          "Conserve toutes les résistances et prends Vs=6 V. Prédis une puissance totale0,18 W et une énergie648 J sur1h avant de vérifier le calcul.",
      estimatedMinutes: 50,
      requiresPractice: true,
      documentTopics: [
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58734/index.cnxml#fs-id1170902437618",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58734/index.cnxml#fs-id1170904095862",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "physics-accel-waves",
      title: "Distinguer fréquence, propagation et aller-retour",
      body:
          "Une onde est une perturbation qui se propage. Sa période T est le temps entre deux répétitions au même point; sa fréquence f compte ces répétitions par seconde : f=1/T en hertz. La longueur d’onde λ est la distance entre deux points successifs à la même phase. La vitesse de propagation est v=λf. Un point du milieu peut osciller autour de sa position tandis que la perturbation avance. Les ondes mécaniques ont besoin d’un milieu; une onde électromagnétique peut se propager dans le vide. L’amplitude décrit la grandeur de la perturbation et ne doit pas être confondue avec λ.",
      example:
          "Onde acoustique théorique : v=340 m/s fixé; f=1000 Hz=1000 s⁻¹. T=0,001 s et λ=0,340 m.\nOnde radio plane dans le vide : c≈3,00×10^8 m/s, f=100 MHz=10^8 Hz. λ=3,00 m; T=10 ns.\nÉcho fictif revenant après20,0 ms : trajet2d, donc d=vΔt/2=3,40 m.",
      question: "Pourquoi divise-t-on par2 dans d=vΔt/2 pour cet écho ?",
      answers: [
        "Le temps couvre l’aller et le retour entre émetteur et obstacle",
        "Une fréquence est toujours doublée",
        "Le son parcourt la moitié de sa longueur d’onde",
      ],
      correct: 0,
      explanation:
          "Le trajet complet vaut2d. Oublier le retour ferait annoncer6,80 m au lieu de3,40 m.",
      chapter: "09 · Électricité et ondes",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Milli signifie10^-3, méga10^6 et nano10^-9. Un rapport m/s divisé par1/s donne des mètres. La phase désigne l’étape du cycle; deux crêtes successives ont la même phase.",
          code: "",
        ),
        LessonSection(
          "Sinusoïde en option expliquée",
          "sin varie entre−1 et1 et se répète tous les2π radians. y(x,t)=A sin(2π(x/λ−ft)) représente une onde vers+x. Le coefficient de x est k=2π/λ et celui de t est ω=2πf; v=ω/k. Pour une onde plane du vide, E et B sont transverses et leurs amplitudes vérifient E0=cB0; cette relation ne se généralise pas à tous les champs proches.",
          code: "",
        ),
        LessonSection(
          "Incertitude déclarée",
          "Pour le calcul d=vt/2, on adopte petites incertitudes types indépendantes σv=2 m/s et σt=0,0002 s. L’approximation au premier ordre donne σd=√((tσv/2)²+(vσt/2)²)=0,03945 m. Ce n’est pas une mesure réelle. Une erreur de calibration commune n’est pas supprimée par des répétitions.",
          code: "",
        ),
        LessonSection(
          "Limites",
          "v=340 m/s est une donnée du modèle, pas une constante universelle du son. Température, milieu et dispersion peuvent modifier la propagation. f=0 ne décrit pas une onde périodique dans ce banc : le calculateur refuse cette entrée.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "Acoustique :1 ms/0,34 m; radio :10 ns/3 m; écho3,4 m et σ≈0,03945 m. projects/physics_models.py et execution/physics-v1.json. Les cas négatifs de fréquence non exécutés dans v1 sont listés comme extension à vérifier, pas comme réussite acquise.",
      task:
          "Calcule T et λ pour les deux ondes, d pour l’écho, puis l’incertitude fournie. Teste f=0, un f négatif et NaN : explicite le refus. Distingue vitesse du milieu et vitesse du motif.",
      independentPractice:
          "Double f à v fixé : prédis λ divisée par2 et T divisée par2. Pour un temps d’écho nul, le modèle donne d=0; cela ne mesure pas une distance sous la résolution du capteur fictif.",
      estimatedMinutes: 60,
      requiresPractice: true,
      documentTopics: [
        "physics-book-3057f01eacd0c0cf19df",
        "physics-book-74a246d5c738cc1343c1",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58498/index.cnxml#fs-id1171241255268",
        "https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58498/index.cnxml#fs-id1171241144798",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "physics-accel-cart-dossier",
      title: "Éprouver le dossier numérique du chariot",
      body:
          "Un pas numérique remplace une évolution continue par des mises à jour. Avec Euler explicite, xnouveau=x+vancienΔt et vnouveau=vancien+aancienΔt. L’ordre compte. Pour comparer deux pas, on observe le même instant final et la même situation physique. Une erreur qui diminue quand le pas diminue renseigne sur la convergence de ce calcul; elle ne prouve pas que les hypothèses décrivent un chariot réel. Le dossier sépare cas analytique, bilan énergétique et limites de friction.",
      example:
          "Données théoriques SI : masse2 kg, traction6 N, frottement2 N opposé au mouvement, x0=0, v0=1 m/s, fin2 s. a=(6−2)/2=2 m/s². Solution continue : v=5 m/s, x=6 m.\nEuler explicite : Δt=.2/.1/.05 s ⇒ x=5.6/5.8/5.9 m.\nErreurs=.4/.2/.1 m; ratio2. ΔEc−(F−f)x=1.6/.8/.4 J.",
      question: "Quel essai mesure la convergence de ce calcul de position ?",
      answers: [
        "Comparer les erreurs à2s avec les pas.2,.1,.05 s",
        "Comparer les mêmes pas à trois durées finales différentes",
        "Obtenir une courbe lisse une seule fois",
      ],
      correct: 0,
      explanation:
          "On garde le problème et l’instant constants. Les erreurs divisées par2 quand Δt est divisé par2 sont cohérentes avec l’ordre1 sur ce cas.",
      chapter: "10 · Simulation et validation physique",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "ΣF=ma, Ec=mv²/2, travail d’une force constante colinéaire=FΔx. Une boucle répète la même mise à jour un nombre fixé de fois. Le pseudocode garde les anciennes valeurs pour Euler explicite.",
          code: "",
        ),
        LessonSection(
          "Collision inélastique",
          "Deux chariots de2 et1 kg à3 et0 m/s se collent; impulsion extérieure négligeable durant le choc. Quantité de mouvement initiale6 kg·m/s, finale(2+1)vf donc vf=2 m/s. Ec passe de9 à6 J : perte3 J. Le mouvement est conservé pour le système isolé, pas l’énergie cinétique.",
          code: "",
        ),
        LessonSection(
          "Ressort et méthode différente",
          "Ressort idéal sans frottement, m=1 kg,k=4 N/m,x0=0,1 m,v0=0. ω=√(k/m)=2 s^-1; T=π s. Euler symplectique met v à jour puis x avec la nouvelle v. À1s, pas.05/.025/.0125 s donnent erreurs≈.004626/.002293/.001141 m. L’énergie n’est pas exactement conservée : maximum relatif≈4,75/2,44/1,23 %. Refuser ωΔt≥2 dans ce banc.",
          code: "",
        ),
        LessonSection(
          "Domaine de friction",
          "Le frottement constant−2 N est valable tant que v>0. Si le calcul prévoit arrêt ou changement de sens, on refuse et demande un modèle de contact adapté; on ne garde pas un frottement qui accélérerait le chariot en sens inverse.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "Les valeurs de l’exemple sont vérifiées par projects/physics_models.py, execution/physics-v1.json. Le cas traction=frottement garde v=1 et x=2m à2s. Le choc à vitesses égales perd0J. Le domaine d’arrêt et un pas de ressort instable sont refusés.",
      task:
          "Livre tableaux au même instant, erreur analytique, résidu d’énergie, collision, ressort et données d’incertitude fictives de l’écho précédent. Implémente les deux ordres Euler distincts, puis justifie les cas limites et refus.",
      independentPractice:
          "Introduis volontairement xnouveau=x+vnouveauΔt dans la version explicite. Prédire le signe de l’erreur de position, enregistrer avant/après puis expliquer qu’il s’agit d’une autre méthode. N’affirme pas avoir mesuré une piste réelle.",
      estimatedMinutes: 80,
      requiresPractice: true,
      documentTopics: [
        "physics-book-43d32a94e4267621fa20",
        "physics-pro-3-1",
        "physics-pro-6-1",
        "physics-pro-7-1",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
  ],
  "chemistry": [
    Lesson(
      id: "chemistry-deep-reaction-quotient",
      title: "Calculer le quotient avant de prévoir le sens",
      body:
          "Une équation réversible décrit deux sens possibles. À température fixée, K caractérise l’équilibre dans une convention donnée; Q décrit le mélange présent. Pour m A + n B ⇌ x C + y D, on multiplie au numérateur les activités des produits élevées aux puissances x et y, puis on divise par celles des réactifs élevées aux puissances m et n. Une puissance est une multiplication répétée : a² = a × a. Dans l’approximation de concentrations du banc, on emploie c/c0 avec c0 = 1 mol/L. Q est alors sans dimension. Pour CO(g) + H2O(g) ⇌ CO2(g) + H2(g), tous les coefficients sont 1; les facteurs c0 se compensent. On compare Qc au Kc fourni pour la même réaction à 800 °C. Qc < Kc donne le sens produits, Qc > Kc le sens réactifs. Qc = Kc décrit l’absence d’évolution nette, avec réactions directe et inverse toujours possibles. Cette comparaison ne calcule pas la rapidité.",
      example:
          "CO(g) + H2O(g) ⇌ CO2(g) + H2(g), 800 °C, Kc = 0,640.\nConcentrations en mol/L : CO=0,0200; H2O=0,0200; CO2=0,00400; H2=0,00400.\nQc=(0,00400×0,00400)/(0,0200×0,0200)=0,0400; Qc<Kc : produits.\nAvec CO2=H2=0,0200 : Qc=1,00; Qc>Kc : réactifs.\nAvec CO2=H2=0,0160 : Qc=0,640; équilibre du modèle.",
      question: "Pour CO=H2O=0,0200 et CO2=H2=0,0160 mol/L, que vaut Qc ?",
      answers: [
        "0,640, à comparer au Kc de la même convention et température",
        "0,80 car on ne multiplie qu’un produit",
        "On ne peut conclure qu’une vitesse en mol/s",
      ],
      correct: 0,
      explanation:
          "(0,0160 × 0,0160)/(0,0200 × 0,0200) = 0,640. Les quatre concentrations sont fournies et les coefficients valent 1.",
      chapter: "08 · Équilibre et acide-base",
      objectives: [
        "Écrire le quotient depuis la réaction",
        "Calculer avec des concentrations définies",
        "Distinguer les trois directions et le domaine invalide",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Une mole compte une quantité d’entités; mol/L divise cette quantité par le volume final en litres. Un coefficient précède une formule, un indice lui appartient. Une fraction divise un numérateur par un dénominateur non nul. Aucune réaction physique n’est réalisée ici.",
          code: "",
        ),
        LessonSection(
          "Exposants",
          "Pour 2 NO2(g) ⇌ N2O4(g), le quotient normalisé est ([N2O4]/c0)/([NO2]/c0)². Avec NO2=0,0200 et N2O4=0,00400 mol/L, il vaut 10,0. On ne le compare pas au Kc de la réaction CO/H2O : c’est une autre réaction.",
          code: "",
        ),
        LessonSection(
          "Domaine et limites",
          "Concentrations finies et non négatives; CO et H2O strictement positifs; Kc fini et strictement positif. Le quotient mathématique est exactement ([CO2]/c0)([H2]/c0)/(([CO]/c0)([H2O]/c0)), c0 = 1 mol/L. Le programme v2 interprète chaque entrée comme un nombre binary64; un entier est converti d’abord dans ce format. Il multiplie et divise les fractions exactes de ces valeurs binaires, puis arrondit une seule fois vers binary64. Il renvoie 0 seulement pour un produit initial nul. Si le quotient exact positif arrondit à 0 ou dépasse la plage finie, il refuse par QuotientRangeError, sans écraser la valeur, ajouter un epsilon ou conclure un équilibre. Les entrées 1e200,1e200,2e200,2e200 et 1e-200,1e-200,2e-200,2e-200 donnent toutes deux 4. Ces valeurs extrêmes éprouvent le calcul, pas la validité chimique de concentrations idéales. CO = 0 est refusé; la tolérance relative 10^-12 porte sur l’arrondi, pas sur une incertitude expérimentale. Le modèle de concentrations n’est pas une loi générale d’activités.",
          code: "",
        ),
        LessonSection(
          "Projet calculable",
          "Dans un récipient théorique de 1 L, le premier mélange a 0,0200 mol de chaque réactif et 0,00400 mol de chaque produit. À l’avancement ξ en mol/L : réactifs=0,0200−ξ, produits=0,00400+ξ. Résoudre ((0,00400+ξ)/(0,0200−ξ))²=0,640 donne ξ=0,00666667 mol/L, réactifs=0,0133333 et produits=0,0106667 mol/L. Vérifier ensuite Qc et les bilans de C, H et O.",
          code: "",
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          "NaN comparé à K ne satisfait ni < ni >. Est-ce une preuve d’équilibre ?",
          [
            "Non, NaN est une entrée invalide à refuser",
            "Oui, toute comparaison fausse prouve l’égalité",
            "Oui, si le volume est positif",
          ],
          0,
          "L’absence d’ordre numérique n’est pas une égalité physique.",
        ),
      ],
      task:
          "Calcule les trois Qc de l’exemple, puis ξ et les concentrations finales du récipient théorique. Contrôle Qc final et bilans atomiques. Refuse concentration négative, NaN, Kc≤0 et dénominateur nul.",
      starter:
          "Réaction : CO(g)+H2O(g)⇌CO2(g)+H2(g)\nTempérature : 800 °C; Kc=0,640\nTable : CO | H2O | CO2 | H2 | Qc | direction\nUnité des entrées : mol/L; Qc sans dimension\nLimites et cas refusés : ...",
      solution:
          "Qc : 0,0400; 1,00; 0,640. ξ=0,00666667 mol/L. Réactifs finaux=0,0133333 mol/L chacun; produits=0,0106667 mol/L chacun. Carbone total=0,0240 mol d’atomes/L, oxygène=0,0480, hydrogène=0,0480; ces bilans restent constants. Voir projects/chemistry_models.py et execution/chemistry-v1.json pour l’exécution exacte de référence.",
      independentPractice:
          "Sans le tableau modèle, écris CO2(g) + H2(g) ⇌ CO(g) + H2O(g). Pour les quatre concentrations strictement positives, Qc inverse = 1/Qc et Kc inverse = 1/0,640 = 1,5625. Les étiquettes produits/réactifs et le signe de l’avancement sont inversés; le même mélange conserve le même sens physique net : les mêmes espèces augmentent et diminuent. Par exemple, Qc < Kc dans l’écriture initiale donne Qc inverse > Kc inverse; CO2 et H2 augmentent dans les deux écritures. À produit initial nul dans l’écriture initiale, Qc = 0 et le quotient inversé a un dénominateur nul : refuse cette division, puis raisonne avec l’écriture initiale. Ne manipule aucun gaz.",
      estimatedMinutes: 55,
      requiresPractice: true,
      documentTopics: [
        "chemistry-book-9da217484f45913a940e",
        "chemistry-book-9b638c35121c2b012130",
        "chemistry-book-6862cb905fafb4dc221b",
        "chemistry-book-c252354206642e47012b",
      ],
      supplementaryPractice: false,
      codeLanguage: "",
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
  ],
  "cybersecurity": [
    Lesson(
      id: "cybersecurity-deep-restore-integrity",
      title: "Distinguer empreinte connue et authenticité d’une sauvegarde",
      body:
          "Une restauration comprend un contrôle avant emploi de la copie et des contrôles après emploi sur le résultat. SHA-256 calcule une empreinte des octets. La comparer à une empreinte de référence digne de confiance détecte une différence; si un attaquant peut remplacer la copie et son empreinte attendue, cette comparaison ne prouve pas l’authenticité. Une signature ou un MAC repose sur des clés et un autre contrat. Ici aucun mot de passe n’est haché ni stocké. On conserve la copie valide et on restaure dans un emplacement distinct.",
      example:
          "Copie fictive A : octets connus; empreinte de référence conservée séparément. Copie B : un octet modifié ⇒ empreinte différente ⇒ refus. Après restauration d’A ailleurs, comparer contenu attendu, droits des objets et lecture utile du service. Une simple égalité de noms de fichiers ne suffit pas.",
      question:
          "Si la copie et le fichier de SHA attendu sont remplacés ensemble, que prouve leur égalité ?",
      answers: [
        "Seulement leur cohérence actuelle; pas leur provenance authentique",
        "Que la copie est authentique sans autre confiance",
        "Que les mots de passe sont protégés",
      ],
      correct: 0,
      explanation:
          "Une empreinte sans référence protégée n’est pas une preuve d’identité de l’émetteur. Elle ne remplace pas une signature ni un stockage de mots de passe adapté.",
      chapter: "10 · Revue et réponse aux incidents",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Un octet est une petite unité de fichier; une copie en conserve une suite. Restaurer signifie produire un état utilisable depuis une copie. Un droit décide qui peut lire/modifier un objet.",
          code: "",
        ),
        LessonSection(
          "Protocole",
          "Garder origine, version, date, chemin et empreinte attendue. Vérifier la copie avant emploi; refuser une différence. Restaurer vers un autre fichier; contrôler contenu, droits et opération utile, puis conserver les observations. Ne jamais écraser la seule copie valide pour tester un échec.",
          code: "",
        ),
        LessonSection(
          "Preuve réutilisée et limites",
          "Le reçu historique cybersecurity_notes_lab.py SHA2edcf21a…74d063 vérifie des octets fictifs et une référence calculée connue. Il est réutilisé pour ce seul extrait exact; il ne vérifie ni signature, ni permissions système, ni restauration de déploiement. Les nouveaux tests HTTP d’état restent séparés.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "Copie altérée refusée; copie intacte restaurée ailleurs et octets comparés. Preuve historique exacte dans sciences-security/execution/cybersecurity_notes_lab.jsonl. Aucun nouveau succès sur droits OS/TLS/login n’est attribué à cette leçon.",
      task:
          "Rédige le protocole de deux copies fictives et les contrôles de droits par propriétaire après restauration. Distingue chaque résultat déjà vérifié du contrôle restant à exécuter.",
      independentPractice:
          "Décris le cas où l’empreinte attendue est corrompue avec la copie. Propose où conserver une référence digne de confiance et qui a le droit de la remplacer; explicite le modèle de menace.",
      estimatedMinutes: 50,
      requiresPractice: true,
      documentTopics: [
        "NIST CSF 2.0, annexe A, PR.DS-11, RS.AN-06, RC.RP-03 et RC.RP-05 — https://doi.org/10.6028/NIST.CSWP.29",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "cybersecurity-accel-http-oracles",
      title: "Vérifier l’état après une réponse et borner une lecture",
      body:
          "Une réponse HTTP contient un statut, des en-têtes et un corps. 200 annonce ici une opération réussie,403 ou404 un refus,413 un corps trop grand. Le statut ne garantit pas à lui seul ce qui a été écrit en base. Le test relit le texte demandé après un PATCH autorisé et compare toutes les lignes protégées immédiatement après chaque refus, avant toute suppression. Content-Length annonce une taille en octets; annoncer100 puis envoyer1 octet peut bloquer une lecture sans échéance serveur. Un délai client n’impose aucune échéance au serveur.",
      example:
          "1 PATCH propre, texte='new-state-oracle : <b>fictitious</b>' ⇒200 puis GET au texte exact.\n2 Prendre snapshot des lignes; PATCH surdimensionné ⇒413; snapshot et GET identiques.\n3 Envoyer Content-Length100 avec1 octet et laisser la socket ouverte. Échéance totale du corps=.4s; réponse408; seconde lecture200 après≈.412s.",
      question:
          "Quel test manque si un refus413 est suivi directement d’un DELETE de la note ?",
      answers: [
        "Une lecture ou comparaison immédiate de l’état avant le DELETE",
        "Un autre nom pour le statut413",
        "Un SHA du message d’erreur",
      ],
      correct: 0,
      explanation:
          "La suppression peut effacer la trace d’une écriture interdite. Le snapshot immédiatement après refus détecte ce défaut.",
      chapter: "09 · Tests, limites et journalisation",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "Une socket est une connexion entre deux programmes; la boucle locale127.0.0.1 reste sur ce poste. Une base SQLite en mémoire ne conserve ici que des notes fictives. PATCH modifie une ressource, GET la lit. Un snapshot est une copie des valeurs de lignes avant une opération.",
          code: "",
        ),
        LessonSection(
          "Échéance serveur",
          "Fixer deadline=monotonic()+0.4. Tant que les octets manquent, calculer le temps restant, l’appliquer à la socket et lire un bloc disponible avec read1. Refuser si le temps manque, si la connexion se termine trop tôt ou si la taille dépasse4096. Le temps monotone mesure une durée sans dépendre d’un changement d’heure.",
          code: "",
        ),
        LessonSection(
          "Éprouver l’oracle",
          "Le mutant qui écrit 'silently wrong' est rejeté par la relecture exacte; celui qui corrompt n1 puis répond413 est rejeté par le snapshot. Les assertions passent sur l’original pour ces cas, et sur le Handler corrigé. Les programmes principaux historiques n’ont pas été rejoués.",
          code: "",
        ),
        LessonSection(
          "Limites",
          "Le serveur pédagogique est mono-thread, body deadline bornée; les en-têtes n’ont qu’un timeout d’inactivité. Ce banc ne démontre pas une disponibilité générale sous charge, ni un login, KDF, TLS ou politique navigateur.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "execution/notes-new-oracles-v1.json : les2 mutants sont rejetés pour les bonnes causes; original et correction passent les6 scénarios nouveaux; lente408, seconde GET200, lignes inchangées, threads joints. Correction old/new dans proposals/notes-correction.json.",
      task:
          "Depuis projects/new_notes_checks.py, reproduis l’oracle nouveau, les deux mutants et le corps incomplet sur loopback. Garde les causes exactes des assertions et la preuve de fermeture des serveurs.",
      independentPractice:
          "Écris un troisième mutant : modifier la note après un mauvais contrat400. Prédis l’assertion qui doit tomber, puis exécute-la avant de conclure. Ce mutant n’est pas déclaré testé par le reçu v1.",
      estimatedMinutes: 65,
      requiresPractice: true,
      documentTopics: [
        "cybersecurity-pro-9-1",
        "owasp-web-d57a0e205d5f44406dff",
        "https://docs.python.org/3.14/library/socket.html#socket.socket.settimeout — API utilisée, lecture externe non revendiquée",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
    Lesson(
      id: "cybersecurity-accel-browser-csrf",
      title: "Suivre un vrai formulaire et défendre la requête",
      body:
          "Le navigateur envoie des cookies selon leur portée et sa politique. Une origine est le triplet protocole,hôte,port; deux ports diffèrent d’origine. SameSite ne fait pas cette séparation par port. CSRF exploite une requête non voulue accompagnée de l’identité de session du navigateur. POST seul n’est pas une défense. Notre adaptation locale vérifie une origine configurée exacte et un jeton synchronisé imprévisible conservé côté session, puis autorisation et contrat d’entrée avant écriture. HttpOnly rend le cookie inaccessible à document.cookie; il n’empêche pas le navigateur de le joindre à une requête.",
      example:
          "Laboratoire :127.0.0.1:portA sert note et API;127.0.0.1:portB sert un formulaire fictif vers /form-note du portA. Session et jeton sont créés par secrets.token_urlsafe; aucun vrai compte ou mot de passe. Requête légitime : origineA et jeton correspondant ⇒200; jeton manquant/faux ⇒403 et état relu inchangé. Formulaire origineB ⇒403 et état inchangé. Ces attentes ne deviennent des observations navigateur qu’après exécution réelle réussie.",
      question:
          "Deux pages127.0.0.1 sur des ports différents sont-elles de la même origine ?",
      answers: [
        "Non, le port fait partie de l’origine; cela ne crée pas deux sites SameSite distincts",
        "Oui, le port n’intervient jamais",
        "Non, et SameSite bloque donc nécessairement leur cookie",
      ],
      correct: 0,
      explanation:
          "Les deux origines diffèrent, mais l’exercice reste même site. Il sert à observer la distinction entre origine et site sans la confondre avec un test de domaine public.",
      chapter: "06 · Affichage et XSS",
      objectives: [
        "Expliquer le modèle et ses prérequis locaux",
        "Calculer ou exécuter les cas fournis",
        "Vérifier résultat, frontière et refus",
      ],
      sections: [
        LessonSection(
          "Prérequis locaux",
          "HTML décrit le formulaire et son bouton; JavaScript fetch envoie la requête et lit une réponse JSON; textContent affecte du texte sans l’interpréter comme HTML. SQL paramétré sépare les valeurs de la requête. Les fichiers notes.html et notes.mjs montrent ces primitives en petit.",
          code: "",
        ),
        LessonSection(
          "Contrôle synchronisé",
          "GET /api/session remet le jeton en JSON à la page autorisée; le POST le remet dans X-CSRF-Token. La forme HTML locale emploierait un champ caché. Le serveur compare le jeton à celui de la session, vérifie Origin==origine configurée; absent ou null est refusé dans ce contrat strict. Les en-têtes fournis par un client HTTP de test ne prouvent pas un comportement navigateur.",
          code: "",
        ),
        LessonSection(
          "Code et attendus",
          "projects/run_browser_lab.py lance un serveur loopback éphémère et un Chromium existant, ferme contexte/navigateur/serveurs dans finally. Les tests lisent les vrais en-têtes du formulaire, recherchent le cookie sans en enregistrer la valeur, vérifient le statut et rechargent le texte. Le rendu '<b>…</b>' doit rester littéral dans le DOM. Pas d’accès externe depuis les pages.",
          code: "",
        ),
        LessonSection(
          "État réellement observé",
          "Le reçu browser-csrf-v1.json est un échec de lancement Chromium : timeout avant toute assertion UI. Ce paquet livre le projet et ses attendus, mais les cookies envoyés,Origin et rendu DOM ne sont pas encore vérifiés. Aucun succès navigateur n’est attribué aux tests HTTP directs.",
          code: "",
        ),
        LessonSection(
          "Limites",
          "HTTP local ne valide ni Secure/TLS ni login/KDF. La session est un fixture créé localement. Même origine ne signifie pas intention valide en présence de XSS; le puits textContent reste nécessaire. Les sources WSTG v4.2 et la capture distincte OWASP Prevention sont identifiées séparément en Documentation.",
          code: "",
        ),
      ],
      additionalQuestions: [],
      starter:
          "Tableau : données | hypothèses | formule | résultat avec unité | limite",
      solution:
          "Code complet fourni, attentes décrites. Preuve actuelle : browser-csrf-v1.json exit1, aucun check UI exécuté. Les assertions HTTP de new_notes_checks ne comblent pas cette limite. Un nouveau lancement nécessite une hypothèse différente et un reçu distinct.",
      task:
          "Lance le runner uniquement après coordination d’un créneau navigateur. Exige contenu exact après recharge, cookie réellement joint et Origin du formulaireB, refus403 et état inchangé. Conserve version, commande, sorties, résultat et fermeture. Si Chromium ne démarre pas, remets l’échec sans inventer de DOM.",
      independentPractice:
          "Sur les seules données fictives, ajoute un rejet d’Origin:null, un mauvais jeton et une forme au média refusé. Prédis état+statut avant lancement. Distingue les tests directs HTTP de l’observation d’un vrai navigateur.",
      estimatedMinutes: 80,
      requiresPractice: true,
      documentTopics: [
        "owasp-web-442d945c2bae1f890329",
        "owasp-web-e2359ce0db7a8f158df5",
        "https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html#synchronizer-token-pattern",
        "https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html#using-standard-headers-to-verify-origin",
      ],
      codeLanguage: "",
      supplementaryPractice: false,
      typeChecks: "",
      exercise: null,
      challenge: null,
      browserExercise: null,
      rules: [],
    ),
  ],
};
