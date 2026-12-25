part of 'catalog.dart';

// Isolated complement to RECHERCHE-FINALISATION-COURS-0.11.md, 2026-12-07.
// Central inclusion and selection belong to the integration owner. No catalog
// or existing source is changed by this file. Text and exercises are original
// French teaching material, with external references rather than copied prose.
// URLs below were independently consulted. Floating documentation is not a
// pinned toolchain; expected results are exercises, not execution evidence.
// No CodeCheck or source-pattern substitute for a language runtime is supplied.
// Go/Ruby primary branches had already arrived before authoring: their entries
// below extend error-category preservation and file-lifecycle regression tests.
const languageSystemsExtensionTopics = <String, List<FoundationTopic>>{
  'go': [
    // Go site: prose CC BY 4.0, code BSD-3-Clause; keep these components distinct.
    // https://go.dev/copyright and https://go.dev/LICENSE
    FoundationTopic(
      id: 'wrapped-file-error-tests',
      title: 'Conserver la catégorie d’une erreur de fichier contextualisée',
      language: 'Go',
      explanation:
          'Les sous-tests de fichier existent déjà. Ajoutons un contexte lisible sans perdre la cause de l’échec. fmt.Errorf fabrique une erreur ; %q représente le chemin entre guillemets et %w enveloppe une autre erreur en conservant un lien vers elle. errors.Is parcourt ces liens pour reconnaître os.ErrNotExist. Comparer le seul message serait fragile : sa langue et sa forme dépendent du système. Nous distinguons un chemin absent d’un chemin qui désigne un dossier. ReadFile doit refuser ce dernier, mais le nom précis de son erreur peut varier. Les fonctions utilisées sont disponibles à partir de Go 1.16 ; relève go version avant tes essais. Ce complément réutilise testing.T et t.Run déjà enseignés.',
      example: r'''// Fichier contexte_test.go, dans le module Go du cours.
package main

import (
    "errors"
    "fmt"
    "os"
    "path/filepath"
    "testing"
)

func lireAvecContexte(chemin string) (string, error) {
    donnees, err := os.ReadFile(chemin)
    if err != nil {
        return "", fmt.Errorf("lecture de %q : %w", chemin, err)
    }
    return string(donnees), nil
}

func TestCausesLecture(t *testing.T) {
    dossier := t.TempDir()
    cas := []struct {
        nom     string
        chemin  string
        absent  bool
    }{
        {"absent", filepath.Join(dossier, "absent.txt"), true},
        {"dossier", dossier, false},
    }
    for _, c := range cas {
        t.Run(c.nom, func(t *testing.T) {
            _, err := lireAvecContexte(c.chemin)
            if err == nil {
                t.Fatal("une erreur de lecture etait attendue")
            }
            if errors.Is(err, os.ErrNotExist) != c.absent {
                t.Fatalf("categorie absence incorrecte : %v", err)
            }
        })
    }
}''',
      walkthrough:
          'Le fichier ne redéfinit ni main ni les anciens tests. t.TempDir prépare un dossier propre et son nettoyage. Le premier chemin n’est jamais créé ; le second est le dossier lui-même. Lance go test -v dans le module : les deux nouveaux sous-tests doivent réussir. Le test dossier exige seulement une erreur qui ne soit pas une absence, sans supposer un code de permission particulier. Une préparation ratée ne doit pas devenir une réussite. Le texte vide renvoyé avec err ne transforme pas cet échec en lecture réussie.',
      task:
          'Remplace uniquement %w par %v dans lireAvecContexte, puis relance go test -v : le sous-test absent doit détecter la perte de catégorie. Rétablis %w. Ajoute ensuite un fichier vide créé avec os.WriteFile dans un nouveau t.TempDir et vérifie séparément un texte vide avec err == nil. Conserve la sortie réelle et la version Go.',
      question:
          'Pourquoi %w est-il nécessaire dans cette erreur contextualisée ?',
      answers: [
        'Il crée automatiquement le fichier manquant',
        'Il conserve une cause qu’errors.Is peut reconnaître',
        'Il garantit le même message sur tous les systèmes',
      ],
      correct: 1,
      feedback:
          'Le contexte sert à lire le diagnostic ; le lien créé par %w sert à reconnaître sa cause. %v ne conserve ici que sa représentation textuelle.',
      documentTopics: [
        'https://pkg.go.dev/fmt#Errorf',
        'https://pkg.go.dev/errors#Is',
        'https://pkg.go.dev/os#ReadFile',
        'https://pkg.go.dev/testing#T.TempDir',
      ],
    ),
  ],
  'ruby': [
    // Ruby 3.4 core COPYING offers Ruby terms or BSD-2-Clause. Applicability to
    // the File/IO HTML prose was not established by the report: external links
    // and original examples only. Minitest has its own notices and version.
    FoundationTopic(
      id: 'file-block-regression-tests',
      title:
          'Tester une fermeture après exception sans confondre sauvegarde et bloc',
      language: 'Ruby',
      explanation:
          'Le mode d’ouverture et le framework Minitest sont déjà introduits. Relions-les à des cas de fichier. require "tmpdir" fournit Dir.mktmpdir : son bloc dispose d’un dossier temporaire supprimé à la sortie. File.join assemble un chemin. assert_raises attend une exception ; assert_predicate appelle ici closed? pour vérifier la fermeture. Garder une référence au fichier après son bloc permet de vérifier son état, sans le rouvrir. Une exception dans un bloc File.open entraîne la fermeture, mais n’annule pas les écritures déjà faites. Ce contrat diffère d’une sauvegarde qui doit préserver une ancienne version. Cet atelier cible Ruby 3.4 et Minitest 5.25.4, comme l’étape précédente.',
      example: r'''# Fichier test_fichiers.rb
gem "minitest", "5.25.4"
require "minitest/autorun"
require "tmpdir"

class TestFichiers < Minitest::Test
  def test_vide
    Dir.mktmpdir("atelier-ruby-") do |dossier|
      chemin = File.join(dossier, "vide.txt")
      File.open(chemin, "w:UTF-8") { |fichier| fichier.write("") }
      assert_equal "", File.read(chemin, encoding: "UTF-8")
    end
  end

  def test_absent
    Dir.mktmpdir("atelier-ruby-") do |dossier|
      chemin = File.join(dossier, "absent.txt")
      assert_raises(Errno::ENOENT) { File.read(chemin) }
    end
  end

  def test_fermeture_apres_exception
    Dir.mktmpdir("atelier-ruby-") do |dossier|
      chemin = File.join(dossier, "note.txt")
      ouvert = nil
      assert_raises(ArgumentError) do
        File.open(chemin, "w:UTF-8") do |fichier|
          ouvert = fichier
          fichier.puts "Carte"
          raise ArgumentError, "Traitement refuse"
        end
      end
      refute_nil ouvert
      assert_predicate ouvert, :closed?
      assert_equal "Carte\n", File.read(chemin, encoding: "UTF-8")
    end
  end
end''',
      walkthrough:
          'Avec la gem installée, lance ruby test_fichiers.rb. Le rapport attendu découvre trois tests, dont l’ordre peut varier. vide distingue zéro caractère d’une panne. absent reconnaît Errno::ENOENT sans lire son message. Le dernier test attend le refus puis vérifie un accès fermé et le texte effectivement écrit avant le refus. :closed? est le nom de la méthode transmis sous forme de symbole. Le fichier est ensuite rouvert pour la lecture ; on ne lit pas à travers l’ancien accès fermé.',
      task:
          'Observe les trois cas dans le vrai lanceur. Ajoute un test avec deux lignes et le mode a, en préparant d’abord le fichier dans son propre dossier temporaire. Provoque un échec en attendant un fichier vide après l’exception du dernier test, puis rétablis "Carte\n". Explique pourquoi la fermeture ne fournit pas un retour automatique au contenu précédent.',
      question: 'Que garantit la sortie du bloc File.open après ce raise ?',
      answers: [
        'La fermeture de l’accès, même si le texte écrit subsiste',
        'L’effacement de toutes les écritures du bloc',
        'La réussite de la lecture d’un autre fichier absent',
      ],
      correct: 0,
      feedback:
          'Le bloc délimite la durée d’ouverture. Il ne constitue pas une transaction de fichier et ne restaure pas une version précédente.',
      documentTopics: [
        'https://docs.ruby-lang.org/en/3.4/File.html#method-c-open',
        'https://docs.ruby-lang.org/en/3.4/IO.html#method-i-closed-3F',
        'https://docs.ruby-lang.org/en/3.4/Dir.html#method-c-mktmpdir',
        'https://raw.githubusercontent.com/minitest/minitest/v5.25.4/lib/minitest/assertions.rb',
      ],
    ),
  ],
  'kotlin': [
    // JetBrains kotlin-web-site LICENSE: Apache-2.0; preserve notices when
    // importing source. These examples are original. Coroutines is a separate
    // library; its version is not the Kotlin language or Gradle version.
    FoundationTopic(
      id: 'mutable-property-copy-experiment',
      title: 'Exercer la copie d’une liste mutable dans une data class',
      language: 'Kotlin',
      explanation:
          'La copie superficielle est déjà annoncée dans data-classes. Exerçons-la avec une propriété MutableList<String>, une liste dont les éléments peuvent changer. val empêche de remplacer la référence de la propriété ; il ne rend pas la liste immuable. copy construit un autre Sac en réutilisant ses propriétés, dont la même référence de liste. toMutableList crée une autre liste initialisée avec les mêmes éléments. Ici les éléments sont des String immuables : cette copie du conteneur suffit à isoler les ajouts et remplacements montrés. Elle ne serait pas une copie récursive d’objets mutables contenus dans une liste.',
      example: r'''// Fichier Bonjour.kt
data class Sac(val objets: MutableList<String>)

fun main() {
    val original = Sac(mutableListOf("cle"))
    val partage = original.copy()
    val isole = original.copy(objets = original.objets.toMutableList())

    partage.objets.add("carte")
    isole.objets.add("lampe")
    println(original.objets)
    println(partage.objets)
    println(isole.objets)
    println(original.objets === partage.objets)
    println(original.objets === isole.objets)
}''',
      walkthrough:
          'Compile puis lance le fichier avec l’environnement Kotlin déjà préparé. Les listes attendues sont [cle, carte], [cle, carte] et [cle, lampe], puis true et false. === vérifie l’identité des objets ; == comparerait ici le contenu des listes. isole est créé avant les ajouts : il part de la liste contenant seulement cle. Chaque val reste lié à son objet, mais add modifie cet objet. Repartir du programme entier évite de confondre l’état précédent et un nouvel essai.',
      task:
          'Remplace mutableListOf("cle") par mutableListOf<String>() : attends [carte], [carte] et [lampe], puis les mêmes identités. Repars ensuite du modèle et remplace isole.objets[0] par "corde" ; l’original doit conserver cle. Explique quelle liste chaque mutation atteint.',
      question: 'Quelle écriture isole les ajouts de cette liste de chaînes ?',
      answers: [
        'original.copy() suffit toujours',
        'Déclarer partage avec val',
        'Copier explicitement objets avec toMutableList()',
      ],
      correct: 2,
      feedback:
          'copy ne descend pas dans les propriétés. Fournir une autre liste rompt le partage du conteneur ; il faut encore examiner le type de ses éléments.',
      documentTopics: ['https://kotlinlang.org/docs/data-classes.html'],
    ),
    FoundationTopic(
      id: 'suspension-scope-cancellation',
      title: 'Suspendre un travail, attendre son scope puis l’annuler',
      language: 'Kotlin',
      explanation:
          'suspend autorise une fonction à utiliser des opérations suspendables ; ce mot ne crée ni tâche ni parallélisme. delay attend sans bloquer le thread comme Thread.sleep. runBlocking fournit ici un point d’entrée console qui bloque son thread jusqu’à la fin de son scope et de ses enfants. launch démarre une coroutine enfant et renvoie un Job ; cancel demande son annulation et join attend sa terminaison. L’annulation est coopérative : delay la reconnaît et finally réalise le nettoyage non suspendant. CoroutineStart.UNDISPATCHED fait commencer le bloc immédiatement jusqu’à sa première suspension ; nous sommes ainsi certains que son try/finally est installé avant cancel. L’atelier est aligné sur kotlinx.coroutines 1.8.0, comme les leçons de supervision et de temps virtuel qui le suivent. Sur JVM, la bibliothèque d’exécution est org.jetbrains.kotlinx:kotlinx-coroutines-core-jvm:1.8.0 ; l’atelier de temps virtuel ajoute séparément org.jetbrains.kotlinx:kotlinx-coroutines-test-jvm:1.8.0. Ces deux modules restent à la même édition. Le compilateur Kotlin, la cible JVM, le JDK d’exécution et la version des bibliothèques sont des informations distinctes à relever. Les API de cet exemple sont présentes dans les sources officielles au tag 1.8.0 ; une exécution avec cette édition ne prouve pas celle de 1.11.0.',
      example: r'''// Fichier src/main/kotlin/Bonjour.kt du projet Kotlin/JVM.
import kotlinx.coroutines.CoroutineStart
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.runBlocking

suspend fun calculer(): Int {
    delay(20L)
    return 12
}

fun main() = runBlocking {
    println(calculer())
    val tache = launch(start = CoroutineStart.UNDISPATCHED) {
        try {
            println("Demarre")
            delay(1000L)
            println("Fin normale")
        } finally {
            println("Nettoyage")
        }
    }
    tache.cancel()
    tache.join()
    println("Annulation terminee")
}''',
      walkthrough:
          'L’environnement de référence de ce lot est Kotlin/JVM 2.3.20, cible JVM 21, JDK 25.0.3 et coroutines-core-jvm 1.8.0. Enregistre le code complet dans Bonjour.kt. Dans le dossier d’essai contenant les JAR, compile avec kotlinc Bonjour.kt -jvm-target 21 -no-stdlib -no-reflect -classpath "kotlin-stdlib.jar;annotations-23.0.0.jar;kotlinx-coroutines-core-jvm-1.8.0.jar" -d bonjour.jar, puis, seulement après compilation réussie, lance java -classpath "bonjour.jar;kotlin-stdlib.jar;annotations-23.0.0.jar;kotlinx-coroutines-core-jvm-1.8.0.jar" BonjourKt. kotlin-stdlib.jar vient ici du même compilateur 2.3.20 ; les noms supposent que ces bibliothèques sont déjà présentes dans ce dossier ou remplacés par leurs chemins. Sous Unix, le séparateur de classpath est : au lieu de ;. Le JAR coroutines-test-jvm 1.8.0 sera ajouté seulement pour l’atelier de temps virtuel. La séquence attendue est 12, Demarre, Nettoyage puis Annulation terminee. calculer est attendu avant launch : il ne s’exécute pas en parallèle avec lui. Le délai de 1000 ms sert de point de suspension ; aucun temps mural exact n’est promis. Annuler ne saute pas finally.',
      task:
          'Avec les versions du projet consignées, compare le modèle puis une variante où seule tache.cancel() est retirée. Cette seconde variante doit afficher Fin normale avant Nettoyage et avant le dernier message, dont tu adapteras le texte à Fin attendue. Garde join dans les deux cas. Explique pourquoi une longue boucle de calcul sans suspension ni contrôle d’annulation demanderait un autre point de coopération.',
      question: 'Quel effet produit le mot suspend sur calculer à lui seul ?',
      answers: [
        'Il autorise la suspension sans lancer automatiquement une autre tâche',
        'Il crée toujours un nouveau thread',
        'Il annule toutes les coroutines du programme',
      ],
      correct: 0,
      feedback:
          'La création et la durée de vie du travail viennent du builder et de son scope. suspend rend possible une attente suspendable ; cancel doit encore être reconnu par le travail.',
      documentTopics: [
        'https://kotlinlang.org/docs/coroutines-basics.html#coroutine-scope-and-structured-concurrency',
        'https://kotlinlang.org/docs/coroutines-cancellation.html',
        'https://kotlinlang.org/api/kotlinx.coroutines/kotlinx-coroutines-core/kotlinx.coroutines/-coroutine-start/-u-n-d-i-s-p-a-t-c-h-e-d/',
      ],
    ),
  ],
  'lua': [
    // Lua 5.4 manual explicitly links MIT for software and associated docs;
    // credit Roberto Ierusalimschy, Luiz Henrique de Figueiredo and Waldemar
    // Celes when adapting that material. Host APIs need separate sources/rights.
    FoundationTopic(
      id: 'metatable-index-fallback',
      title: 'Limiter un objet avec une métatable et un repli __index',
      language: 'Lua',
      explanation:
          'Une métatable est une table attachée à une autre valeur pour définir certains comportements. setmetatable associe ici objet à une table de règles. Lorsqu’une clé est déjà présente directement, Lua la lit sans appeler __index. Si elle manque, la métaméthode __index reçoit l’objet et la clé demandée. Nous choisissons de renvoyer une valeur par défaut connue ou de lever une erreur pour une clé inconnue. rawget lit directement une clé sans déclencher ce repli : il permet de voir ce qui est réellement stocké. Ce modèle Lua 5.4 reste volontairement limité à la lecture ; il n’interdit pas toutes les écritures et ne constitue pas un mécanisme de sécurité. Il ne suppose aucune API de Roblox ou d’un autre hôte.',
      example: r'''-- Fichier bonjour.lua, Lua 5.4.
local defauts = { couleur = "bleu" }
local objet = { nom = "Mina" }

setmetatable(objet, {
    __index = function(_, cle)
        local valeur = defauts[cle]
        if valeur ~= nil then
            return valeur
        end
        error("Cle inconnue : " .. tostring(cle), 2)
    end
})

print(objet.nom)
print(objet.couleur)
print(rawget(objet, "couleur") == nil)
local ok, message = pcall(function()
    return objet.poids
end)
print(ok)
if not ok then
    print(message)
end''',
      walkthrough:
          'Relève lua -v et lance lua bonjour.lua avec Lua 5.4. Attends Mina, bleu, true puis false. Le dernier diagnostic doit contenir Cle inconnue : poids ; son préfixe de fichier et sa ligne dépendent du lancement. couleur vient du repli, sans être insérée dans objet, ce que confirme rawget. Le second argument 2 de error rattache le diagnostic au site appelant du repli. pcall, déjà connu, permet d’observer le refus sans terminer le programme.',
      task:
          'Ajoute objet.couleur = "vert" avant les lectures : attends vert et false pour le contrôle rawget. Mets ensuite cette clé à nil et retrouve le repli bleu. Dans un essai séparé, pars d’un objet vide : nom doit maintenant suivre le chemin d’erreur. Protège cette lecture avec pcall pour conserver le diagnostic.',
      question: 'Quand __index est-il appelé pour objet.couleur ?',
      answers: [
        'À chaque lecture, même si couleur est stockée directement',
        'Quand la clé est absente de la table objet',
        'Seulement après une écriture sur disque',
      ],
      correct: 1,
      feedback:
          'La lecture directe est prioritaire. Une valeur nil correspond à une clé absente ; le repli ne crée pas automatiquement cette clé.',
      documentTopics: [
        'https://www.lua.org/manual/5.4/manual.html#2.4',
        'https://www.lua.org/manual/5.4/manual.html#pdf-setmetatable',
        'https://www.lua.org/manual/5.4/manual.html#pdf-rawget',
      ],
    ),
  ],
  'luau': [
    // Documentation prose license was not established: external references and
    // original exercises only. Do not infer Roblox/site rights from Luau's VM.
    // Compiler/analyzer versions must be recorded; these pages are living docs.
    FoundationTopic(
      id: 'table-shape-sealing',
      title: 'Comprendre la forme scellée d’une table typée',
      language: 'Luau',
      explanation:
          'Le vérificateur de types suit la forme d’une table, c’est-à-dire les propriétés qu’il connaît. Une table locale non annotée peut commencer non scellée : ajouter une propriété enrichit alors son type. Une annotation explicite produit ici une table scellée, dont la forme ne s’étend plus par une nouvelle propriété inconnue. Cela ne gèle pas les valeurs à l’exécution : un champ déclaré peut encore être modifié. Les tables scellées acceptent aussi le sous-typage de largeur : une valeur qui possède nom et points peut être passée à une fonction qui exige seulement nom. Le mode --!strict demande ces contrôles au véritable analyseur Luau ; un interpréteur Lua ne remplace pas cet outil.',
      example: r'''--!strict
type Profil = { nom: string, points: number }

local enConstruction = {}
enConstruction.nom = "Mina"
enConstruction.points = 3

local profil: Profil = enConstruction
profil.points = 5

local function saluer(personne: { nom: string }): string
    return "Bonjour " .. personne.nom
end

print(saluer(profil))
print(profil.points)

-- Essai distinct a activer pour obtenir un diagnostic :
-- profil.niveau = 2''',
      walkthrough:
          'Enregistre atelier.luau. Avec les outils CLI installés, relève leur version, lance luau-analyze atelier.luau puis luau atelier.luau seulement si l’analyse du modèle est acceptée. Les sorties attendues sont Bonjour Mina et 5. L’annotation Profil fixe les champs connus ; l’affectation à points reste valide. La fonction ne lit que nom : recevoir un Profil plus large ne l’oblige pas à utiliser points.',
      task:
          'Active uniquement profil.niveau = 2 et relève le diagnostic de forme incompatible. Retire cette ligne, puis change le type de points en affectant un texte : attends un diagnostic de type. Corrige enfin et vérifie de nouveau les deux sorties. Ne présente pas une table scellée comme une table gelée par table.freeze.',
      question: 'Que signifie scellée dans cet exemple de typage ?',
      answers: [
        'Les champs déclarés deviennent tous immuables',
        'Le runtime interdit toute lecture',
        'La forme connue ne s’enrichit pas d’un champ inconnu',
      ],
      correct: 2,
      feedback:
          'Le scellement concerne le suivi de forme par l’analyseur. Modifier points et ajouter niveau sont deux opérations différentes pour ce type.',
      documentTopics: [
        'https://luau.org/types/tables/',
        'https://luau.org/types/',
      ],
    ),
    FoundationTopic(
      id: 'generic-reverse-copy',
      title: 'Inverser un tableau sans perdre le type de ses éléments',
      language: 'Luau',
      explanation:
          'Un paramètre générique est un nom de type choisi pour chaque appel. Dans inverser<T>, T relie le type des éléments reçus à celui des éléments renvoyés. {T} décrit ici un tableau dense : les positions 1 à #valeurs sont occupées, sans trou nil. La fonction crée une autre table, puis parcourt les indices à rebours. Son annotation ne transforme pas les éléments en texte : un tableau de nombres conserve des nombres. Le tableau vide doit produire un autre tableau vide sans lire une première position absente. Ce contrat ne décrit pas les tables à clés dispersées ni les séquences avec des trous.',
      example: r'''--!strict
local function inverser<T>(valeurs: {T}): {T}
    local resultat: {T} = {}
    for indice = #valeurs, 1, -1 do
        table.insert(resultat, valeurs[indice])
    end
    return resultat
end

local nombres: {number} = inverser({2, 4, 6})
local mots: {string} = inverser({"cle", "carte"})
local rien: {number} = inverser({} :: {number})

print(nombres[1] + 1)
print(mots[1])
print(#rien)
-- Essai de type distinct : local erreur: {string} = inverser({1, 2})''',
      walkthrough:
          'Dans atelier.luau, le modèle doit être accepté par luau-analyze puis produire 7, carte et 0 avec luau. :: {number} donne ici au littéral vide le type attendu par l’exercice. La boucle ne commence pas lorsque #valeurs vaut 0. Les résultats sont nouveaux : table.insert n’ajoute rien au tableau source. Le paramètre générique conserve une relation entre entrée et sortie ; utiliser any ferait perdre cette garantie.',
      task:
          'Teste un seul nombre et un tableau vide, puis active séparément la ligne erreur pour constater l’incompatibilité entre {number} et {string}. Retire-la ensuite. Garde une variable source contenant trois nombres et vérifie ses positions après l’appel pour confirmer qu’elles sont restées dans leur ordre initial.',
      question: 'Quel rôle joue T dans la signature d’inverser ?',
      answers: [
        'Il impose le même type d’éléments à l’entrée et à la sortie',
        'Il convertit tous les éléments en chaînes',
        'Il garantit qu’aucun tableau ne sera vide',
      ],
      correct: 0,
      feedback:
          'T représente le type choisi à l’appel. Le générique conserve ce type sans imposer une longueur ni effectuer une conversion.',
      documentTopics: [
        'https://luau.org/types/generics/',
        'https://luau.org/types/tables/',
      ],
    ),
    FoundationTopic(
      id: 'three-state-union-refinement',
      title: 'Raffiner une union à trois états par son étiquette',
      language: 'Luau',
      explanation:
          'Une union autorise plusieurs formes de valeur. Une étiquette est ici une propriété etat dont le type est une chaîne littérale précise. Le même champ permet de distinguer attente, succes et erreur. Après un test sur cette étiquette, Luau peut autoriser les champs propres à la variante : valeurs pour succes, message pour erreur. Un succès peut contenir un tableau vide ; il reste distinct d’une attente et d’un refus. Nous réutilisons les tables et leurs types pour rendre ces trois situations explicites, sans dépendre d’un service Roblox.',
      example: r'''--!strict
type Resultat = { etat: "attente" }
    | { etat: "succes", valeurs: {number} }
    | { etat: "erreur", message: string }

local function decrire(resultat: Resultat): string
    if resultat.etat == "attente" then
        return "Patiente"
    elseif resultat.etat == "succes" then
        return "Valeurs : " .. tostring(#resultat.valeurs)
    else
        return "Refus : " .. resultat.message
    end
end

print(decrire({ etat = "attente" }))
print(decrire({ etat = "succes", valeurs = {} }))
print(decrire({ etat = "succes", valeurs = {2, 4} }))
print(decrire({ etat = "erreur", message = "Entier attendu" }))''',
      walkthrough:
          'Analyse puis lance le fichier entier. Les messages attendus sont Patiente, Valeurs : 0, Valeurs : 2 et Refus : Entier attendu. Le dernier else ne reçoit que la variante erreur après élimination des deux autres. Lire resultat.valeurs avant le if serait refusé, car attente et erreur ne possèdent pas ce champ. Le contrôle de type ne valide pas à lui seul une donnée externe non typée : l’exercice construit ses valeurs localement.',
      task:
          'Ajoute un appel decrire({ etat = "succes", message = "vide" }) pour observer le diagnostic sur le champ requis manquant. Remplace-le ensuite par valeurs = {}. Déplace provisoirement une lecture de message dans la branche succes et relève le refus, puis corrige. Conserve les quatre cas initiaux.',
      question: 'Pourquoi valeurs est-il lisible dans la branche succes ?',
      answers: [
        'Tous les tableaux possèdent toujours ce champ',
        'Le test de l’étiquette a réduit l’union à la bonne variante',
        'tostring désactive le vérificateur de types',
      ],
      correct: 1,
      feedback:
          'Le raffinement suit le test de etat. Chaque variante garde ses propres champs, et un succès vide reste un succès.',
      documentTopics: [
        'https://luau.org/types/unions-and-intersections/',
        'https://luau.org/types/type-refinements/',
      ],
    ),
  ],
  'c': [
    // LLVM tool documentation: Apache-2.0 WITH LLVM-exception. The report
    // requires checking the exact Clang file's notices before redistribution.
    // Floating Clang documentation is neither the C standard nor proof that a
    // matching sanitizer runtime is installed on the learner's platform.
    FoundationTopic(
      id: 'asan-use-after-free-diagnostic',
      title:
          'Lire un diagnostic d’accès après libération avec AddressSanitizer',
      language: 'C',
      explanation:
          'malloc et free sont déjà connus. AddressSanitizer, ou ASan, est un outil du compilateur qui instrumente un programme pour détecter certains accès mémoire invalides pendant son exécution. Le programme ci-dessous contient volontairement une lecture après free : son comportement en C est indéfini, donc aucun nombre affiché n’est un résultat correct à attendre. L’objectif est de trouver l’accès, son allocation et sa libération dans le rapport de l’outil, puis de corriger la durée de vie. La procédure proposée cible un terminal Linux avec Clang et son runtime ASan disponibles. La documentation en développement ne fixe pas leur version locale ; relève clang --version. La prise en charge et les diagnostics diffèrent selon les plateformes.',
      example: r'''/* Fichier duree.c : defaut volontaire a diagnostiquer. */
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int *points = malloc(sizeof *points);
    if (points == NULL) {
        fputs("Allocation impossible\n", stderr);
        return 1;
    }
    *points = 7;
    free(points);
    printf("%d\n", *points); /* lecture invalide */
    return 0;
}''',
      walkthrough:
          'Dans le dossier d’essai, compile et lie avec clang -std=c17 -O1 -g -fsanitize=address -fno-omit-frame-pointer duree.c -o duree. Après réussite seulement, lance ./duree. Le signalement recherché est heap-use-after-free ; sa présentation et les adresses dépendent de l’outil. Si les lignes sources manquent, vérifie aussi la présence de llvm-symbolizer dans PATH. ASan s’arrête normalement à la première erreur détectée : lis d’abord celle-ci, puis corrige et relance. Un échec de liaison du runtime ne constitue pas un diagnostic de notre défaut.',
      task:
          'Relève le premier accès signalé ainsi que les lignes d’allocation et de libération. Déplace printf avant free, recompile avec les mêmes options puis relance : attends 7 et aucun signalement ASan pour cet accès. Garde le contrôle de NULL. Explique pourquoi mettre points à NULL juste après free, puis le déréférencer, ne corrigerait pas la lecture demandée.',
      question: 'Quel résultat faut-il attendre du programme défectueux en C ?',
      answers: [
        'Toujours 7, car free ne change que le nom',
        'Toujours 0',
        'Aucun résultat numérique défini ; rechercher le diagnostic ASan',
      ],
      correct: 2,
      feedback:
          'La lecture viole la durée de vie de l’allocation. Un affichage apparemment plausible ne la rend pas valide ; le correctif déplace la lecture avant free.',
      documentTopics: [
        'https://clang.llvm.org/docs/AddressSanitizer.html#usage',
        'https://clang.llvm.org/docs/AddressSanitizer.html#symbolizing-the-reports',
      ],
    ),
    FoundationTopic(
      id: 'asan-heap-bounds-diagnostic',
      title: 'Distinguer taille et dernier indice avec un diagnostic ASan',
      language: 'C',
      explanation:
          'Une allocation de trois int autorise les indices 0, 1 et 2. L’indice 3 désigne la position juste après la zone, que l’on ne peut pas lire. Le défaut de cet exercice est distinct d’une lecture après free : la zone existe encore, mais l’accès sort de ses bornes. AddressSanitizer peut signaler heap-buffer-overflow à l’endroit concerné. On doit corriger la borne et recompter les accès, plutôt que réserver arbitrairement plus de mémoire pour cacher un indice erroné. Le contrôle d’allocation et la libération restent nécessaires. ASan observe les chemins exécutés ; une exécution sans signalement ne prouve pas l’absence de tout défaut du programme.',
      example: r'''/* Fichier bornes.c : lecture hors bornes volontaire. */
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    const size_t nombre = 3;
    int *valeurs = malloc(nombre * sizeof *valeurs);
    if (valeurs == NULL) {
        fputs("Allocation impossible\n", stderr);
        return 1;
    }
    for (size_t i = 0; i < nombre; ++i) {
        valeurs[i] = (int)i + 1;
    }
    printf("%d\n", valeurs[nombre]); /* indice 3 invalide */
    free(valeurs);
    return 0;
}''',
      walkthrough:
          'Avec le même environnement Linux/Clang que l’étape précédente, utilise clang -std=c17 -O1 -g -fsanitize=address -fno-omit-frame-pointer bornes.c -o bornes puis ./bornes après compilation réussie. Recherche heap-buffer-overflow et la lecture située juste après une allocation de trois int. Le nombre d’octets dépend de sizeof(int) ; ne suppose pas une adresse ni une taille d’int universelle. Le programme fautif n’a pas de sortie numérique définie et l’arrêt ASan peut empêcher d’atteindre free.',
      task:
          'Remplace l’accès final par une boucle i < nombre qui affiche les seuls éléments valides, puis recompile et attends 1, 2 et 3 sans ce signalement. Pour un parcours vide, garde une allocation d’une capacité de trois int mais introduis une longueur logique utilisée égale à zéro : la boucle ne doit lire aucun élément. N’utilise pas nombre - 1 sans traiter le cas zéro d’un size_t.',
      question:
          'Quelle condition garde les lectures dans un tableau de nombre éléments ?',
      answers: ['i < nombre', 'i <= nombre', 'i == nombre seulement'],
      correct: 0,
      feedback:
          'La borne finale est exclue. Avec une longueur logique nulle, la condition est fausse dès le départ et aucune lecture n’est effectuée.',
      documentTopics: [
        'https://clang.llvm.org/docs/AddressSanitizer.html',
        'https://clang.llvm.org/docs/AddressSanitizer.html#limitations',
      ],
    ),
  ],
  'cpp': [
    // C++20 exercises; the linked working draft is not an ISO publication.
    // Original examples only: no redistribution licence for draft prose inferred.
    FoundationTopic(
      id: 'explicit-destructor-unwinding',
      title: 'Observer les destructeurs pendant le déroulement de pile',
      language: 'C++',
      explanation:
          'RAII et le traitement d’une exception sont déjà connus. Définissons maintenant nous-mêmes les opérations qui rendent la durée de vie observable. Un constructeur porte le nom du type ; sa liste après les deux-points initialise les membres avant son corps. Un destructeur porte ce nom précédé de ~ et s’exécute à la fin de vie de l’objet. Lorsqu’une exception rejoint un catch, les objets automatiques déjà construits des blocs quittés sont détruits dans l’ordre inverse de leur construction. C’est le déroulement de pile. Un objet du bloc extérieur reste vivant jusqu’à la sortie de ce bloc. Cet atelier C++20 utilise de petits objets locaux, sans allocation manuelle ; le destructeur se limite à une trace et ne doit pas lancer d’exception pendant le nettoyage.',
      example: r'''// Fichier durees.cpp, C++20.
#include <iostream>
#include <stdexcept>
#include <string>

struct Trace {
    std::string nom;

    explicit Trace(const std::string& etiquette) : nom(etiquette) {
        std::cout << "Construction " << nom << '\n';
    }

    ~Trace() {
        std::cout << "Destruction " << nom << '\n';
    }
};

void traiter() {
    Trace premier{"premier"};
    Trace second{"second"};
    throw std::runtime_error("Traitement refuse");
}

int main() {
    Trace exterieur{"exterieur"};
    try {
        traiter();
    } catch (const std::runtime_error&) {
        std::cout << "Refus traite\n";
    }
    std::cout << "Fin de main\n";
}''',
      walkthrough:
          'Compile avec g++ -std=c++20 -Wall -Wextra durees.cpp -o durees, puis lance le binaire après compilation réussie. Attends les constructions exterieur, premier, second, puis les destructions second et premier avant Refus traite. Fin de main précède enfin Destruction exterieur. Les trois objets sont complètement construits avant throw. explicit empêche certaines conversions implicites vers Trace ; les accolades ici demandent directement sa construction. L’objet exterieur appartient au bloc de main, qui n’est pas quitté pour atteindre ce catch.',
      task:
          'Conserve la trace du programme entier. Remplace uniquement throw par return dans traiter : les deux objets locaux doivent encore être détruits dans l’ordre second puis premier, mais Refus traite disparaît. Rétablis throw. Explique pourquoi ajouter un free sur ces objets locaux serait incorrect et pourquoi un destructeur ne doit pas propager un nouvel échec pendant ce déroulement.',
      question: 'Quel objet est détruit en premier après le throw de traiter ?',
      answers: [
        'exterieur, car il a été construit le premier',
        'second, le dernier objet local complètement construit',
        'Aucun objet tant que le catch ne le demande pas',
      ],
      correct: 1,
      feedback:
          'Les objets des blocs quittés sont détruits en ordre inverse. Le catch reçoit ensuite le contrôle ; exterieur reste dans son bloc encore actif.',
      documentTopics: [
        'https://raw.githubusercontent.com/cplusplus/draft/main/source/exceptions.tex',
      ],
    ),
    FoundationTopic(
      id: 'iterator-algorithms-empty-range',
      title: 'Trier et chercher dans une plage, même vide',
      language: 'C++',
      explanation:
          'Un itérateur représente une position dans une collection. begin désigne son début et end la position après le dernier élément. Les algorithmes utilisent la plage semi-ouverte [begin, end) : end ne se déréférence pas. Pour un vector vide, les deux positions sont égales et la plage est valide. L’en-tête algorithm fournit sort, count et find. sort réordonne les valeurs de ce vector ; count compte les valeurs égales à la cible ; find renvoie la première position correspondante ou end si elle manque. Nous calculons les itérateurs après le tri et ne changeons plus la taille du vector. La validité d’un itérateur doit être réexaminée lorsqu’une autre opération modifie sa collection.',
      example: r'''// Fichier plages.cpp, C++20.
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
    std::vector<int> valeurs{3, 2, 1, 2};
    std::sort(valeurs.begin(), valeurs.end());
    for (int valeur : valeurs) {
        std::cout << valeur << '\n';
    }
    std::cout << "Occurrences : "
              << std::count(valeurs.begin(), valeurs.end(), 2) << '\n';

    const auto trouve = std::find(valeurs.begin(), valeurs.end(), 2);
    if (trouve != valeurs.end()) {
        std::cout << "Trouve : " << *trouve << '\n';
    } else {
        std::cout << "Absent\n";
    }
}''',
      walkthrough:
          'Compile avec g++ -std=c++20 -Wall -Wextra plages.cpp -o plages puis lance le résultat. Attends 1, 2, 2, 3 sur quatre lignes, Occurrences : 2 puis Trouve : 2. La boucle for (int valeur : valeurs) lit chaque élément de la collection. Le symbole *trouve accède à l’élément de la position trouvée ; ce n’est pas une multiplication. Le if exclut end avant cet accès. Avec std::vector<int> valeurs{}, les quatre lignes d’éléments disparaissent et les deux dernières deviennent Occurrences : 0 puis Absent.',
      task:
          'Compare les collections {3, 2, 1, 2}, {} et {2}, sans changer les bornes des algorithmes. Prédis respectivement deux, zéro et une occurrences de 2. Cherche ensuite 9 avec find en gardant la protection contre end. Explique pourquoi chercher dans une plage vide est autorisé alors que déréférencer end ne l’est pas.',
      question: 'Que renvoie find si la cible manque dans la plage ?',
      answers: [
        'La position end de cette plage',
        'Toujours son premier élément',
        'Une valeur entière égale à zéro',
      ],
      correct: 0,
      feedback:
          'find renvoie une position, et end représente ici l’absence de correspondance. La vérification doit précéder tout accès avec *.',
      documentTopics: [
        'https://raw.githubusercontent.com/cplusplus/draft/main/source/algorithms.tex',
      ],
    ),
  ],
  'rust': [
    FoundationTopic(
      id: 'file-and-conversion-error-tests',
      title: 'Tester une lecture UTF-8 et distinguer une conversion refusée',
      language: 'Rust',
      explanation:
          'Result, la propagation avec ? et cargo test sont déjà enseignés. Une lecture réussie ne garantit pas que le texte représente un entier. Notre enum ErreurPoints conserve donc deux causes de types différents : une io::Error de lecture ou une ParseIntError de conversion. map_err transforme uniquement la variante Err en notre type ; ? la propage ensuite. trim retire les espaces et retours à la ligne aux extrémités avant parse::<i32>. Ce choix de format est explicite : un fichier vide n’est pas la quantité zéro. Le test écrit de vrais fichiers temporaires avec la bibliothèque standard, sans service externe ni faux système de fichiers. Il utilise un projet bibliothèque créé avec cargo new --lib atelier_fichiers ; remplace src/lib.rs par le programme entier.',
      example: r'''use std::fs;
use std::io;
use std::num::ParseIntError;
use std::path::Path;

#[derive(Debug)]
pub enum ErreurPoints {
    Lecture(io::Error),
    Conversion(ParseIntError),
}

pub fn lire_points(chemin: &Path) -> Result<i32, ErreurPoints> {
    let texte = fs::read_to_string(chemin).map_err(ErreurPoints::Lecture)?;
    texte.trim().parse::<i32>().map_err(ErreurPoints::Conversion)
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::time::{SystemTime, UNIX_EPOCH};

    #[test]
    fn fichiers_et_conversion() -> io::Result<()> {
        let instant = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("Horloge anterieure a 1970")
            .as_nanos();
        let dossier = std::env::temp_dir().join(format!(
            "atelier-rust-{}-{}", std::process::id(), instant
        ));
        fs::create_dir(&dossier)?;
        fs::write(dossier.join("valide.txt"), b"12\n")?;
        fs::write(dossier.join("vide.txt"), b"")?;
        fs::write(dossier.join("non-utf8.txt"), [0xff])?;
        fs::write(dossier.join("texte.txt"), b"douze")?;

        assert_eq!(lire_points(&dossier.join("valide.txt")).unwrap(), 12);
        assert!(matches!(
            lire_points(&dossier.join("absent.txt")),
            Err(ErreurPoints::Lecture(cause))
                if cause.kind() == io::ErrorKind::NotFound
        ));
        assert!(matches!(
            lire_points(&dossier.join("non-utf8.txt")),
            Err(ErreurPoints::Lecture(cause))
                if cause.kind() == io::ErrorKind::InvalidData
        ));
        for nom in ["vide.txt", "texte.txt"] {
            assert!(matches!(
                lire_points(&dossier.join(nom)),
                Err(ErreurPoints::Conversion(_))
            ));
        }
        fs::remove_dir_all(&dossier)?;
        Ok(())
    }
}''',
      walkthrough:
          'Lance cargo test depuis le projet et conserve rustc --version et cargo --version. #[cfg(test)] réserve ce module aux tests ; use super::* y rend disponibles les noms du module parent. matches! vérifie une forme de Result ; if ajoute ici une garde sur la catégorie de l’erreur, sans comparer son message système. Le rapport doit découvrir un test qui couvre cinq lectures. L’octet 0xff n’est pas du texte UTF-8 ; son refus précède parse. Le nom temporaire combine processus et instant ; create_dir refuse un dossier préexistant au lieu de le réutiliser. Après une réussite, seul ce dossier nouvellement créé est supprimé. Une assertion ou préparation en échec peut le laisser sur place pour diagnostic : ce petit atelier ne fournit pas un garde de nettoyage automatique.',
      task:
          'Remplace le contenu valide par b"0\n" et adapte son attente à zéro : cette réussite doit rester distincte du fichier vide. Repars du modèle, remplace b"douze" par un entier trop grand pour i32 et conserve le refus de conversion. Enfin, change volontairement l’attente 12 en 13 pour observer une vraie régression, puis rétablis-la. Ne transforme pas les erreurs en Ok(0).',
      question: 'Que doit représenter un fichier vide avec ce contrat ?',
      answers: [
        'Une erreur de conversion après une lecture réussie',
        'Toujours une erreur NotFound',
        'Un entier zéro sans erreur',
      ],
      correct: 0,
      feedback:
          'read_to_string peut réussir avec une String vide. C’est ensuite parse qui refuse l’absence de nombre ; notre enum conserve cette distinction.',
      documentTopics: [
        'https://doc.rust-lang.org/std/fs/fn.read_to_string.html',
        'https://doc.rust-lang.org/std/num/struct.ParseIntError.html',
        'https://doc.rust-lang.org/book/ch11-01-writing-tests.html',
      ],
    ),
  ],
  'assembly': [
    // Linux x86-64, NASM ELF64, System V integer/pointer convention only.
    // The ABI source is referenced, not republished or presented as Windows ABI.
    FoundationTopic(
      id: 'array-scaled-addressing',
      title: 'Parcourir un tableau par son adresse et sa longueur',
      language: 'Assembly',
      explanation:
          'Les registres, boucles et routines sont déjà connus. dq réserve ici un entier sur huit octets ; trois dq contigus forment notre petit tableau. lea charge une adresse sans lire la valeur qui s’y trouve. L’adresse rdi + rcx*8 choisit l’élément d’indice rcx : l’échelle 8 correspond à sa taille en octets. La routine reçoit l’adresse dans rdi, le nombre d’éléments dans rsi et rend la somme dans rax. cmp puis jae vérifient la borne exclue avant chaque lecture. Notre longueur est un nombre non signé ; jae est donc le branchement approprié. L’atelier reste Linux x86-64 avec NASM, pas le terminal Windows natif. Seules de petites sommes représentables sont utilisées ; aucun contrôle de débordement n’est ajouté.',
      example: r'''global _start

section .data
valeurs: dq 2, 4, 6
nombre equ ($ - valeurs) / 8

section .text
_start:
    lea rdi, [rel valeurs]
    mov esi, nombre
    call somme
    mov edi, eax
    mov eax, 60
    syscall

somme:
    xor eax, eax
    xor ecx, ecx
.encore:
    cmp rcx, rsi
    jae .fin
    add rax, [rdi + rcx*8]
    inc rcx
    jmp .encore
.fin:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits''',
      walkthrough:
          r'Enregistre tableau.asm dans le laboratoire Linux, assemble avec nasm -f elf64 tableau.asm -o tableau.o puis lie avec ld tableau.o -o tableau. Après réussite, lance ./tableau et lis immédiatement echo $?. Le code attendu est 12, sans ligne imprimée par ce programme. equ calcule une constante à l’assemblage ; $ désigne ici la position courante et permet de compter les octets du tableau. rel demande une adresse relative au pointeur d’instruction. Écrire eax ou ecx met à zéro la moitié haute de rax ou rcx. La routine n’utilise que des registres qu’elle peut modifier dans ce contrat. Un code de sortie Unix ne conserve que les huit bits bas : ce canal n’est pas une preuve de somme entière pour des valeurs arbitraires.',
      task:
          'Remplace seulement mov esi, nombre par mov esi, 0 : attends le code 0, sans lecture du premier élément. Rétablis la longueur, puis essaie dq 1, 1, 1, 1 : nombre se recalcule et le code attendu est 4. Trace les indices lus et explique pourquoi rcx égal à rsi doit quitter avant add.',
      question: 'Que signifie le facteur 8 dans [rdi + rcx*8] ?',
      answers: [
        'Le nombre obligatoire d’éléments du tableau',
        'La taille en octets d’un élément dq de ce tableau',
        'Le numéro de l’appel système de sortie',
      ],
      correct: 1,
      feedback:
          'L’indice compte des éléments ; l’adresse compte des octets. Cette échelle doit correspondre au format déclaré, et la borne doit être vérifiée séparément.',
      documentTopics: ['https://www.nasm.us/doc/nasm03.html'],
    ),
    FoundationTopic(
      id: 'sysv-c-caller-stack-alignment',
      title: 'Appeler une fonction assembleur depuis C avec une pile alignée',
      language: 'Assembly',
      explanation:
          'Passons d’un point d’entrée _start à une fonction appelée par C sous Linux x86-64 System V. Pour ces arguments entiers ou pointeurs, les premiers registres sont rdi, rsi, rdx, rcx, r8 et r9 ; le résultat entier passe par rax. rbx doit être préservé par la fonction appelée. Juste avant un call ordinaire de ce modèle, rsp est multiple de 16 ; l’adresse de retour empilée rend rsp congru à 8 modulo 16 à l’entrée suivante. Notre push rbx rétablit l’alignement avant le call interne et pop rétablit la pile avant ret. Le biais, reçu dans rdx, est conservé dans rbx pendant cet appel. Dans le fichier C, int64_t désigne un entier signé de 64 bits, size_t une longueur et const int64_t* l’adresse d’éléments que la fonction doit seulement lire. Un pointeur nul est accepté uniquement avec une longueur nulle. Ces deux fichiers ne couvrent ni arguments flottants, ni structures, ni appels variadiques, et ne décrivent pas Windows x64.',
      example: r''' ; Fichier somme.asm
global somme_avec_biais

section .text
somme_avec_biais:
    push rbx
    mov rbx, rdx
    call somme
    add rax, rbx
    pop rbx
    ret

somme:
    xor eax, eax
    xor ecx, ecx
.encore:
    cmp rcx, rsi
    jae .fin
    add rax, [rdi + rcx*8]
    inc rcx
    jmp .encore
.fin:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

// Fichier appelant.c : a enregistrer separement.
#include <inttypes.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

extern int64_t somme_avec_biais(const int64_t *valeurs,
                               size_t nombre, int64_t biais);

int main(void) {
    const int64_t valeurs[] = {2, 4, 6};
    printf("Somme : %" PRId64 "\n", somme_avec_biais(valeurs, 3, 3));
    printf("Vide : %" PRId64 "\n", somme_avec_biais(NULL, 0, 3));
    return 0;
}''',
      walkthrough:
          'Sépare les deux parties dans somme.asm et appelant.c, puis utilise nasm -f elf64 somme.asm -o somme.o et cc -std=c17 -Wall -Wextra appelant.c somme.o -o appelant. Lance ./appelant après réussite. Attends Somme : 15 puis Vide : 3. Le compilateur C fournit main et son démarrage ; ne lie pas ces fichiers avec l’ancien _start. PRId64 fournit le format d’affichage portable de int64_t ; les chaînes voisines sont concaténées par C. Au premier ret interne, rbx contient encore 3 ; au second, il a retrouvé la valeur de l’appelant C. La section GNU-stack annonce que cet objet ne demande pas une pile exécutable. Elle n’ajoute pas de vérification des adresses reçues.',
      task:
          'Ajoute dans appelant.c un tableau {-2, 4}, appelle la fonction avec sa longueur 2 et un biais 3, puis attends 5. Trace rsp modulo 16 à l’entrée externe, après push, à l’entrée interne et après pop. Conserve push et pop ; ne teste pas la robustesse en passant un pointeur invalide avec une longueur positive.',
      question:
          'Pourquoi garder le biais dans rbx et sauvegarder ce registre ?',
      answers: [
        'rbx est le seul registre capable d’additionner',
        'L’appel interne doit préserver rbx, et la fonction externe doit le rendre intact à C',
        'call conserve automatiquement tous les registres',
      ],
      correct: 1,
      feedback:
          'Le contrat System V rend rbx stable à travers l’appel interne. La sauvegarde protège aussi sa valeur initiale pour l’appelant, tout en alignant ici la pile avant call.',
      documentTopics: [
        'https://gitlab.com/x86-psABIs/x86-64-ABI/-/raw/master/x86-64-ABI/low-level-sys-info.tex',
        'https://www.nasm.us/doc/nasm03.html',
      ],
    ),
  ],
  'verilog': [
    // Icarus simulation only; no synthesis, FPGA or full IEEE conformance claim.
    FoundationTopic(
      id: 'width-signedness-four-state-time',
      title: 'Séparer largeur, signe, états inconnus et temps simulé',
      language: 'Verilog',
      explanation:
          'Le banc séparé et l’horloge sont déjà connus. Une largeur de quatre bits conserve seulement quatre bits après affectation. signed change l’interprétation du même motif : 1111 vaut 15 sans signe et -1 en complément à deux signé. Une constante comme 4’d1 porte sa largeur ; le 1 non dimensionné obéit aux règles de largeur entière des expressions, que l’option Icarus -gstrict-expr-width rend plus strictes. Un registre non initialisé vaut x, état inconnu du simulateur. Un fil sans pilote vaut z, haute impédance. Ce ne sont pas des nombres ordinaires. === et !== permettent au banc de comparer aussi les x et z, alors que == peut produire x. La directive `timescale 1ns/1ps fixe ici l’unité des délais à une nanoseconde et leur précision à une picoseconde ; elle ne mesure pas la durée réelle d’exécution du simulateur.',
      example: r'''`timescale 1ns/1ps
module banc;
  reg [3:0] non_signe;
  reg signed [3:0] signe;
  reg [3:0] inconnu;
  wire [3:0] flottant;

  initial begin
    non_signe = 4'b1111;
    signe = 4'sb1111;
    #1;
    $display("non_signe=%0d signe=%0d", non_signe, signe);
    $display("largeurs=%0d,%0d",
             $bits(non_signe + 4'd1), $bits(non_signe + 1));
    non_signe = non_signe + 4'd1;
    #1;
    $display("temps=%0d debordement=%0d", $time, non_signe);
    $display("inconnu=%b flottant=%b", inconnu, flottant);
    if (non_signe !== 4'd0) $fatal(1, "Debordement inattendu");
    if (inconnu !== 4'bxxxx) $fatal(1, "Registre deja initialise");
    if (flottant !== 4'bzzzz) $fatal(1, "Fil deja pilote");
    $finish;
  end
endmodule''',
      walkthrough:
          r'Enregistre largeurs.v et relève iverilog -V. Utilise iverilog -g2012 -gstrict-expr-width -s banc -o largeurs.vvp largeurs.v, puis vvp largeurs.vvp après réussite. Les lignes attendues sont non_signe=15 signe=-1, largeurs=4,32, temps=2 debordement=0, puis inconnu=xxxx flottant=zzzz. $bits examine la largeur d’une expression ; l’affectation suivante conserve seulement ses quatre bits de destination. $time est exprimé ici dans l’unité du module. Les assertions $fatal appartiennent au banc. La documentation Icarus décrit des écarts et options du simulateur ; elle ne remplace pas toute la norme du langage.',
      task:
          'Initialise inconnu à 4’d0 et adapte uniquement son assertion : son affichage doit devenir 0000, tandis que flottant reste zzzz. Rétablis le modèle puis remplace 4’b1111 par 4’b0111 pour non_signe : l’incrément doit produire 8 ; adapte l’assertion de débordement. Conserve des apostrophes ASCII dans le code et observe les vrais diagnostics après chaque recompilation.',
      question: 'Que représente zzzz sur flottant dans ce banc ?',
      answers: [
        'Un entier négatif sur quatre bits',
        'Un fil non piloté en haute impédance dans la simulation',
        'Une erreur de syntaxe systématique',
      ],
      correct: 1,
      feedback:
          'Un wire sans pilote est ici à z. Ce constat de simulation se distingue du registre non initialisé à x, du signe et du débordement numérique.',
      documentTopics: [
        'https://steveicarus.github.io/iverilog/usage/icarus_verilog_quirks.html',
        'https://steveicarus.github.io/iverilog/usage/getting_started.html',
      ],
    ),
    FoundationTopic(
      id: 'clocked-state-machine-priority',
      title: 'Vérifier les transitions d’une petite machine à états',
      language: 'Verilog',
      explanation:
          'Une machine à états mémorise une situation et choisit son état suivant selon ses entrées. localparam nomme ici deux codages constants, REPOS et ACTIF. Le registre etat change au front montant ; assign déduit la sortie actif de cet état courant. Le reset synchrone reste prioritaire. Dans ACTIF, arreter prend la priorité sur toute demande de démarrage simultanée ; dans REPOS, arreter bloque aussi le démarrage. Cette priorité est une règle de notre atelier, pas un automatisme de Verilog. Le banc change les commandes au front descendant, puis attend le front montant et un délai #1 avant de lire : il évite ainsi de comparer l’ancienne valeur avant l’affectation non bloquante. Une task regroupe ces opérations de banc sans décrire un nouveau circuit.',
      example: r'''// Fichier controle.v
`timescale 1ns/1ps
module controle(input wire clk, reset, demarrer, arreter,
                output wire actif);
  localparam REPOS = 1'b0, ACTIF = 1'b1;
  reg etat;
  assign actif = (etat == ACTIF);

  always @(posedge clk) begin
    if (reset) etat <= REPOS;
    else begin
      case (etat)
        REPOS: if (demarrer && !arreter) etat <= ACTIF;
        ACTIF: if (arreter) etat <= REPOS;
        default: etat <= REPOS;
      endcase
    end
  end
endmodule

// Fichier banc.v : a enregistrer separement.
`timescale 1ns/1ps
module banc;
  reg clk = 0, reset = 1, demarrer = 0, arreter = 0;
  wire actif;
  controle circuit(.clk(clk), .reset(reset), .demarrer(demarrer),
                   .arreter(arreter), .actif(actif));
  always #5 clk = ~clk;

  task verifier;
    input attendu;
    begin
      @(posedge clk);
      #1;
      if (actif !== attendu) $fatal(1, "Etat inattendu");
    end
  endtask

  initial begin
    verifier(1'b0);
    @(negedge clk); reset = 0; demarrer = 1;
    verifier(1'b1);
    @(negedge clk); demarrer = 0;
    verifier(1'b1);
    @(negedge clk); demarrer = 1; arreter = 1;
    verifier(1'b0);
    @(negedge clk); reset = 1;
    verifier(1'b0);
    $display("Scenarios acceptes");
    $finish;
  end
endmodule''',
      walkthrough:
          r'Sépare les fichiers et compile avec iverilog -g2012 -gstrict-expr-width -s banc -o controle.vvp controle.v banc.v. Lance vvp controle.vvp seulement après réussite. Le banc vérifie reset, démarrage, maintien sans demande, arrêt avec demandes simultanées, puis reset prioritaire. La sortie attendue est Scenarios acceptes sans $fatal. Lorsqu’aucune transition de la branche courante n’affecte etat, ce registre conserve sa valeur. Le default propose un retour de simulation vers REPOS si le codage n’est reconnu par aucun case ; cela ne garantit pas une récupération physique contre toute panne.',
      task:
          'Ajoute après le premier reset un essai demarrer=1 et arreter=1 depuis REPOS, attendu à 0. Corrige ensuite les entrées avant de reprendre les scénarios initiaux. Provoque une régression en remplaçant dans ACTIF le test arreter par !arreter : le banc doit la signaler ; rétablis la règle. Dessine les deux états et inscris les conditions sur les transitions.',
      question: 'Pourquoi le banc lit-il actif après le front montant et #1 ?',
      answers: [
        'Pour laisser la mise à jour non bloquante du registre se réaliser avant la comparaison',
        'Pour garantir une seconde réelle d’attente',
        'Pour éviter de devoir compiler le circuit',
      ],
      correct: 0,
      feedback:
          'La lecture arrive après la mise à jour prévue par <=. Le délai appartient à la simulation et le changement des entrées au front descendant évite une course au même front.',
      documentTopics: [
        'https://steveicarus.github.io/iverilog/usage/getting_started.html',
        'https://steveicarus.github.io/iverilog/usage/simulation.html',
      ],
    ),
  ],
  'solidity': [
    // Exact 0.8.30 compiler selected in Remix VM. Original contracts, external
    // documentation only; no live-chain deployment or security audit claim.
    FoundationTopic(
      id: 'storage-memory-calldata-experiment',
      title: 'Comparer référence storage, copie memory et entrée calldata',
      language: 'Solidity',
      explanation:
          'L’état persistant et les fonctions sont déjà connus. Un tableau dynamique uint256[] contient une suite dont la longueur peut changer. push ajoute un élément en stockage. storage désigne ici les données persistantes du contrat ; affecter ce tableau à une variable locale storage crée une référence vers les mêmes éléments. Affecter ce stockage à une variable memory copie ses éléments dans un tableau temporaire : modifier cette copie ne modifie pas l’état persistant. calldata représente les données d’entrée externes en lecture seule dans cette fonction ; l’annotation n’accorde pas une écriture sur le tableau de l’appelant. view autorise la lecture de l’état sans sa modification, pure n’utilise pas cet état. Choisis exactement le compilateur 0.8.30 et une Remix VM ; crée Emplacements.sol avec tout ce contrat.',
      example: r'''// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Emplacements {
    uint256[] private points;

    constructor() {
        points.push(2);
        points.push(4);
    }

    function lire() external view returns (uint256[] memory) {
        return points;
    }

    function copier(uint256 nouvelle) external view returns (uint256[] memory) {
        uint256[] memory copie = points;
        copie[0] = nouvelle;
        return copie;
    }

    function modifier(uint256 nouvelle) external {
        uint256[] storage referencePoints = points;
        referencePoints[0] = nouvelle;
    }

    function somme(uint256[] calldata valeurs) external pure returns (uint256 total) {
        for (uint256 i = 0; i < valeurs.length; ++i) {
            total += valeurs[i];
        }
    }
}''',
      walkthrough:
          'Après déploiement local, lire renvoie [2,4]. copier(9) renvoie [9,4], puis lire doit encore donner [2,4]. La transaction modifier(7) remplace le premier élément persistant : lire donne ensuite [7,4]. somme([2,4]) renvoie 6 et somme([]) renvoie 0 ; le résultat nommé total commence à zéro. Dans ce modèle, points garde toujours deux éléments, donc son indice 0 existe. Pour un tableau pouvant être vide, cet accès demanderait une autre garde. Ces comparaisons concernent les emplacements et les opérations montrées ; elles ne généralisent pas toute affectation entre types de référence.',
      task:
          'Compare copie et référence en relevant lire avant et après chaque appel. Ajoute provisoirement valeurs[0] = 9 dans somme : observe le refus de compilation lié à calldata, puis retire cette ligne. Essaie somme([]) et une valeur dont l’addition dépasse uint256 : la première réussit à zéro, la seconde doit refuser par le contrôle arithmétique de Solidity 0.8.30. Aucun test ne nécessite de fonds réels.',
      question: 'Quel appel du modèle modifie le tableau persistant ?',
      answers: ['copier(9)', 'somme([2,4])', 'modifier(7)'],
      correct: 2,
      feedback:
          'La variable locale storage de modifier référence points. La variable memory de copier est une copie, et somme ne lit que ses paramètres calldata.',
      documentTopics: [
        'https://docs.soliditylang.org/en/v0.8.30/types.html#data-location-and-assignment-behavior',
      ],
    ),
    FoundationTopic(
      id: 'external-call-revert-contract-tests',
      title: 'Tester un appel externe réussi et son refus sur une VM locale',
      language: 'Solidity',
      explanation:
          'Un appel à une autre instance de contrat est un appel externe. try/catch peut traiter son échec ; il ne sert pas à capturer n’importe quelle instruction du bloc appelant. Notre Reserve conserve un stock et utilise une erreur personnalisée sans paramètre, QuantiteInvalide, pour refuser zéro ou une quantité supérieure au stock. Son sélecteur identifie cette erreur dans les quatre premiers octets de la réponse. Le banc crée une réserve neuve à chaque essai, contrôle le succès avec require et vérifie aussi ce sélecteur après les appels refusés. new déploie ici une instance dans la VM locale. Ce banc de contrat est du code réellement exécutable dans Remix VM ; une lecture de ses mots-clés ne constituerait pas son exécution. Il ne manipule ni Ether ni appel arbitraire fourni par l’utilisateur.',
      example: r'''// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Reserve {
    error QuantiteInvalide();
    uint256 public stock;

    constructor(uint256 initial) {
        stock = initial;
    }

    function retirer(uint256 quantite) external returns (uint256) {
        if (quantite == 0 || quantite > stock) revert QuantiteInvalide();
        stock -= quantite;
        return stock;
    }
}

contract BancReserve {
    event VerificationReussie();

    function verifierRefus(Reserve reserve, uint256 quantite) private {
        try reserve.retirer(quantite) returns (uint256) {
            revert("Un refus etait attendu");
        } catch (bytes memory cause) {
            require(cause.length == 4, "Format de refus inattendu");
            require(bytes4(cause) == Reserve.QuantiteInvalide.selector,
                    "Autre erreur");
        }
    }

    function tester() external returns (bool) {
        Reserve reserve = new Reserve(2);
        require(reserve.retirer(1) == 1, "Premier retrait incorrect");
        verifierRefus(reserve, 0);
        require(reserve.stock() == 1, "Stock modifie apres refus de zero");
        verifierRefus(reserve, 3);
        require(reserve.stock() == 1, "Stock modifie apres depassement");
        require(reserve.retirer(1) == 0, "Dernier retrait incorrect");
        emit VerificationReussie();
        return true;
    }
}''',
      walkthrough:
          'Enregistre BancReserve.sol, compile avec 0.8.30 puis déploie BancReserve dans Remix VM. Exécute tester : attends une transaction réussie et son événement VerificationReussie ; relève aussi le résultat booléen s’il est décodé par l’outil. Le refus externe annule les effets de cet appel à Reserve ; le retrait réussi précédent reste à 1 parce que le banc capture le refus et continue. Si une attente du banc échoue, sa transaction entière est annulée. Le revert du bloc de succès de try n’est pas capturé par son propre catch : un appel qui réussit à tort fait donc échouer le test. bytes4(cause) prend ici les quatre octets du sélecteur après le contrôle de longueur. Cette reconnaissance est limitée au contrat local connu, sans authentifier une réponse externe arbitraire.',
      task:
          'Conserve le reçu réel du test. Remplace dans tester l’attente du premier retrait par 2 : la transaction doit échouer, sans événement final conservé. Rétablis 1 et relance deux fois : les deux essais doivent être indépendants car chacun construit une nouvelle réserve. Ajoute enfin un refus depuis un stock nul. Les coûts de gas, autorisations et attaques de réentrance demandent d’autres tests ; ce banc ne les valide pas.',
      question:
          'Que devient le premier retrait réussi quand le refus suivant est capturé ?',
      answers: [
        'Il reste acquis dans cette transaction qui continue ; le banc vérifie un stock de 1',
        'Il est toujours annulé avec toutes les anciennes transactions',
        'Le catch remplit automatiquement le stock',
      ],
      correct: 0,
      feedback:
          'L’appel externe en échec est annulé, puis le catch rend la main au banc. Une erreur ultérieure non traitée du banc annulerait en revanche toute sa transaction.',
      documentTopics: [
        'https://docs.soliditylang.org/en/v0.8.30/control-structures.html#try-catch',
        'https://docs.soliditylang.org/en/v0.8.30/types.html#explicit-conversions',
      ],
    ),
  ],
  'swift': [
    // Swift Book and Swift Testing retain their separate upstream notices.
    // Original lessons; main-branch references do not pin an installed toolchain.
    FoundationTopic(
      id: 'defer-success-and-throw',
      title: 'Exécuter une action de sortie avec defer après succès ou refus',
      language: 'Swift',
      explanation:
          'Les dictionnaires, optionnels et erreurs throws sont déjà connus. guard vérifie une condition ; son bloc else doit quitter la portée, par exemple avec throw. guard let extrait une valeur optionnelle et la rend disponible pour la suite si elle existe. defer enregistre une action exécutée juste avant de quitter la portée courante, par return comme par throw. Il faut avoir atteint cette instruction pour enregistrer son action ; plusieurs defer d’une même portée s’exécutent dans l’ordre inverse. Nous observons une règle de stock sans le modifier : une quantité doit être positive, le produit présent et le stock suffisant. La trace de fin n’est ni une sauvegarde ni une annulation automatique. Utilise le fichier console et le compilateur Swift du cours, en relevant swift --version.',
      example: r'''// Fichier bonjour.swift
enum ErreurStock: Error {
    case quantiteInvalide
    case produitAbsent
    case stockInsuffisant
}

func restant(produit: String, quantite: Int, stock: [String: Int]) throws -> Int {
    print("Debut de consultation")
    defer { print("Consultation terminee") }
    guard quantite > 0 else { throw ErreurStock.quantiteInvalide }
    guard let disponible = stock[produit] else { throw ErreurStock.produitAbsent }
    guard quantite <= disponible else { throw ErreurStock.stockInsuffisant }
    return disponible - quantite
}

let stock = ["pomme": 3]
for (produit, quantite) in [("pomme", 1), ("prune", 1), ("pomme", 0)] {
    do {
        let resultat = try restant(produit: produit, quantite: quantite, stock: stock)
        print("Reste : \(resultat)")
    } catch ErreurStock.produitAbsent {
        print("Produit absent")
    } catch ErreurStock.quantiteInvalide {
        print("Quantite invalide")
    } catch ErreurStock.stockInsuffisant {
        print("Stock insuffisant")
    } catch {
        print("Autre erreur : \(error)")
    }
}''',
      walkthrough:
          'Compile avec swiftc bonjour.swift -o bonjour, puis lance le résultat après réussite dans le terminal adapté au système. La boucle lit des paires, ou tuples, qu’elle décompose en produit et quantite. Chaque appel affiche Debut de consultation puis Consultation terminee avant le message de l’appelant : Reste : 2, Produit absent puis Quantite invalide. Le defer s’exécute dans la fonction, avant que le résultat ou l’erreur revienne au do-catch. La vérification du signe précède la recherche du produit. stock est une valeur reçue en lecture ; aucun retrait n’est enregistré par cette fonction.',
      task:
          'Ajoute la paire ("pomme", 4) : attends encore la trace de fin avant Stock insuffisant. Ajoute provisoirement un second defer affichant Seconde action après le premier : attends Seconde action avant Consultation terminee sur chaque chemin. Rétablis un seul defer puis explique pourquoi son exécution ne prouve pas une restauration de données.',
      question:
          'Quand le defer de restant s’exécute-t-il après produitAbsent ?',
      answers: [
        'Uniquement si le catch le rappelle',
        'Avant de rendre la main au catch de l’appelant',
        'Seulement à la fermeture du terminal',
      ],
      correct: 1,
      feedback:
          'L’action est liée à la sortie de cette portée. Elle a été enregistrée avant le guard qui échoue et s’exécute donc pendant cette sortie.',
      documentTopics: [
        'https://raw.githubusercontent.com/swiftlang/swift-book/main/TSPL.docc/LanguageGuide/ErrorHandling.md',
      ],
    ),
    FoundationTopic(
      id: 'swift-testing-stock-contract',
      title: 'Tester la règle de stock dans un package Swift',
      language: 'Swift',
      explanation:
          'Un package organise des sources en cibles et décrit leurs dépendances dans Package.swift. Une cible de test importe le module à examiner ; @testable autorise ici ses fonctions internal. Swift Testing est inclus dans les toolchains Swift 6 compatibles : il ne faut pas ajouter le dépôt main comme dépendance pour cet atelier. import Testing fournit @Test, macro qui déclare un test, et #expect, macro qui vérifie une expression et explique ses valeurs en cas d’échec. L’énumération d’erreurs adopte Equatable pour comparer une erreur attendue précise. @Test(arguments:) fournit deux quantités refusées à un même test. Chaque cas utilise ses propres données, car les tests peuvent être lancés en parallèle. Crée un dossier AtelierStock neuf avec les trois fichiers suivants ; il ne s’agit pas d’un projet SwiftUI ou Xcode.',
      example: r'''// swift-tools-version: 6.0
// Fichier Package.swift
import PackageDescription

let package = Package(
    name: "AtelierStock",
    products: [.library(name: "AtelierStock", targets: ["AtelierStock"])],
    targets: [
        .target(name: "AtelierStock"),
        .testTarget(name: "AtelierStockTests", dependencies: ["AtelierStock"])
    ]
)

// Fichier Sources/AtelierStock/Stock.swift
enum ErreurStock: Error, Equatable {
    case quantiteInvalide
    case produitAbsent
    case stockInsuffisant
}

func restant(produit: String, quantite: Int, stock: [String: Int]) throws -> Int {
    guard quantite > 0 else { throw ErreurStock.quantiteInvalide }
    guard let disponible = stock[produit] else { throw ErreurStock.produitAbsent }
    guard quantite <= disponible else { throw ErreurStock.stockInsuffisant }
    return disponible - quantite
}

// Fichier Tests/AtelierStockTests/StockTests.swift
import Testing
@testable import AtelierStock

@Test func retraitValide() throws {
    #expect(try restant(produit: "pomme", quantite: 2, stock: ["pomme": 3]) == 1)
}

@Test func produitAbsent() {
    #expect(throws: ErreurStock.produitAbsent) {
        try restant(produit: "prune", quantite: 1, stock: [:])
    }
}

@Test(arguments: [0, -1])
func quantiteRefusee(_ quantite: Int) {
    #expect(throws: ErreurStock.quantiteInvalide) {
        try restant(produit: "pomme", quantite: quantite, stock: ["pomme": 3])
    }
}

@Test func stockInsuffisant() {
    #expect(throws: ErreurStock.stockInsuffisant) {
        try restant(produit: "pomme", quantite: 4, stock: ["pomme": 3])
    }
}''',
      walkthrough:
          'Enregistre chaque partie à son chemin, en gardant la directive swift-tools-version en première ligne de Package.swift. Relève swift --version puis lance swift test à la racine du package avec une toolchain Swift 6 fournissant Testing. Attends quatre fonctions découvertes, avec deux cas pour quantiteRefusee ; la présentation du total et leur ordre dépendent du lanceur. #expect(throws: erreur) refuse aussi un appel qui réussit ou qui lève une autre erreur. La règle est la même qu’à l’étape defer, mais les traces console ont été retirées : les attentes examinent résultats et erreurs, sans dépendre de l’ordre des affichages.',
      task:
          'Remplace la soustraction finale par une addition et conserve l’échec réel de retraitValide, puis rétablis-la. Ajoute un test qui retire exactement les trois pommes et attend zéro. Garde produitAbsent sur le dictionnaire vide : l’absence d’un produit n’est pas un stock présent de quantité nulle. Si Testing n’est pas disponible, corrige l’environnement avant d’annoncer des tests réussis.',
      question: 'Que vérifie #expect(throws: ErreurStock.produitAbsent) ici ?',
      answers: [
        'Que la fermeture lève cette erreur précise',
        'Qu’une ligne quelconque contient le mot absent',
        'Que le programme ne compile pas',
      ],
      correct: 0,
      feedback:
          'La macro exécute la fermeture et contrôle son erreur. Une réussite ou un autre refus ne satisfait pas cette attente.',
      documentTopics: [
        'https://raw.githubusercontent.com/swiftlang/swift-testing/main/README.md',
        'https://raw.githubusercontent.com/swiftlang/swift-testing/main/Sources/Testing/Testing.docc/testing-for-errors-in-swift-code.md',
      ],
    ),
  ],
  'dart': [
    // Original exercises. Dart site prose/code and package:test keep their own
    // notices. Stream handling is Dart console work, with no Flutter dependency.
    FoundationTopic(
      id: 'stream-consumption-error-cancellation',
      title: 'Consommer un Stream jusqu’à sa fin, son erreur ou son annulation',
      language: 'Dart',
      explanation:
          'Une Future représente un résultat à venir ; un Stream fournit une succession d’événements, puis sa fin. Une fonction async* produit ici un flux à abonnement unique et yield émet une valeur. await for attend et traite ses valeurs dans l’ordre. Une exception du générateur devient un événement d’erreur ; dans cette consommation, elle quitte la boucle vers le gestionnaire et le générateur se termine. break quitte volontairement await for et annule cet abonnement ; la sortie attend le nettoyage de notre générateur. finally fonctionne aussi lorsqu’aucune valeur n’a été émise. Chaque appel de points crée un nouveau flux : réécouter le même flux à abonnement unique serait un autre contrat, généralement refusé. Ces opérations asynchrones ne créent pas automatiquement du parallélisme.',
      example: r'''// Fichier bonjour.dart
import 'dart:async';

Stream<int> points(List<int> source) async* {
  try {
    for (final valeur in source) {
      if (valeur < 0) throw FormatException('Point negatif');
      yield valeur;
    }
  } finally {
    print('Producteur termine');
  }
}

Future<void> observer(List<int> source, {bool interrompre = false}) async {
  try {
    await for (final valeur in points(source)) {
      print(valeur);
      if (interrompre) break;
    }
  } on FormatException catch (erreur) {
    print(erreur.message);
  }
}

Future<void> main() async {
  print('Vide');
  await observer([]);
  print('Complet');
  await observer([2, 4]);
  print('Erreur');
  await observer([2, -1, 4]);
  print('Arret apres une valeur');
  await observer([2, 4], interrompre: true);
}''',
      walkthrough:
          'Relève dart --version, analyse bonjour.dart puis lance dart run bonjour.dart. Le paramètre nommé interrompre se fournit avec son étiquette ; il vaut false si l’appel l’omet. Vide est suivi seulement de Producteur termine. Complet est suivi de 2, 4 puis Producteur termine. Erreur est suivi de 2, Producteur termine puis Point negatif : le 4 n’est pas émis après throw. Arret apres une valeur est suivi de 2 puis Producteur termine, sans 4. Le nettoyage du producteur précède ici le catch, car l’exception sort de son try/finally avant de parvenir au consommateur.',
      task:
          'Essaie [0] : zéro doit être émis comme une valeur réussie. Compare ensuite [] et [-1] pour distinguer fin sans valeur et erreur sans valeur. Retire uniquement break en conservant interrompre à true : la dernière consommation doit alors recevoir aussi 4. Rétablis la sortie anticipée et explique pourquoi cet essai ne décrit pas un flux broadcast à plusieurs auditeurs.',
      question: 'Que provoque le break de cette boucle await for ?',
      answers: [
        'Il annule l’abonnement et permet au générateur de nettoyer sa portée',
        'Il transforme le flux en tableau infini',
        'Il garantit que tous les événements restants seront consommés',
      ],
      correct: 0,
      feedback:
          'La sortie anticipée cesse de consommer ce flux. Notre async* passe alors par finally ; une nouvelle consommation doit recevoir son propre flux.',
      documentTopics: [
        'https://dart.dev/libraries/async/using-streams',
        'https://api.dart.dev/dart-async/StreamIterator/cancel.html',
      ],
    ),
    FoundationTopic(
      id: 'package-test-stream-contract',
      title: 'Vérifier les événements et le nettoyage avec package:test',
      language: 'Dart',
      explanation:
          'Un test de flux doit attendre la vérification complète. package:test fournit test et expectLater ; emitsInOrder décrit une succession d’événements, emitsError une erreur et emitsDone la fin. isA<FormatException>() vérifie le type de cette erreur. Le générateur ci-dessous reprend la règle des points et ajoute une fonction de nettoyage facultative ; void Function()? annonce cette fonction nullable et ?.call() l’appelle seulement si elle est présente. Le test d’annulation vérifie son effet après break sans attendre un délai arbitraire. Crée un dossier atelier_streams avec les trois fichiers complets. Cet atelier exige Dart 3.11 ou ultérieur et package:test 1.32.0, dont la contrainte SDK est ^3.11.0 ; conserve pubspec.lock et les versions réellement résolues.',
      example: r'''# Fichier pubspec.yaml
name: atelier_streams
environment:
  sdk: '>=3.11.0 <4.0.0'
dev_dependencies:
  test: 1.32.0

// Fichier lib/points.dart : a enregistrer separement.
import 'dart:async';

Stream<int> points(Iterable<int> source, {void Function()? onClose}) async* {
  try {
    for (final valeur in source) {
      if (valeur < 0) throw FormatException('Point negatif');
      yield valeur;
    }
  } finally {
    onClose?.call();
  }
}

// Fichier test/points_test.dart : a enregistrer separement.
import 'package:atelier_streams/points.dart';
import 'package:test/test.dart';

void main() {
  test('fin sans valeur', () async {
    await expectLater(points([]), emitsDone);
  });
  test('valeurs dans leur ordre puis fin', () async {
    await expectLater(points([2, 4]), emitsInOrder([2, 4, emitsDone]));
  });
  test('erreur puis fin sans valeur ulterieure', () async {
    await expectLater(
      points([2, -1, 4]),
      emitsInOrder([2, emitsError(isA<FormatException>()), emitsDone]),
    );
  });
  test('annulation apres une valeur et nettoyage', () async {
    var ferme = false;
    final recues = <int>[];
    await for (final valeur in points([2, 4], onClose: () => ferme = true)) {
      recues.add(valeur);
      break;
    }
    expect(recues, [2]);
    expect(ferme, isTrue);
  });
}''',
      walkthrough:
          'Le premier bloc est du YAML, les deux suivants du Dart : sépare-les aux chemins indiqués. À la racine du dossier, lance dart pub get, puis dart analyze et dart test si la résolution et l’analyse réussissent. Les quatre tests doivent réussir dans le véritable lanceur. expectLater renvoie une Future attendue par chaque test ; une simple impression d’événements ne vérifierait pas leur contrat. Le troisième test exige aussi la fin après l’erreur, afin qu’un 4 supplémentaire soit détecté. Chaque test crée son propre flux et ses propres variables. Aucune durée de réseau ni minuterie n’est supposée.',
      task:
          'Change le générateur en remplaçant le refus négatif par yield 0 suivi de continue : le test d’erreur doit échouer, puis rétablis throw. Retire provisoirement onClose?.call() : le test d’annulation doit détecter le nettoyage absent. Rétablis-le et ajoute un test du flux [0] avec emitsInOrder([0, emitsDone]). Conserve sorties et versions ; une dépendance non résolue n’est pas un test réussi.',
      question: 'Pourquoi attendre expectLater dans un test asynchrone ?',
      answers: [
        'Pour convertir automatiquement une erreur en donnée',
        'Pour que le test attende la comparaison des événements jusqu’à son terme',
        'Pour rendre le flux réutilisable à l’infini',
      ],
      correct: 1,
      feedback:
          'Le test doit rester actif pendant cette vérification asynchrone. L’attente porte sur la vraie consommation et ses assertions, sans remplacer l’exécution du lanceur.',
      documentTopics: [
        'https://dart.dev/tools/testing',
        'https://pub.dev/api/packages/test/versions/1.32.0',
        'emitsInOrder, emitsError et emitsDone (test 1.32.0) — https://github.com/dart-lang/test/blob/test-v1.32.0/pkgs/matcher/lib/src/expect/stream_matchers.dart',
      ],
    ),
  ],
  'cobol': [
    // GnuCOBOL 3.2 course target. The external HTML guide identifies itself as
    // July2020 / 3.1 RC-1; it is not relabelled as a 3.2 manual or copied here.
    FoundationTopic(
      id: 'line-sequential-file-status',
      title: 'Lire un fichier ligne par ligne en contrôlant FILE STATUS',
      language: 'COBOL',
      explanation:
          'Les divisions, enregistrements et boucles PERFORM sont déjà connus. SELECT relie un nom interne à un fichier ; ORGANIZATION LINE SEQUENTIAL traite des lignes de texte, à distinguer d’un fichier SEQUENTIAL contenant des enregistrements d’un autre format. La FILE SECTION décrit ici un tampon de 80 caractères. FILE STATUS désigne un champ de deux caractères actualisé par les opérations : 00 indique la réussite, 10 la fin normale de lecture et 35 un fichier non optionnel absent. OPEN INPUT ouvre sans créer ni tronquer le fichier. Une ouverture refusée ne doit pas être suivie de READ ou CLOSE sur ce fichier non ouvert. EVALUATE choisit un cas et WHEN OTHER traite les autres statuts. Cet atelier GnuCOBOL 3.2 reste limité à de petits fichiers de moins de 10 000 lignes ASCII, chacune de 80 caractères au plus ; ce n’est pas un lecteur CSV ou un contrat d’encodage mainframe.',
      example: r'''identification division.
program-id. lecture-notes.
environment division.
input-output section.
file-control.
    select not optional notes assign to "notes-atelier.txt"
        organization is line sequential
        file status is etat-fichier.
data division.
file section.
fd notes.
01 ligne pic x(80).
working-storage section.
01 etat-fichier pic xx.
01 fin-lecture pic 9 value 0.
01 nombre-lignes pic 9(4) value 0.
procedure division.
    move 0 to return-code
    open input notes
    evaluate etat-fichier
        when "00"
            perform until fin-lecture = 1
                read notes end-read
                evaluate etat-fichier
                    when "00"
                        display function trim(ligne trailing)
                        add 1 to nombre-lignes
                    when "10"
                        move 1 to fin-lecture
                    when other
                        display "Lecture refusee, statut=" etat-fichier
                        move 1 to fin-lecture
                        move 1 to return-code
                end-evaluate
            end-perform
            close notes
            if etat-fichier not = "00"
                display "Fermeture refusee, statut=" etat-fichier
                move 1 to return-code
            end-if
            display "Lignes lues=" nombre-lignes
        when "35"
            display "Fichier absent"
            move 1 to return-code
        when other
            display "Ouverture refusee, statut=" etat-fichier
            move 1 to return-code
    end-evaluate
    stop run.''',
      walkthrough:
          'Enregistre lecture-notes.cob et relève cobc -V. Depuis son dossier, crée notes-atelier.txt contenant Carte puis Lampe sur deux lignes. Compile avec cobc -x -free lecture-notes.cob -o lecture-notes et lance le résultat après réussite, avec la syntaxe de lancement du système. Attends Carte, Lampe puis Lignes lues=0002 et un code de sortie zéro. FUNCTION TRIM avec TRAILING retire les espaces de remplissage du tampon pour l’affichage. RETURN-CODE est le registre spécial du code de sortie ; une erreur lui donne ici 1. Le statut 10 termine la boucle sans afficher une ancienne ligne du tampon. CLOSE change à nouveau etat-fichier, d’où son contrôle séparé. Le guide externe cité annonce 3.1 RC-1 ; la version 3.2 locale et ses résultats doivent être relevés séparément.',
      task:
          'Compare le fichier de deux lignes, le fichier de zéro octet puis le même fichier renommé pour provoquer son absence. Attends respectivement le compte 0002, le seul compte 0000, puis Fichier absent sans compte de lecture et avec un code de sortie 1. Garde SELECT NOT OPTIONAL. Essaie ensuite une ligne vide au milieu de deux lignes : elle constitue une troisième ligne lue avec succès, pas une fin de fichier.',
      question: 'Que signifie le statut 10 après READ dans ce programme ?',
      answers: [
        'Une ouverture qui a créé dix lignes',
        'La fin normale du fichier, sans nouvelle ligne à afficher',
        'La quantité entière dix dans le tampon',
      ],
      correct: 1,
      feedback:
          'La fin est un état de lecture, distinct du fichier absent à l’ouverture. Seul le statut 00 autorise ici l’utilisation de la nouvelle ligne.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#SELECT',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#READ',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#OPEN',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#CLOSE',
      ],
    ),
    FoundationTopic(
      id: 'subprogram-reference-status-contract',
      title: 'Appeler un sous-programme avec paramètres et statut métier',
      language: 'COBOL',
      explanation:
          'Un paragraphe PERFORM partage les données du programme ; un sous-programme possède un contrat d’appel entre unités. CALL USING BY REFERENCE transmet ici les adresses de trois champs dans l’ordre : quantité, total et statut. La LINKAGE SECTION du sous-programme décrit les mêmes représentations PIC ; elle ne crée pas de nouvelles valeurs initiales. PROCEDURE DIVISION USING relie ces paramètres. Un champ modifié par le sous-programme est donc visible chez l’appelant. S dans PIC S9(3) permet de représenter une quantité signée, dont notre essai négatif. Notre contrat autorise les quantités de 0 à 99, laisse la quantité intacte et donne statut 0 avec un total valide, ou statut 1 sans nouveau total à utiliser. ON EXCEPTION de CALL traite l’impossibilité de trouver ou charger le sous-programme ; il ne remplace pas ce statut métier. GOBACK rend la main à l’appelant, tandis que STOP RUN termine toute l’exécution. Les deux programmes ci-dessous ciblent le même compilateur GnuCOBOL, sans prétendre décrire un appel C ou mainframe.',
      example: r'''*> Fichier appelant.cob
identification division.
program-id. appelant.
data division.
working-storage section.
01 quantite pic s9(3) value 0.
01 total pic 9(4) value 0.
01 statut pic 9 value 9.
procedure division.
    move 0 to return-code
    move 3 to quantite
    perform essayer
    move 0 to quantite
    perform essayer
    move -1 to quantite
    perform essayer
    stop run.

essayer.
    move 9 to statut
    call "calcul-prix" using by reference quantite total statut
        on exception
            display "Sous-programme indisponible"
            move 1 to return-code
        not on exception
            evaluate statut
                when 0 display "Total=" total
                when 1 display "Quantite refusee"
                when other
                    display "Statut inattendu"
                    move 1 to return-code
            end-evaluate
    end-call.

*> Fichier calcul-prix.cob : a enregistrer separement.
identification division.
program-id. calcul-prix.
data division.
linkage section.
01 quantite pic s9(3).
01 total pic 9(4).
01 statut pic 9.
procedure division using by reference quantite total statut.
    move 1 to statut
    if quantite < 0 or quantite > 99
        goback
    end-if
    compute total = quantite * 4
    move 0 to statut
    goback.''',
      walkthrough:
          'Sépare les deux fichiers et compile-les ensemble avec cobc -x -free appelant.cob calcul-prix.cob -o appelant. Lance le résultat uniquement si cette compilation réussit. Attends Total=0012, Total=0000 puis Quantite refusee. Le code final reste zéro : le refus métier attendu a été traité ; seuls les défauts d’appel ou de protocole donnent ici un code 1. Pour la quantité -1, le sous-programme quitte avant COMPUTE et l’appelant n’affiche pas l’ancien total comme un résultat neuf. Les PIC identiques et l’ordre des paramètres font partie du contrat, même si le compilateur ne vérifie pas tout cet accord entre unités séparées.',
      task:
          'Remplace les quantités successives par 99, 100 puis 0 : attends Total=0396, Quantite refusee puis Total=0000. Repars du modèle puis remplace seulement le nom littéral de CALL par "calcul-prix-absent", recompile et observe ON EXCEPTION dans le vrai runtime ; rétablis le nom. Explique pourquoi un STOP RUN dans calcul-prix empêcherait l’appelant de poursuivre ses trois essais.',
      question: 'Quel événement active ON EXCEPTION de CALL dans cet atelier ?',
      answers: [
        'Toute quantité négative automatiquement',
        'Le retour d’un total égal à zéro',
        'L’impossibilité de trouver ou charger le sous-programme appelé',
      ],
      correct: 2,
      feedback:
          'CALL peut réussir techniquement avec un refus métier signalé par statut. Le programme distingue ce refus de l’absence de code appelable.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#CALL',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#GOBACK',
      ],
    ),
  ],
};
