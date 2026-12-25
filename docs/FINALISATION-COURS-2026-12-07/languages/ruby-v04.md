# ruby — supplément V04

**in_progress**. Périmètre du cours conservé ; aucune acceptation indépendante demandée pour le cours entier.

Les anciens succès et les remises V01/V02/V03 restent intacts. Les propositions V04 restent hors `app/lib` pendant le gel technique.

| Objectif | Production et cas | Résultat mesurable / état |
| --- | --- | --- |
| Séparer options, stdout/stderr et codes de sortie | test_cli_as_real_process et test_cli_refuses_invalid_options_without_mutation : vrais processus aide/ajout/rejeu/total/options absentes/inconnues/0x10/argument extra. | Aide0 ; Ajoute0, Deja enregistre0, total250 ; refus2 avec stdout vide et stderr non vide, total inchangé. Exécuté sur les cas liés. |
| Valider puis reprendre des dépenses sans double ajout | test_restart_replay_and_conflict, test_capacity_replay_and_restart, test_corrupt_and_oversize_imports, test_gap_and_inconsistent_history. | Reprise250, rejeu sans ajout ;128lignes acceptées/129refusée ; JSON/UTF/taille/doublon/version/null/vide/trou refusés. Exécuté sur les cas liés. |
| Verrouiller le dépôt et résoudre une publication incertaine | test_fail_before_publish_preserves_previous, test_lost_ack_is_deduplicated_after_reopen, test_lock_conflict, test_export_refuses_overwrite. | Avant panne250 inchangé ; accusé perdu : PublicationIncertaine puis rejeu et total250 ; second verrou refusé ; export existant intact. Exécuté sur les cas liés. |
| Déclarer et résoudre les dépendances du projet local | Gemfile, gemspec, Gemfile.lock ; bundle lock --local, bundle check et bundle exec avec BUNDLE_FROZEN=true. | Bundler2.6.9 ; JSON2.9.1, OptionParser0.6.0, Minitest5.25.4 disponibles ; dépendances satisfaites ;11tests/81assertions, code0. Exécuté sur les cas liés. |

## Sources réellement lues

- `evidence/course-finish-20261207/languages/sources-v04/ruby-optparse.rb` SHA `4f480370a8f6158d80c957d5ed381808c86285adff10de287221e3c97fa0ed90`, lignes [[48, 198]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/ruby-tempfile.rb` SHA `9240541072b683e896e031a8fb64a0446b682973254930ead66a0d51284c597f`, lignes [[517, 594]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/ruby-bundler.rb` SHA `0c00015724590c15d1489579f48eaa27a01858d10ec2c464ef018c8a381f839e`, lignes [[16, 30]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/ruby-io-3.4.txt` SHA `4dbfa578fb7ead43cfb4edb140c85a64411ae7d97973cffabb36460096981d81`, lignes [[2542, 2562], [3515, 3598]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/ruby-file-3.4.txt` SHA `3dc64903cedf24170bed544f2e1a60a5b5b4542e32cd556f7d42647d272cbba9`, lignes [[1463, 1497], [1951, 2025]] seulement.

## Preuves et limites

- ruby-v04-cli : Revue indépendante et extension du périmètre du cours encore ouvertes.
  Preuve `evidence/course-finish-20261207/languages/ruby-tests-v04/20261207T200728571045Z/receipt.json`, SHA `b6d93539ecd3e73f3572c03bf15386ddad902af3a98979b6fa986ab049a7319e`.
- ruby-v04-durable-ledger : Certaines histoires modifiées, concurrence multiprocessus réelle, migration/rétention et IO réelles restent à étendre ; revue indépendante ouverte.
  Preuve `evidence/course-finish-20261207/languages/ruby-tests-v04/20261207T200728571045Z/receipt.json`, SHA `b6d93539ecd3e73f3572c03bf15386ddad902af3a98979b6fa986ab049a7319e`.
- ruby-v04-failure-lock : Pannes injectées et fichiers locaux seulement ; aucune preuve de coupure électrique ni de remplacement universellement atomique.
  Preuve `evidence/course-finish-20261207/languages/ruby-tests-v04/20261207T200728571045Z/receipt.json`, SHA `b6d93539ecd3e73f3572c03bf15386ddad902af3a98979b6fa986ab049a7319e`.
- ruby-v04-bundler : Aucune installation ni publication gem ; packaging/distribution depuis environnement propre et coûts restent ouverts.
  Preuve `evidence/course-finish-20261207/languages/ruby-tests-v04/20261207T200728571045Z/receipt.json`, SHA `b6d93539ecd3e73f3572c03bf15386ddad902af3a98979b6fa986ab049a7319e`.

Les états verified ci-dessus concernent uniquement les cas du projet vérifiés par l’auteur ; ils ne valident pas tous les objectifs historiques ni les futurs travaux des apprenants.
Matrice avec tous les objectifs et lacunes conservés : `evidence/course-finish-20261207/languages/courses/ruby.json`.
