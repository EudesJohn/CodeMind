# Collision d’attribution de production — languages V05

## Constat

L’affectation actuelle `evidence/course-finish-20261207/assignments.json` (SHA `e9d9b94e4333f8ffb133c7b875de438d7549b43c519428702f3739bdd3f00950`) désigne cette session `ses_da88ba013ffeMA6U1VERRDPhIp` comme propriétaire exclusive du lot languages. Le reçu d’arrêt `evidence/course-finish-20261207/languages/handoff-v05-stop.json` (SHA `c8d660e3351447face622fa713e2aa2b36cef11aec5da3c6d5bbb03742a7b545`) nomme toutefois `ses_da88dc754ffedTMH08bbv6I7c1` comme auteur sortant et lui attribue les deux corrections des exemples `go-pro-10-1` et `ruby-pro-10-1`. Le reçu de dérive `evidence/course-finish-20261207/languages/production-drift-after-handoff.json` (SHA `d2f6827d10440eb0dfeb9584f2b985369f36571e1c5982735509b95f53f65140`) est signé sous l’observation de `ses_da88ba013ffeMA6U1VERRDPhIp`, mais précise qu’il ne constitue pas une preuve d’auteur de l’écriture. Le relevé de récupération coordinateur `evidence/course-finish-20261207/coordination-20261208/author-session-recovery.json` (SHA `a45bae3b0432091d5a9d4a2227f945331ebc70e992331f32f9d1067bb4bf565f`) confirme l’état non transférable jusqu’à réconciliation.

Les champs et SHA des deux corrections sont visibles dans le reçu v05 et son manifeste `deliveries/v05-matrix-audit-20261208T213338Z/manifest.json`. La production live est au SHA `366899530fb8bd63256de0d9a210e0fc6d8b52a3cd2a5bf62a77bd69e67fa80a`; le SHA pré-transfert est `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`.

## Disposition

La provenance reste **non réconciliée**. Aucun ancien auteur n’a été réveillé, aucune nouvelle session ni aucun enfant n’a été créé. La production n’a pas été modifiée, restaurée ou retestée. Les paquets V02/V03/V04/V05 et leurs reçus restent conservés. Les matrices demeurent `in_progress`, sans `readyForIndependentReview` ni acceptation.

Le coordinateur doit confirmer l’identité du détenteur des deux changements et leur disposition avant toute écriture de production. Tâches restantes : réconcilier les deux identifiants de session, décider si le postimage v05 et les deux corrections sont conservés ou rejetés, puis actualiser l’affectation et le reçu de décision. Aucun succès ne doit être rejoué. Reçu structuré : `evidence/course-finish-20261207/languages/author-provenance-collision-v05.json`.
