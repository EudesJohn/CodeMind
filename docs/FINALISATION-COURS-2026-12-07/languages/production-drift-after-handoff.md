# Écart de production détecté après transfert — languages

Le transfert exclusif v04 exigeait le SHA `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55` pour `app/lib/data/curricula/professional_languages.dart`. Après le handoff envoyé au coordinateur, un contrôle a observé le SHA live `366899530fb8bd63256de0d9a210e0fc6d8b52a3cd2a5bf62a77bd69e67fa80a`.

La comparaison à la copie immuable `evidence/course-finish-20261207/languages/snapshots/catalog/app/lib/data/curricula/professional_languages.dart` (`92e6f31a...`) montre deux changements live non effectués par ce successeur :

- Go : ajout de `go test ./...` et remplacement de `go build ./cmd/service` par `go build ./cmd/taches`.
- Ruby : remplacement de l’exemple `bundle install` / `bundle exec ruby -Itest test/depense_test.rb` par `bundle lock --local`, `bundle check` et `BUNDLE_FROZEN=true bundle exec ruby test_depenses.rb`.

Le fichier live n’a pas été écrasé ni restauré. Le reçu détaillé, avec tailles, horodatage et empreintes, est `evidence/course-finish-20261207/languages/production-drift-after-handoff.json`. Le coordinateur doit décider de la provenance et de la disposition de cet écart avant toute nouvelle écriture de production. Les matrices enrichies v04 et les preuves v02/v03/v04 restent inchangées.
