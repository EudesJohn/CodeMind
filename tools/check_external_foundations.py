"""Run complete foundation examples with real local language tools.

No dependency installation or PATH change is performed. Each run creates a new
evidence directory and retains exact inputs, subprocess output and diagnostics.
Exit 0 means the requested scope was verified; 1 means a failed check; 2 means
incomplete coverage (including absent tools). By default, Dart exports the current
catalogue directly, without Flutter or pub. --only-new excludes known pre-0.10 IDs;
an explicit --baseline also detects changed old examples. --variants exercises
independently specified learning cases.
"""
from __future__ import annotations

import argparse
from collections import Counter
from contextlib import contextmanager
from datetime import datetime, timezone
import hashlib
from html.parser import HTMLParser
import http.client
import json
import os
from pathlib import Path
import re
import shutil
import socket
import subprocess
import sys
import tempfile
import time
import zipfile
from urllib.parse import urlencode


ROOT = Path(__file__).resolve().parents[1]
EVIDENCE = ROOT / "evidence/parallel-0.10/external"
FINAL_EVIDENCE = ROOT / "evidence/parallel-0.10/external-final"
APP = ROOT / "app"
COURSES = ("java", "c", "cpp", "php", "ruby", "go", "rust", "kotlin", "swift")
LABELS = {"java": "Java", "c": "C", "cpp": "C++", "php": "PHP",
          "ruby": "Ruby", "go": "Go", "rust": "Rust", "kotlin": "Kotlin",
          "swift": "Swift"}
EXTENSIONS = {"java": ".java", "c": ".c", "cpp": ".cpp", "php": ".php",
              "ruby": ".rb", "go": ".go", "rust": ".rs", "kotlin": ".kt",
              "swift": ".swift"}
TEMP_ROOT = Path(os.environ.get("LOCALAPPDATA", tempfile.gettempdir()))
if os.name == "nt":
    TEMP_ROOT /= "Temp/opencode"
else:
    TEMP_ROOT = Path(tempfile.gettempdir()) / "opencode"

# Independent, manually reviewed stdout contracts. They are never inferred from
# the process output, from matching print literals, or from the solution field.
# Keys are lesson IDs after '<course>-zero-'. Only CRLF is normalized.
EXPECTED = {
    "java": {
        "introduction": "Bonjour Java\n", "values": "3\n3.5\nPoints : 7\ntrue\n",
        "variables": "Atlas : 5\ntrue\n",
        "numeric-conditions": "A commander\nControle termine\n",
        "conditions": "Rayon des voyages\n",
        "arrays-loops": "Atlas\nAtlas\nContes\nPoemes\n", "methods": "12\n",
    },
    "c": {
        "introduction": "Bonjour C\n", "values": "Entier : 3\nFraction : 3.5\nPret\n",
        "variables": "Avant : 7, apres : 5\n", "conditions": "Epuise\n",
        "arrays": "12\n", "functions": "Stock : 3, resultat : 4\n",
        "functions-pointers": "4\n",
    },
    "cpp": {
        "introduction": "Bonjour C++\n", "values": "carte\n3\n3.5\nTotal : 7\n",
        "variables": "3 5\n", "conditions": "Porte ouverte\n",
        "vectors": "3 8\n4\n8\n12\n", "functions": "3 4\n",
        "references-functions": "5\n", "resources": "42\nBloc termine\n",
    },
    "php": {
        "introduction": "Bienvenue au club !",
        "html": '<!doctype html>\n<html lang="fr">\n<head><meta charset="utf-8"><title>Le club</title></head>\n<body>\n  <h1>Le club des explorateurs</h1>\n  <p>La mission commence.</p>\n</body>\n</html>',
        "valeurs-variables": "<p>Les Lucioles : 5 places libres.</p>",
        "conditions": "<p>Tu peux rejoindre la mission.</p>",
        "fonctions": "<p>Places libres : 6</p>",
        "tableaux-associatifs": "<p>Explorer le jardin</p><p>Places : 3</p>",
        "cle-optionnelle": "<p>Bienvenue, Explorateur !</p>",
        "verifier-texte": "<p>Bienvenue, Explorateur !</p>",
        "echappement-html": "<h1>Bienvenue, Capitaine &lt;Mina&gt; !</h1>",
        "requete-get": "<h1>Bienvenue, Explorateur !</h1>",
        "texte-non-vide": "<p>Proposition : Explorer le jardin</p>",
        "post-validation": "<p>Écris une mission avant de l’envoyer.</p>",
    },
    "ruby": {
        "introduction": "Bonjour Ruby\n", "values": "7\n34\n3\n3.5\n",
        "variables": "Mina\n3\n5\n", "conditions": "Il faut cinq points\nTour termine\n",
        "loops": "0\n1\n2\nFin\n", "arrays": 'cle\n3\n["cle", "carte", "lampe"]\n',
        "arrays-blocks": "[1, 2, 3]\n[2, 4, 6]\n", "hashes": "Mina\n5\nnil\n",
        "methods": "12\n9\n",
    },
    "go": {
        "introduction": "Bonjour Go\n", "values": "3\n3.5\nObjet : carte\nActif : true\n",
        "variables": "5\n", "conditions": "Epuise\n", "slices": "3 12\n",
        "functions": "12\n", "errors": "13\n",
    },
    "rust": {
        "introduction": "Bonjour Rust\n", "values": "Entier : 3\nFraction : 3.5\nPret : true\n",
        "variables": "Avant : 3, apres : 5\n", "conditions": "Porte ouverte\n",
        "arrays": "Premiere : 2\nNombre : 3\n", "loops": "Total : 12\n",
        "functions": "12\n", "ownership": "carte\n",
        "borrowing": "Proprietaire : Mina, vue : Mina\n", "results": "Suivant : 13\n",
    },
    "kotlin": {
        "introduction": "Bonjour Kotlin\n", "values": "3\n3.5\nTotal : 7\ntrue\n",
        "variables": "Mina\n3\n5\n", "conditions": "Porte ouverte\n",
        "lists-loops": "pain\n3\npain\nlait\npommes\n", "functions": "12\n",
        "nullability": "0\n", "lambdas-filter": "[4, 7]\n[4, 7]\n",
    },
    "swift": {
        "introduction": "Bonjour Swift\n", "values": "3\n3.5\nBonjour\nPret : true\n",
        "variables": "Mina : 3 puis 5\n", "conditions": "Porte ouverte\nTour termine\n",
        "arrays": "cle\n3\ncle\ncarte\nlampe\n", "functions": "14\n",
        "functions-closures": "8\n[4, 6, 8]\n", "optionals": "Bonjour Mina\n",
    },
}

# Kept in source so --only-new works in a checkout without ignored evidence.
# An explicit --baseline uses both the old ID and bytes instead of this ID list.
PRE_010_IDS = {course: {f"{course}-zero-{key}" for key in contracts}
               for course, contracts in EXPECTED.items()}
for _course in COURSES:
    PRE_010_IDS[_course].add(f"{_course}-zero-environment")
PRE_010_IDS["php"].discard("php-zero-environment")
PRE_010_IDS["php"].update(f"php-zero-{key}" for key in (
    "terminal-fichiers", "environnement", "diagnostic", "formulaire-html", "formulaire-post"))

# Reviewed 0.10 additions. These are expected results, not execution claims.
EXPECTED["java"].update({"compiler-diagnostics": "5\n", "array-basics": "2\nAtlas\nPoemes\n",
                         "instances": "4\n3\n"})
EXPECTED["cpp"].update({"string-values": "carte\ncarte !\n", "vector-basics": "3\n5 12\n0\n",
                        "block-lifetime": "2\n3\n"})
EXPECTED["php"].update({
    "tableaux-boucles": "<h1>Les missions du club</h1><ul><li>Explorer le jardin</li><li>Observer &lt;les lucioles&gt;</li></ul><p>Fin des missions.</p>",
    "projet-local": '<!doctype html>\n<html lang="fr">\n<head><meta charset="utf-8"><title>Le club des lucioles</title></head>\n<body>\n  <h1>Le club des lucioles</h1>\n  <nav>\n    <a href="missions.php">Consulter les missions</a>\n    <a href="formulaire.html">Personnaliser mon accueil</a>\n    <a href="proposition.html">Proposer une mission</a>\n  </nav>\n  <main><p>Choisis ce que tu veux préparer pour samedi.</p></main>\n</body>\n</html>',
})
EXPECTED["ruby"].update({"string-interpolation": "Mina : 3 points\nMina : 5 points\n",
                         "each-block": "2\n4\n6\nTotal : 12\n[2, 4, 6]\n"})
EXPECTED["go"].update({"unused-diagnostics": "3\n", "slice-basics": "3\n3 6\n0\n",
                       "slice-sharing": "9 9 2\n2\n"})
EXPECTED["rust"].update({"mutable-borrow": "Mina !\n", "option-values": "Recue : 0\n",
                         "vectors": "Nombre : 3\nTrouve : 6\n"})
EXPECTED["kotlin"].update({"list-basics": "3\nriz\n[riz, lait, pommes]\n", "safe-number": "13\n"})
EXPECTED["swift"].update({"array-basics": "3\ncle boussole\n", "safe-number": "13\n",
                           "structures": "3\n5\n"})
EXPECTED["java"].update({"encapsulation": "true\nfalse\n0\n", "growable-lists": "2\nAtlas\nAtlas\nPoemes\n",
                         "handled-exceptions": "13\n1\nEntier attendu\nFin\n", "text-files": "Carte trouvee\n"})
EXPECTED["php"].update({"validation-reutilisable": "", "tests-validation": "6 cas réussis\n"})
EXPECTED["go"].update({"structures": "Mina 3\nMina 5\n", "maps": "0 true\n1\n", "text-files": "Carte trouvee\n"})
EXPECTED["ruby"].update({"instances": "4\n3\n", "handled-exceptions": "12\n0\nQuantite negative\nFin\n",
                         "text-files": "Carte trouvee\n"})
EXPECTED["kotlin"].update({"data-classes": "Profil(nom=Mina, points=3)\nProfil(nom=Mina, points=5)\ntrue\n",
                           "when-values": "En attente\nPret\nCode inconnu\n",
                           "handled-exceptions": "12\n0\nQuantite negative\nFin\n"})
EXPECTED["rust"].update({"structures": "Mina : 5\nMina : 5\n", "file-propagation": "Carte trouvee\n"})
EXPECTED["swift"].update({"enumerations": "Transport\n", "dictionaries": "Quantite : 0\n1\n",
                          "handled-errors": "12\n0\nQuantite negative\n"})
EXPECTED["cpp"].update({"structures": "Mina : 3\nLina : 5\n", "handled-exceptions": "Position absente\nFin\n"})

# Exact UTF-8 examples covered by the independent review. Output contracts above
# remain literal expectations; hashes only bind that review to its source text.
# Historical examples match the earlier frozen campaign. The 21 additions were
# read with their walkthroughs before execution. A changed example needs review.
REVIEWED_EXAMPLE_SHA256 = {
    'cpp-zero-structures': 'facd1e4fca51d9e465736b27f6d06ae8e5a037ade736012ffa8a085e7e635724',
    'cpp-zero-handled-exceptions': '73813770ec810fb2ef022ec82544eabe6d3472b5395f4b238673d5cc7724b964',
    'ruby-zero-instances': 'ebbf5f38e8b49b53587e2dfd9ed08af810e5fa790b7b65d34105b02eaf08c179',
    'ruby-zero-handled-exceptions': '1cf6f0d7e44dfd21087fe1e69436f893a934a6d8b379c1a5dae879c6849469c7',
    'ruby-zero-text-files': 'd0f6ba51d0839253a4b739b8c716b30db28e4c121f892df97ea7a783caa4a4d6',
    'kotlin-zero-data-classes': '372512c4549de7367a19c5556aeecbb587d4e5d82d23b9a61550d806ef5ae722',
    'kotlin-zero-when-values': '0dade7ff361d30dbd38de75c20b4ffb6e98489ec9cb58fdd8400d41d34da249a',
    'kotlin-zero-handled-exceptions': 'e6967decd9ba6528c2939e9917cc20c6b130ce71e960e80cc93bc539c1734f73',
    'rust-zero-structures': 'dae8be48e20a308b6cea11e5553484307e3a29a10ca202c36f30397bab6b7351',
    'rust-zero-file-propagation': '346591c5a939f091fd1ce2567fe9aa61b9717906b00b2d0318c52f24b7df6357',
    'swift-zero-enumerations': '94051f45b7145c1ea56dc3c581128b97063c938b12ceeac39c0c74dd87e31109',
    'swift-zero-dictionaries': 'b3ad9fe31be8131d3ecdf81963fe64c78621c0f8bc20fb9bfeb8d9e3a7288ea0',
    'swift-zero-handled-errors': '68150efddb5a0b3027d0884ec000035bd9e8675a8bda9ab7add8ef07658e19ff',
    'java-zero-encapsulation': '5837f62b055daf28143a8acf1d72cbc7a5f4ea8149ddd20c4514ab8e9d07919c',
    'java-zero-growable-lists': '434efff30aaab9ae87ca66946a6d03e6fefc0ca04dbf853ecafe819e458e5496',
    'java-zero-handled-exceptions': '7be13aad9166e207d50fde7118b2d332767c1e817846dc56f04764ba60ad88b2',
    'java-zero-text-files': 'da699c36a5e2d7e450dc3ac348ae43dd04df975e5ce8bbe24bfbed1ef782af3a',
    'php-zero-validation-reutilisable': 'a7726ea079f6ff9481d41d1bfce1a88e20d93fa8d3700e7462ba8c17ca432b62',
    'php-zero-tests-validation': 'bf557ebf2593e4a03971947f489088b5c50ba100b1e74a3155533ff0473ec49b',
    'go-zero-structures': 'db0c6616a53a1f08d0c1ddaf389e0482cedc9311ffdfa393060c210baa9d94f5',
    'go-zero-maps': 'bbe154c7f8b761627d40ba758071516ba643ab045941d05952033808e7ed6e79',
    'go-zero-text-files': 'f5988b4ed751af43f74e20999132a0519de36203d6e257d44c0a7e07032029a5',
    'java-zero-introduction': '2bf09dba8ea351eb4b9415eea4f4210c232eb3f678da765b95b0cceffcf9f301',
    'java-zero-environment': '352864f788f0843aa0a4ec8bc1369156d96407c2b9a3927215b57d5a9e93ea44',
    'java-zero-values': 'c86b76f323fb6e05ffef61c5cb0c49ae56067476b52748b068b5192a1a454ed8',
    'java-zero-variables': '4dc64214b40d499889e449c5880a0f6ecfc259d83d73d96db72e7d8fccb33c7f',
    'java-zero-compiler-diagnostics': '0ada886a478438b4b090872b6295cf5b28f2f12d38f12368aa5d0ed0270fae83',
    'java-zero-numeric-conditions': '0e01615b8de34ce0328022411d73c1f438e3ff68a23d3d4be32bb47eca5c3ccf',
    'java-zero-conditions': '2866b9c384763d6b21b943fb391281f78de9ee9649a213d57cc15e15b846031c',
    'java-zero-array-basics': '5b578f4d633de5a19c75ef174064dd8e5c455cb54fcbaa58d3abe355f4701131',
    'java-zero-arrays-loops': 'f88e2898a6e5435f3b98ebafb4ee21a3efdf7a08b8607f46bd41d49db587de6f',
    'java-zero-methods': '990745a9c758bc281230045387de6190fe76221150bd2954b7f432ecf145f743',
    'java-zero-instances': '6c3bc401ec0ab5eae70b235c28b4d22440e4e40c5b87860577a9d47c6c226b19',
    'c-zero-introduction': '18f28c9f3674b3a55191bbf25be57fb910b4a46cd07be08e5d23625f6ae20a1e',
    'c-zero-environment': '8ebb7f16eb9b56d4d37b030c71be2d5795401f69912cba30b870285c10a3bef3',
    'c-zero-values': '75be9729048994d3419602f53f9744b213752cb8f025f8077c7ef62a5f2f78ac',
    'c-zero-variables': '97a193c0317eb0f96f03f3ffc0cfa219f2ea73d620cae2ab0ffce38522fd0c22',
    'c-zero-conditions': '14503b3cba69e3fcfa41c6388c8a80faf5af898d17ff06b895d7c7b64c84f4bf',
    'c-zero-arrays': '12da069bc5bf32fb329218768178a148597f9782ede419e1822b3141f06673ba',
    'c-zero-functions': '7f3371fee2183cc278071e8c0d262c33dd9df84cfe0760f0e37b5bb4043f43ae',
    'c-zero-functions-pointers': 'ae6756410cc21394fd3083fefebbb70b6f0a7b447ae6b5e0f7a584dbabd0afd4',
    'cpp-zero-introduction': '5a34846777ce249f8e647617c1931071e0f5d38f8e621403a946cfd5d94b6be2',
    'cpp-zero-environment': 'f13190e4a674fb09b7e9b8015562b9efe673b33831bff9f0cd4ed0aa74e9a844',
    'cpp-zero-values': '6e59a32bec185b2e2986fc304f285f33adaacc9bfd4a8499b8f95b1aeda9b838',
    'cpp-zero-variables': 'd21b8a04dec4d6d3ad1d23b42c38596135ca2d2d06666ee515503cfd28dc29cc',
    'cpp-zero-string-values': '130f3484bfaca643c7497c83bd5ba3e452c3137a3c774f41771b716defe96ef4',
    'cpp-zero-conditions': 'b9d660b18636184b5f7a59334798ea5f82857fe676aba5f95b5579bf66886bf2',
    'cpp-zero-vector-basics': '1e61cac74da5507f836aa1946e8bf09f930fb7e296ce51f1e8124432b54c51fb',
    'cpp-zero-vectors': 'dd356a8fc9857d85b872f977a9438515282e52f3a82cca5e07cf13fc9ccb903e',
    'cpp-zero-functions': '4e9e74b89e9ac6538ecf3c882ef6607af875276d1e133600c008c7a7bb5df567',
    'cpp-zero-references-functions': 'a97eabbb90f28bd7ccf5340899ffbfd48710314d139adc629bc5e537d2334a3b',
    'cpp-zero-block-lifetime': '8ca79f1074a0e73df784e3386ead25ede8478dd686fd2c24e0cd4500c6b9ebeb',
    'cpp-zero-resources': '31664636f4d9df8ca3fe2ab4544214e1869c50ca13ac3769f1c67d3757fc9fef',
    'php-zero-introduction': '1dc2e8532f2c00e6eb69a7513d3462283255cd0d3d5a897d17bfb8bd36f80c85',
    'php-zero-terminal-fichiers': 'd3363a7fb3a78179abba550449b129a577bf9ed10e405615cb5d90941d1aa35e',
    'php-zero-environnement': '6626dbdf6684a73d8efc78f6a5d1216a70a742076ec759575209b95f9ab71288',
    'php-zero-html': 'b11e1cd1a0d94ec7b5c65eab8e8b80c46b99f92ffff5aeaf2a6db1e8142e78a1',
    'php-zero-diagnostic': 'f63bcbdf1715e20c145187b83b4cf0686809e09f8e9ef778d0fe76e42441df4b',
    'php-zero-valeurs-variables': 'dd52cd17175512eccd0ce9dbb8af5befccead91e7aafa9c164a4666c82205d06',
    'php-zero-conditions': 'c4340af3f50a33278588c606b72d92ba75f172e0a5396f779366a796a1fd07bf',
    'php-zero-fonctions': '66f412672dc75994d2212d87ca8e00b5d73c50e86aeb9a7d35756d9c211af100',
    'php-zero-tableaux-associatifs': 'ef3b7a76521f34cdf1eca3805fa340de222cdde8cafc2c87342a27854b225c8a',
    'php-zero-cle-optionnelle': '9850941b40173613ecd457dd8cbd0bb67f488bcb48c85512a02d9fedd180e956',
    'php-zero-verifier-texte': 'f3c436dd3633b92b43c982041dc1bf02830d367509effe2fcc6f2d5fc0602731',
    'php-zero-echappement-html': '27e3f09b8dc4321cd357f06a7ae82170ff444e81c32782a81c1e3524792c425f',
    'php-zero-tableaux-boucles': '91d36f63139ff52f7d2b5774dc0e2a5ee0af82d2b962d783d3d79eee864ec5bf',
    'php-zero-formulaire-html': '2bb870b93ed03d198a8fcad17639e29bf1fa129b80fab53dd90497137be8edc7',
    'php-zero-requete-get': '19ab3885f3b2d8879b1e40c529b953793b18252735a5af1b41ebd21e0a640ac2',
    'php-zero-texte-non-vide': 'eb0d6d3f824151e0ac1b8381d5e3b4fc1a2cfc955a1f9398ade44fe6ca6da149',
    'php-zero-formulaire-post': 'e65e516ad03f39eb55ed7168ada82bee8c61784786369abbc0b124a2d1b763df',
    'php-zero-post-validation': '4e7f2752f454ec018c0fd323d58e00287bc6c68e7be9de33d47eccdb6b2366bb',
    'php-zero-projet-local': '0bb268728d9a46635455f92015fa616f5e4263ff507e6fae6357484f2afebbdb',
    'ruby-zero-introduction': '971543ed88c2aba081f44717ee05b25686257dbda393a82c54f57543a73eee90',
    'ruby-zero-environment': '002a8bdbda6a3f54b075da1c6400a0232bd85f7cc56c45c15934cf969dafb9aa',
    'ruby-zero-values': 'c1c29077938c4b3e799431662249ed2c1d2ed03b1e63f27c1674a0409e82d933',
    'ruby-zero-variables': 'b2a7abbc0dc3da3ee015c4c810c3e29adc26f5c1545c2f45275a2abcf1b054aa',
    'ruby-zero-string-interpolation': 'b87b8161b0f5b6db5df677388b023941fdb34ae1e9c2736dfdd8b0d9967d4d3d',
    'ruby-zero-conditions': 'a647754bb4ae0b51cb32caf1017e223fc5cd03f34106b653d9acd1c35fa9af90',
    'ruby-zero-loops': 'f039b4019a46bd54d188318de3e9dfa32fee52b834da365e37aadaa1dedb55e1',
    'ruby-zero-arrays': 'fb7cfe1d5c0b5c30927ddebb782906876b7835493befa3003860cbb94e748cb7',
    'ruby-zero-each-block': '0db1cc5ce758fa1eff2891c1889735f146e3e701bd48778a6aa7b02e8d37eaec',
    'ruby-zero-arrays-blocks': 'b8bdcfeaf5893ae5c46c6c5ddbb67ac4307d1015afa73ed477045496001a06d1',
    'ruby-zero-hashes': 'c921fbd4f869c9e4c4fb4a835efcf8af2abc4f4b1ae9f6bc1f4d31ada1d26e68',
    'ruby-zero-methods': '9a7d68e2145f1150b37f699b7636aa9a8cf29492b6d2dd4a655bc5e1bab4fa65',
    'go-zero-introduction': '30b4d51c01225874f017af618a682d39724745c9a9a052c6dcf94705896294fe',
    'go-zero-environment': 'f7ee1da20efa1e5abbf2dd0381935e597ef54a136184e4caa8ac12d6724a5e52',
    'go-zero-values': 'f4b04affe9c2f8b34be421a732a80c1cadf529d320c36d260e17b31d2d0c041c',
    'go-zero-variables': '7cfad9dfd2a6c4eccd19e0cfb362033dffd90e1f0906dfd7385a5d1d1d766e84',
    'go-zero-unused-diagnostics': 'dfee95f8a02f8f2c95778165a8ba9284d329449e48fb9f051319f86bd2c1c156',
    'go-zero-conditions': 'dd7f7abfba71bfe84099187a95a6745619d0a360f47c09c5557f28e74e145703',
    'go-zero-slice-basics': '7be5d31f7dddf85011ee3d2714a34f2051ea9888642c9fc2d3e159e863cfb12b',
    'go-zero-slices': '25238f8c9507ee301c5bf2c6d0afddcfecabf3335d55ee2eb13d60f4306d59dc',
    'go-zero-slice-sharing': '33a5750114cf1e51b5d9ef5d47543552056164641bb56e053d60577ae9ff0a4f',
    'go-zero-functions': 'e0eacbc7488aad8bdb95963587f24bbbc8b4dbed170afa0cd4fdd13aa5738132',
    'go-zero-errors': 'dbc07f64c73966b46fcf2a6ac3ddd6dd509e166727638ba1640493f1dce1ded5',
    'rust-zero-introduction': '75090f636b82e202400c40c10da179d9e6c8ce109c490510ad31ec80c5fe7585',
    'rust-zero-environment': 'acc5bb7281d56fb36ec4a1f891bd7ebbd908213c8e6c7ebbe06ea064c22322c6',
    'rust-zero-values': '35faec9f284fde07ce730c914fd71e2dc942ac88f18e967f7530b04e9bdbf5c5',
    'rust-zero-variables': '0b8c0110526fdddbcdb9d3e1cf8194a1291c3b0f7711fd8e60c17ee9b2882864',
    'rust-zero-conditions': '28fae93ca69ce2c86f73c8b762900120588c14e7b3daa5f32b40fced74ee8df1',
    'rust-zero-arrays': '0bcfd827941ebadb4c06a738cbc80d46b6336121199a20b4bfd134cccff61f4f',
    'rust-zero-loops': 'dae253ad0ed7b1dc311f5befaa3eaa7cbae1e2ed4accb124b61d0cd9d41a3e1d',
    'rust-zero-functions': 'bb89c6c9f4ed01d33b14fad8e77d68baa9895e1b1311e06395d6ee4e6e9febb2',
    'rust-zero-ownership': '4d285df330b2778cbdd1b077ef851c2d4c438e075db9fe8e017eb7d0f9c0c058',
    'rust-zero-borrowing': '3579ad08f2605578065f6494ca2f2d6f6e1be41128ed6eb2de93db90e421234e',
    'rust-zero-mutable-borrow': '1df275d7935e5856a02b742bae60d1344e2582d0b0a5ec59bb744d0638eef02d',
    'rust-zero-option-values': 'd23b231a68dfd1a3f681038b6e8db88861f58891df312bd50004b9cd901510ea',
    'rust-zero-vectors': '18aa459fdb16fb7e5c190f925f851e713ea78ea498d030925fe53908b1bb1699',
    'rust-zero-results': 'ba0f9c1fa18b309680493b78f60bba157088d4aebbe63b5868e9dd419b841973',
    'kotlin-zero-introduction': '51e53b3b291267f11b1296f88034b7619a2a74194b4cfc716cbf69531d5d94a4',
    'kotlin-zero-environment': '56f2ced66988caf2b5cae725420b990046f8397badb0899a3129c97bb06a3a93',
    'kotlin-zero-values': '59b19124d204fd47df34bc280c940b08f234590935b0d7ad195b6749fc5b60cc',
    'kotlin-zero-variables': 'c6663180d234a337f1c314baeb45ede88442722fa918219c589578cf8ed806a1',
    'kotlin-zero-conditions': '296dd42c0bf41315174b541b56c06cd49ae52b5680d0616a362f621df6979438',
    'kotlin-zero-list-basics': '222490c0cfefc9ed4535e5529488e87b7527eb15ca5ee8c5e034c5fe0ebf871d',
    'kotlin-zero-lists-loops': '70a957e48fdbd7b6042b4407168d0585805084b5ded4faf6b023a6d44781b080',
    'kotlin-zero-functions': 'a477bb2c7f97d9bdcbac52c1ca2bd949055cda64490821ec6c7e4f858d7fb810',
    'kotlin-zero-nullability': '98768ff58388638a52bd937e84bbbdc9c4d4b976088bb9a4430093bf6601396f',
    'kotlin-zero-safe-number': 'a02a540e3ff09f82f105d5d00a26b246bf0b3dbf99abb56979ac3d0396534438',
    'kotlin-zero-lambdas-filter': '8531b112891f87e8cd64d9ea1ab8b7ccbae51082d09184ddc63b8cf8269c8a2c',
    'swift-zero-introduction': 'a08e731aa4d52dfdd6e7f297d4f90add0a31fe04d60679c7b893637929dff69e',
    'swift-zero-environment': 'd6d418cf6b9bddda40389386004e8d5fad69f960776cf7ddd9db614cb519b678',
    'swift-zero-values': '8e49a91ffb629793d3f28459029055c5d4ab08ad8542140787bc68e4e433ec0d',
    'swift-zero-variables': '51834cf30f1ea01cba0ed8beb59b9f071ef91293c331ddcb858826197ca6489e',
    'swift-zero-conditions': '661a279bb588262dc3a2ddea4cf8d39a198d78e39cfe5a5d935d693d1129a7c5',
    'swift-zero-array-basics': '0171741367905bf1e0ce040950f682ad03bacd1b9bb600c4b66510d7d31c1357',
    'swift-zero-arrays': '809c0710a8691856575bb5eae006ee0efc903f5be194e5045063b1057cfe8e2d',
    'swift-zero-functions': '0ce1bbf64356d4a6b6f5fdbc58f09a2805f5730b4a321096a88ed28ed2fb103a',
    'swift-zero-functions-closures': 'afb058dac10dff59a7ac87aca1a9b6450a03e06dabb83f4d49b30e8fd6c049eb',
    'swift-zero-optionals': 'd64d57708898f2f848d0455098c14b0b403fc6218667c589faea673de3430059',
    'swift-zero-safe-number': 'df4eeb075fb4bb21eca2503f78889fbb55692a9daf63a18fe5be24018c063774',
    'swift-zero-structures': 'c6bb1c461a252052f16c6ec2fb8e100f4ba66a4d8fe95cd1db1ea9484d87f36e',
}


def reviewed_example(topic: dict) -> bool:
    expected_hash = REVIEWED_EXAMPLE_SHA256.get(topic["id"])
    return expected_hash is not None and digest(topic["example"].encode("utf-8")) == expected_hash


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def write_json(path: Path, value) -> None:
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def normalize_output(text: str) -> str:
    return text.replace("\r\n", "\n")


def output_verdict(command: dict, expected: str) -> tuple[bool, str]:
    if command.get("timedOut"):
        return False, "timeout"
    if command.get("exitCode") != 0:
        return False, "nonzero_exit"
    if command.get("stderr"):
        return False, "unexpected_stderr"
    if normalize_output(command["stdout"]) != normalize_output(expected):
        return False, "stdout_mismatch"
    return True, "exact_stdout_match"


def rejection_verdict(command: dict, diagnostic: str) -> tuple[bool, str]:
    """A launch failure or timeout is never an intentional language rejection."""
    if command.get("timedOut") or command.get("launchError") or command.get("exitCode") is None:
        return False, "rejection_not_observed"
    if command["exitCode"] == 0:
        return False, "expected_rejection_but_succeeded"
    if not re.search(diagnostic, command["stderr"] + command["stdout"], re.I):
        return False, "expected_diagnostic_missing"
    return True, "expected_rejection_observed"


def find_dart(override: str | None = None) -> str | None:
    candidates = [override] if override else [shutil.which("dart")]
    if not override and os.name == "nt":
        candidates.extend([r"D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe",
                           str(Path.home() / "flutter/bin/cache/dart-sdk/bin/dart.exe")])
    return next((str(Path(p).resolve()) for p in candidates if p and Path(p).is_file()), None)


def export_current(output: Path, dart: str | None) -> tuple[Path, Path, dict]:
    """Freeze inputs and export with the real Dart VM; fail if sources race."""
    output = output.resolve()
    inputs = output / "inputs"
    inputs.mkdir()
    catalogue = APP / "lib/data/catalog.dart"
    parts = re.findall(r"(?m)^part '([^']+)';", catalogue.read_text(encoding="utf-8"))
    sources = [catalogue, *(catalogue.parent / name for name in parts)]
    sources.append(APP / "tool/export_foundations.dart")
    frozen = {str(p.relative_to(APP)): p.read_bytes() for p in sources}
    for relative, data in frozen.items():
        (inputs / Path(relative).name).write_bytes(data)
    info = {"status": "partial", "mode": "direct_dart_vm", "commands": [],
            "sources": {name: digest(data) for name, data in frozen.items()}}
    snapshot = inputs / "foundations.json"
    if dart is None:
        info["reason"] = "dart_tool_missing"
        write_json(inputs / "export-report.json", info)
        return snapshot, inputs, info
    info["dartExecutableSha256"] = digest(Path(dart).read_bytes())
    packages = APP / ".dart_tool/package_config.json"
    if packages.is_file():
        info["packageConfigSha256"] = digest(packages.read_bytes())
    info["commands"].append(run_command([dart, "--version"], APP, 30))
    info["commands"].append(run_command([
        dart, "--packages=.dart_tool/package_config.json", "tool/export_foundations.dart", str(snapshot)
    ], APP, 90))
    info["changedDuringExport"] = [name for name, data in frozen.items() if (APP / name).read_bytes() != data]
    if any(c["exitCode"] != 0 or c["timedOut"] for c in info["commands"]) or not snapshot.is_file():
        info["reason"] = "dart_export_failed"
    elif info["changedDuringExport"]:
        info["reason"] = "sources_changed_during_export"
    else:
        info["status"] = "verified"
    write_json(inputs / "export-report.json", info)
    return snapshot, inputs, info


def freeze_literal_inputs(output: Path, courses: list[str]) -> tuple[Path, Path, dict]:
    """Explicit diagnostic mode; never claim this is a Dart exporter run."""
    inputs = output / "inputs"
    inputs.mkdir()
    names = {"foundations_frameworks.dart" if c == "php" else "foundations_languages.dart" for c in courses}
    hashes = {}
    for name in sorted(names):
        data = (APP / "lib/data" / name).read_bytes()
        (inputs / name).write_bytes(data)
        hashes[name] = digest(data)
    exported = []
    for course in courses:
        source = inputs / ("foundations_frameworks.dart" if course == "php" else "foundations_languages.dart")
        topics = [{"id": key, "title": topic["title"], "language": topic["language"], "example": topic["example"]}
                  for key, topic in dart_examples(source, course).items()]
        exported.append({"id": course, "topics": topics})
    snapshot = inputs / "foundations.json"
    write_json(snapshot, exported)
    info = {"mode": "literal_source_extraction", "status": "verified", "sourceSha256": hashes,
            "commands": [], "runtimeClaim": "No Dart execution. Limited raw literal reader; current catalogue compilation remains a separate check."}
    write_json(inputs / "extraction-report.json", info)
    return snapshot, inputs, info


def index_snapshot(courses: list) -> dict:
    result, ids = {}, set()
    for course in courses:
        key = course["id"]
        if key in result:
            raise ValueError(f"Duplicate course ID: {key}")
        result[key] = course
        for topic in course["topics"]:
            topic_id = topic["id"]
            if not re.fullmatch(re.escape(key) + r"-zero-[a-z0-9-]+", topic_id):
                raise ValueError(f"Invalid topic ID: {topic_id}")
            if topic_id in ids:
                raise ValueError(f"Duplicate topic ID: {topic_id}")
            ids.add(topic_id)
            if not isinstance(topic["example"], str):
                raise ValueError(f"Non-text example: {topic_id}")
    return result


def select_topics(topics: list, baseline_topics: list | None) -> tuple[list, list]:
    if baseline_topics is None:
        return topics, []
    previous = {topic["id"]: topic for topic in baseline_topics}
    selected, excluded = [], []
    for topic in topics:
        before = previous.get(topic["id"])
        # A changed old example needs verification; only identical inputs skip.
        if before and all(before.get(k) == topic.get(k) for k in ("example", "language")):
            excluded.append({"id": topic["id"], "exampleSha256": digest(topic["example"].encode("utf-8")),
                             "reason": "unchanged_baseline_example_not_executed"})
        else:
            selected.append(topic)
    return selected, excluded


def select_added_topics(course: str, topics: list) -> tuple[list, list]:
    selected, excluded = [], []
    for topic in topics:
        if topic["id"] in PRE_010_IDS[course]:
            excluded.append({"id": topic["id"], "exampleSha256": digest(topic["example"].encode("utf-8")),
                             "reason": "known_pre_0_10_id_not_executed_no_baseline_byte_comparison"})
        else:
            selected.append(topic)
    return selected, excluded


def run_command(argv: list[str], cwd: Path, timeout: float = 45, env_extra: dict | None = None) -> dict:
    started = time.monotonic()
    env = os.environ.copy()
    env.update({"PYTHONDONTWRITEBYTECODE": "1", "PYTHONUTF8": "1",
                "GOTOOLCHAIN": "local", "GOPROXY": "off", "GOSUMDB": "off"})
    env.update(env_extra or {})
    record = {"argv": [str(arg) for arg in argv], "cwd": str(cwd), "timeoutSeconds": timeout}
    if env_extra:
        record["environmentOverrides"] = dict(env_extra)
    try:
        process = subprocess.run(argv, cwd=cwd, env=env, stdin=subprocess.DEVNULL,
                                 capture_output=True, timeout=timeout)
        out, err = process.stdout, process.stderr
        record.update(exitCode=process.returncode, timedOut=False)
    except subprocess.TimeoutExpired as error:
        out, err = error.stdout or b"", error.stderr or b""
        record.update(exitCode=None, timedOut=True)
    except OSError as error:
        out, err = b"", str(error).encode("utf-8")
        record.update(exitCode=None, timedOut=False, launchError=type(error).__name__,
                      winError=getattr(error, "winerror", None), errno=error.errno)
    record.update(stdout=out.decode("utf-8", errors="replace"),
                  stderr=err.decode("utf-8", errors="replace"),
                  stdoutSha256=digest(out), stderrSha256=digest(err),
                  durationSeconds=round(time.monotonic() - started, 3))
    return record


def dart_examples(source: Path, course: str) -> dict:
    """Read only the raw triple-quoted examples in this known Dart data format.

    This is deliberately not a general Dart parser or an exporter. An unsupported
    representation fails closed instead of inventing a source match.
    """
    text = source.read_text(encoding="utf-8")
    start = re.search(r"(?m)^  '" + re.escape(course) + r"': \[", text)
    if start is None:
        raise ValueError(f"Course {course} absent from {source.name}")
    following = text[start.end():]
    end = re.search(r"(?m)^  (?:'[^']+': \[|\],)", following)
    section = following[:end.start()] if end else following
    result = {}
    for match in re.finditer(r"(?ms)^    FoundationTopic\((.*?)(?=^    FoundationTopic\(|\Z)", section):
        block = match.group(1)
        topic = re.search(r"\bid:\s*'([^']+)'", block)
        example = re.search(r"\bexample:\s*r'''(.*?)'''", block, re.S)
        if topic is None or example is None:
            raise ValueError(f"Unsupported Dart example in {course}")
        key = f"{course}-zero-{topic.group(1)}"
        if key in result:
            raise ValueError(f"Duplicate Dart example {key}")
        line = text[:start.end() + match.start()].count("\n") + 1
        before_example = block[:example.start()]
        language = re.search(r"\blanguage:\s*'([^']*)'", before_example)
        title = re.search(r"\btitle:\s*'([^']*)'", before_example)
        result[key] = {"example": example.group(1), "sourceLine": line,
                       "language": language.group(1) if language else "", "title": title.group(1) if title else key,
                       "topicBlockSha256": digest(block.encode("utf-8"))}
    if not result:
        raise ValueError(f"No Dart examples found for {course}")
    return result


def classify(course: str, topic: dict) -> str:
    key = topic["id"].split("-zero-", 1)[1]
    if course == "php" and key == "projet-local" and topic.get("language") == "HTML":
        return "http_page"
    if course == "php" and key == "validation-reutilisable" and topic.get("language") == "PHP":
        return "php_library"
    if topic.get("language", "").casefold() == LABELS[course].casefold():
        return "complete_program" if key in EXPECTED[course] else "unreviewed_program"
    if key in EXPECTED[course]:
        return "unreviewed_program"
    if course == "php" and topic["id"] in ("php-zero-formulaire-html", "php-zero-formulaire-post"):
        return "http_form"
    instructions = {"environment"} if course != "php" else {"terminal-fichiers", "environnement", "diagnostic"}
    if key in instructions and topic.get("language", "") in ("", "PowerShell"):
        return "instructions_not_program"
    return "unreviewed_program"


def find_tools(overrides: dict[str, str]) -> tuple[dict, dict]:
    names = {"java": ["java"], "javac": ["javac"], "c": ["gcc", "clang", "cl", "tcc"],
             "cpp": ["g++", "clang++", "cl"], "php": ["php"], "ruby": ["ruby"],
             "go": ["go"], "rust": ["rustc"], "kotlin": ["kotlinc"], "swift": ["swift", "swiftc"]}
    candidates = {key: [Path(value)] for key, value in overrides.items()}
    for key, commands in names.items():
        if key in overrides:
            continue
        candidates[key] = [Path(found) for name in commands if (found := shutil.which(name))]
    if os.name == "nt":
        java_bin = Path(r"C:\Program Files\Android\Android Studio\jbr\bin")
        known = {"java": [java_bin / "java.exe"], "javac": [java_bin / "javac.exe"],
                 "c": list((TEMP_ROOT / "external-foundations-toolchains").glob("tinycc*/tcc/tcc.exe")),
                 "cpp": [*list((TEMP_ROOT / "progression-foundations-toolchains/cpp").glob("*/bin/clang++.exe")),
                         *list(Path(r"D:\android\sdk\ndk").glob("*/toolchains/llvm/prebuilt/windows-x86_64/bin/clang++.exe"))],
                 "php": list(TEMP_ROOT.glob("php-runtime-*/runtime/php.exe")),
                 "ruby": list((TEMP_ROOT / "external-foundations-toolchains").glob("ruby*/**/bin/ruby.exe")),
                 "go": [TEMP_ROOT / "progression-foundations-toolchains/go/go/bin/go.exe", Path(r"C:\Program Files\Go\bin\go.exe")],
                 "rust": [TEMP_ROOT / "progression-foundations-toolchains/rust/runtime/bin/rustc.exe", Path.home() / ".cargo/bin/rustc.exe"],
                 "kotlin": [Path(r"C:\kotlinc\bin\kotlinc.bat"),
                            Path(r"C:\Program Files\Android\Android Studio\plugins\Kotlin\kotlinc\bin\kotlinc.bat")],
                 "swift": list(Path(r"C:\Program Files\Swift").glob("**/bin/swift.exe"))}
        for key, paths in known.items():
            if key not in overrides:
                candidates[key].extend(paths)
    tools, inventory = {}, {}
    for key in names:
        paths = list(dict.fromkeys(str(p.resolve()) for p in candidates.get(key, [])))
        existing = [path for path in paths if Path(path).is_file()]
        tools[key] = existing[0] if existing else None
        inventory[key] = {"candidatePaths": paths, "selectedPath": tools[key],
                          "status": "not_found", "explicitOverride": key in overrides}
        if tools[key]:
            version_arg = "-version" if key in ("java", "javac", "kotlin") else "--version"
            if key == "php":
                args = [tools[key], "-n", "-v"]
            elif key == "go":
                args = [tools[key], "version"]
            elif Path(tools[key]).name.casefold() in ("tcc", "tcc.exe"):
                args = [tools[key], "-v"]
            elif Path(tools[key]).name.casefold() == "cl.exe":
                args = [tools[key]]
            else:
                args = [tools[key], version_arg]
            java_env = {"JAVA_HOME": str(Path(tools["java"]).parent.parent)} if tools.get("java") else {}
            version = run_command(args, ROOT, 30, java_env if key == "kotlin" else None)
            inventory[key].update(versionCommand=version,
                                  executableSha256=digest(Path(tools[key]).read_bytes()),
                                  status="found" if version["exitCode"] == 0 else "version_probe_failed")
    return tools, inventory


def compiler_command(course: str, compiler: str, source: Path, artifact: Path) -> list[str]:
    name = Path(compiler).name.casefold()
    if name in ("cl", "cl.exe"):
        return [compiler, "/nologo", "/W4", "/TC" if course == "c" else "/TP",
                "/std:c17" if course == "c" else "/std:c++20", str(source), f"/Fe:{artifact}"]
    flags = ["-std=c17" if course == "c" else "-std=c++20", "-Wall", "-Wextra"]
    if "llvm-mingw" in str(Path(compiler).parent).casefold():
        # The isolated output directory does not contain the portable compiler's
        # runtime DLLs. Its supplied static libraries produce a standalone probe.
        flags.append("-static")
    return [compiler, *flags, str(source), "-o", str(artifact)]


def native_preflight(course: str, compiler: str, directory: Path) -> dict:
    directory.mkdir()
    source = directory / ("probe" + EXTENSIONS[course])
    if course == "c":
        code = '#include <stdio.h>\nint main(void) { puts("CODDY_COMPILER_READY"); return 0; }\n'
    elif course == "cpp":
        code = '#include <iostream>\n#include <vector>\n#include <memory>\nint main() { auto n = std::make_unique<int>(1); std::vector<int> v{*n}; if(v.at(0)==1) std::cout << "CODDY_COMPILER_READY\\n"; }\n'
    elif course == "go":
        code = 'package main\nimport "fmt"\nfunc main() { fmt.Println("CODDY_COMPILER_READY") }\n'
    else:
        code = 'fn main() { println!("CODDY_COMPILER_READY"); }\n'
    source.write_text(code, encoding="utf-8")
    artifact = directory / ("probe.exe" if os.name == "nt" else "probe")
    argv = ([compiler, "build", "-o", str(artifact), str(source)] if course == "go" else
            [compiler, "--edition=2021", str(source), "-o", str(artifact)] if course == "rust" else
            compiler_command(course, compiler, source, artifact))
    compile_result = run_command(argv, directory, 90)
    result = {"sourceSha256": digest(source.read_bytes()), "compile": compile_result, "ready": False}
    if compile_result["exitCode"] == 0 and artifact.exists():
        result["run"] = run_command([str(artifact)], directory, 10)
        result["ready"], result["reason"] = output_verdict(result["run"], "CODDY_COMPILER_READY\n")
        if result["run"].get("winError") == 4551:
            result["reason"] = "windows_application_control"
    else:
        result["reason"] = "host_compilation_failed"
    return result


def execute_program(course: str, topic: dict, expected: str, directory: Path, tools: dict,
                    *, rejection: dict | None = None, support_files: dict | None = None) -> dict:
    directory.mkdir()
    source = directory / ("Bonjour.java" if course == "java" else "Bonjour.kt" if course == "kotlin" else "main" + EXTENSIONS[course])
    source.write_bytes(topic["example"].encode("utf-8"))
    artifact = directory / ("program.exe" if os.name == "nt" else "program")
    record = {"sourceFile": str(source), "sourceSha256": digest(source.read_bytes()),
              "sourceUnmodified": source.read_bytes() == topic["example"].encode("utf-8"),
              "expectedStdout": expected, "commands": []}
    record["supportFiles"] = []
    for filename, code in (support_files or {}).items():
        support = directory / filename
        support.write_bytes(code.encode("utf-8"))
        record["supportFiles"].append({"path": str(support), "sha256": digest(support.read_bytes())})
    compile_argv = None
    if course == "java":
        record["target"] = "Java 21 (--release 21), class major 65"
        compile_argv = [tools["javac"], "-encoding", "UTF-8", "--release", "21", "-Xlint:all", str(source)]
        run_argv = [tools["java"], "-Dfile.encoding=UTF-8", "-Dstdout.encoding=UTF-8", "-Dstderr.encoding=UTF-8",
                    "-cp", str(directory), "Bonjour"]
    elif course in ("c", "cpp"):
        compile_argv = compiler_command(course, tools[course], source, artifact)
        run_argv = [str(artifact)]
    elif course == "rust":
        compile_argv = [tools[course], "--edition=2021", str(source), "-o", str(artifact)]
        run_argv = [str(artifact)]
    elif course == "go":
        compile_argv = [tools[course], "build", "-o", str(artifact), str(source)]
        run_argv = [str(artifact)]
    elif course == "kotlin":
        record["target"] = "Kotlin/JVM 21 (-jvm-target 21), class major 65"
        artifact = directory / "program.jar"
        compile_argv = [tools[course], str(source), "-jvm-target", "21", "-include-runtime", "-d", str(artifact)]
        run_argv = [tools["java"], "-Dfile.encoding=UTF-8", "-Dstdout.encoding=UTF-8", "-Dstderr.encoding=UTF-8",
                    "-jar", str(artifact)]
    elif course == "swift" and Path(tools[course]).stem.casefold() == "swiftc":
        compile_argv = [tools[course], str(source), "-o", str(artifact)]
        run_argv = [str(artifact)]
    elif course == "php":
        compile_argv = [tools[course], "-n", "-l", str(source)]
        run_argv = [tools[course], "-n", "-d", "display_errors=stderr", "-d", "error_reporting=-1", str(source)]
    elif course == "ruby":
        run_argv = [tools[course], "--disable-gems", str(source)]
    else:
        run_argv = [tools[course], str(source)]
    if compile_argv:
        java_env = {"JAVA_HOME": str(Path(tools["java"]).parent.parent)} if tools.get("java") else {}
        compiled = run_command(compile_argv, directory, 90, java_env if course == "kotlin" else None)
        record["commands"].append({"phase": "lint" if course == "php" else "compile", **compiled})
        if rejection and rejection["phase"] == "compile":
            passed, reason = rejection_verdict(compiled, rejection["diagnostic"])
            return {**record, "status": "verified" if passed else "failed", "reason": reason,
                    "expectedRejection": rejection, "executed": False}
        if compiled["exitCode"] != 0:
            return {**record, "status": "toolchain_blocked" if compiled.get("winError") == 4551 else "failed",
                    "reason": "windows_application_control" if compiled.get("winError") == 4551 else "compilation_or_lint_failed",
                    "executed": False}
        required_artifact = directory / "Bonjour.class" if course == "java" else artifact
        if course != "php" and not required_artifact.is_file():
            return {**record, "status": "failed", "reason": "compiler_did_not_create_artifact", "executed": False}
        if artifact.exists():
            record["artifactSha256"] = digest(artifact.read_bytes())
        if course in ("java", "kotlin"):
            if course == "java":
                data = (directory / "Bonjour.class").read_bytes()
            else:
                with zipfile.ZipFile(artifact) as jar:
                    data = jar.read("BonjourKt.class")
            record["classMajorVersion"] = int.from_bytes(data[6:8], "big")
            if data[:4] != b"\xca\xfe\xba\xbe" or record["classMajorVersion"] != 65:
                return {**record, "status": "failed", "reason": "jvm_target_mismatch"}
    executed = run_command(run_argv, directory, 15)
    record["commands"].append({"phase": "execute", **executed})
    passed, reason = (rejection_verdict(executed, rejection["diagnostic"])
                      if rejection else output_verdict(executed, expected))
    if rejection:
        record["expectedRejection"] = rejection
    if passed and not rejection:
        record["fileChecks"] = []
        for filename, expected_content in topic.get("expectedFiles", {}).items():
            target = directory / filename
            matched = target.is_file() and target.read_bytes() == expected_content.encode("utf-8")
            record["fileChecks"].append({"path": str(target), "expectedContent": expected_content,
                                         "sha256": digest(target.read_bytes()) if target.is_file() else None,
                                         "matched": matched})
            if not matched:
                passed, reason = False, "file_content_mismatch"
    record["executed"] = executed.get("launchError") is None
    if executed.get("winError") == 4551:
        return {**record, "status": "toolchain_blocked", "reason": "windows_application_control"}
    return {**record, "status": "verified" if passed else "failed", "reason": reason}


def learning_variants(course: str, topic: dict) -> list[dict]:
    """Explicit mutations of exported examples, with fail-closed edit anchors.

    Variants are reported separately from the untouched published programmes.
    They are behavioural checks of tasks, not additional completed lessons.
    """
    key = topic["id"].split("-zero-", 1)[1]
    cases = []

    def case(name, changes, expected="", rejection=None, expected_files=None, support_files=None):
        code = topic["example"]
        for before, after in changes:
            if code.count(before) != 1:
                raise ValueError(f"Variant {topic['id']}/{name}: edit anchor occurs {code.count(before)} times")
            code = code.replace(before, after, 1)
        cases.append({"name": name, "example": code, "expected": expected,
                      "changes": [{"before": a, "after": b} for a, b in changes], "rejection": rejection,
                      "expectedFiles": expected_files or {}, "supportFiles": support_files})

    if course == "java" and key == "compiler-diagnostics":
        case("unknown-name", [("println(points + 2)", "println(point + 2)")],
             rejection={"phase": "compile", "diagnostic": "cannot find symbol"})
        case("missing-semicolon", [("int points = 3;", "int points = 3")],
             rejection={"phase": "compile", "diagnostic": "';' expected"})
        case("repaired-and-modified", [("int points = 3;", "int points = 4;")], "6\n")
    elif course == "java" and key == "array-basics":
        case("three-elements", [('{\"Atlas\", \"Contes\"}', '{"Atlas", "Contes", "Roman"}'),
                                ('println(livres[1]);', 'println(livres[2]);')], "3\nAtlas\nRoman\n")
        case("empty", [('{"Atlas", "Contes"}', '{}'), ('    livres[1] = "Poemes";\n', ''),
                       ('    System.out.println(livres[1]);\n', '')], "0\n")
    elif course == "java" and key == "instances":
        case("independent-instances", [('    premier.ajouter();',
             '    premier.ajouter();\n    second.ajouter();\n    second.ajouter();')], "4\n5\n")
    elif course == "java" and key == "encapsulation":
        case("third-loan-refused", [('    System.out.println(rayon.disponible());',
             '    System.out.println(rayon.emprunter());\n    System.out.println(rayon.disponible());')], "true\nfalse\nfalse\n0\n")
        case("private-field-rejected", [('    Rayon rayon = new Rayon();',
             '    Rayon rayon = new Rayon();\n    rayon.stock = -5;')],
             rejection={"phase": "compile", "diagnostic": "stock has private access"})
    elif course == "java" and key == "growable-lists":
        case("third-book", [('    System.out.println(livres.size());',
             '    livres.add("Roman");\n    System.out.println(livres.size());'),
             ('    System.out.println(livres.get(0));', '    System.out.println(livres.get(0));\n    System.out.println(livres.get(2));')],
             "3\nAtlas\nRoman\nAtlas\nPoemes\nRoman\n")
        case("empty-list", [('    livres.add("Atlas");\n', ''), ('    livres.add("Contes");\n', ''),
             ('    livres.set(1, "Poemes");\n', ''), ('    System.out.println(livres.get(0));\n', '')], "0\n")
        case("out-of-bounds", [('livres.get(0)', 'livres.get(2)')],
             rejection={"phase": "execute", "diagnostic": "IndexOutOfBoundsException"})
    elif course == "java" and key == "handled-exceptions":
        case("signed-decimal-overflow", [('{"12", "0", "dragon"}', '{"-1", "2.5", "2147483648"}')],
             "0\nEntier attendu\nEntier attendu\nFin\n")
        case("all-convertible", [('{"12", "0", "dragon"}', '{"-1", "2", "2147483646"}')],
             "0\n3\n2147483647\nFin\n")
    elif course == "java" and key == "text-files":
        case("unicode-file", [('"Carte trouvee"', '"Léo 東京"')], "Léo 東京\n",
             expected_files={"notes-atelier.txt": "Léo 東京"})
        case("empty-file", [('"Carte trouvee"', '""')], "\n", expected_files={"notes-atelier.txt": ""})
        case("missing-file", [('      Files.writeString(chemin, "Carte trouvee");\n', ''),
             ('"notes-atelier.txt"', '"absent-atelier.txt"')], "Acces au fichier impossible\n")
    elif course == "kotlin" and key == "safe-number":
        for name, value, expected in (("zero", "0", "1\n"), ("invalid", "dragon", "Nombre invalide\n"),
                                      ("overflow", "1000000000000", "Nombre invalide\n"),
                                      ("empty", "", "Nombre invalide\n")):
            case(name, [('"12"', json.dumps(value))], expected)
    elif course == "kotlin" and key == "list-basics":
        case("shared-readonly-view", [('    println(achats.size)', '    achats.add("eau")\n    println(achats.size)')],
             "4\nriz\n[riz, lait, pommes, eau]\n")
        case("readonly-add-rejected", [('achats.add("pommes")', 'lecture.add("pommes")')],
             rejection={"phase": "compile", "diagnostic": "unresolved reference"})
        case("val-reassignment-rejected", [('    achats.add("pommes")', '    achats = mutableListOf("autre")')],
             rejection={"phase": "compile", "diagnostic": "cannot be reassigned"})
        case("empty", [('mutableListOf("pain", "lait")', 'mutableListOf<String>()'),
                       ('    achats.add("pommes")\n', ''), ('    achats[0] = "riz"\n', ''),
                       ('    println(achats[0])\n', '')], "0\n[]\n")
    elif course == "kotlin" and key == "data-classes":
        case("renamed-copy", [('premier.copy(points = 5)', 'premier.copy(nom = "Lina", points = 5)')],
             "Profil(nom=Mina, points=3)\nProfil(nom=Lina, points=5)\ntrue\n")
        case("property-val-rejected", [('    println(premier)', '    premier.points = 8\n    println(premier)')],
             rejection={"phase": "compile", "diagnostic": "cannot be reassigned"})
    elif course == "kotlin" and key == "when-values":
        case("new-and-unknown-cases", [('        else ->', '        2 -> "Termine"\n        else ->'),
             ('listOf(0, 1, 8)', 'listOf(2, -1, 0)')], "Termine\nCode inconnu\nEn attente\n")
        case("nonexhaustive-rejected", [('        else -> "Code inconnu"\n', '')],
             rejection={"phase": "compile", "diagnostic": "exhaustive"})
    elif course == "kotlin" and key == "handled-exceptions":
        case("continue-after-catch", [('listOf(3, 0, -1)', 'listOf(-2, 1, 2)'),
             ('            println(prix(quantite))', '            println(prix(quantite))\n            println("Accepte")')],
             "Quantite negative\n4\nAccepte\n8\nAccepte\nFin\n")
    elif course == "ruby" and key == "string-interpolation":
        case("zero-and-unicode", [('"Mina"', '"Léo 東京"'), ('points = 3', 'points = 0')],
             "Léo 東京 : 0 points\nLéo 東京 : 2 points\n")
        case("rebuild-message", [('puts message', 'message = "#{nom} : #{points} points"\nputs message')],
             "Mina : 5 points\nMina : 5 points\n")
        case("missing-name", [('points = points + 2', 'points = point + 2')],
             rejection={"phase": "execute", "diagnostic": r"(?:NameError|undefined local variable).*|undefined.*point"})
    elif course == "ruby" and key == "each-block":
        case("empty", [('recompenses = [2, 4, 6]', 'recompenses = []')], "Total : 0\n[]\n")
        case("one-element", [('recompenses = [2, 4, 6]', 'recompenses = [0]')], "0\nTotal : 0\n[0]\n")
        case("changed-values", [('recompenses = [2, 4, 6]', 'recompenses = [1, 3]')], "1\n3\nTotal : 4\n[1, 3]\n")
    elif course == "ruby" and key == "instances":
        case("independent-instances", [('premier.ajouter\n', 'premier.ajouter\nsecond.ajouter\nsecond.ajouter\n')], "4\n5\n")
        case("shared-instance", [('second = Compteur.new(3)', 'second = premier')], "4\n4\n")
    elif course == "ruby" and key == "handled-exceptions":
        case("continue-after-rescue", [('[3, 0, -1]', '[1, -2, 2]'),
             ('    puts prix(quantite)', '    puts prix(quantite)\n    puts "Apres calcul"')],
             "4\nApres calcul\nQuantite negative\n8\nApres calcul\nFin\n")
    elif course in ("ruby", "go", "rust") and key in ("text-files", "file-propagation"):
        case("empty-file", [], "", support_files={"notes-atelier.txt": ""})
        case("unicode-file", [], "Léo 東京\n", support_files={"notes-atelier.txt": "Léo 東京\n"})
        case("missing-file", [('"notes-atelier.txt"', '"absent-atelier.txt"')], "Lecture impossible\n")
    elif course == "php" and key == "tableaux-boucles":
        case("empty", [("['Explorer le jardin', 'Observer <les lucioles>']", "[]")],
             "<h1>Les missions du club</h1><ul></ul><p>Fin des missions.</p>")
        case("html-quotes-unicode", [("['Explorer le jardin', 'Observer <les lucioles>']", "['<Mina> & \"Léo\"', '0']")],
             '<h1>Les missions du club</h1><ul><li>&lt;Mina&gt; &amp; &quot;Léo&quot;</li><li>0</li></ul><p>Fin des missions.</p>')
    elif course == "php" and key == "tests-validation":
        case("wrong-expectation", [("'attendu' => 'Explorer le jardin'", "'attendu' => 'Autre mission'")],
             rejection={"phase": "execute", "diagnostic": "ÉCHEC du cas 0"})
        case("numeric-zero-refused", [("    ['entree' => '<Mina>', 'attendu' => '<Mina>'],",
             "    ['entree' => '<Mina>', 'attendu' => '<Mina>'],\n    ['entree' => 0, 'attendu' => ''],"),
             ("echo '6 cas réussis'", "echo '7 cas réussis'")], "7 cas réussis\n")
    return cases


@contextmanager
def php_server(executable: str, directory: Path, record: dict):
    with socket.socket() as reservation:
        reservation.bind(("127.0.0.1", 0))
        port = reservation.getsockname()[1]
    argv = [executable, "-n", "-d", "display_errors=stderr", "-d", "error_reporting=-1",
            "-S", f"127.0.0.1:{port}", "-t", str(directory)]
    record.update(argv=argv, bindAddress="127.0.0.1", port=port)
    with (directory / "server.stdout.log").open("wb") as out, (directory / "server.stderr.log").open("wb") as err:
        process = subprocess.Popen(argv, cwd=directory, stdin=subprocess.DEVNULL, stdout=out, stderr=err)
        try:
            deadline = time.monotonic() + 8
            while True:
                if process.poll() is not None:
                    raise RuntimeError(f"PHP server exited with {process.returncode}")
                try:
                    with socket.create_connection(("127.0.0.1", port), timeout=0.2):
                        break
                except OSError:
                    if time.monotonic() >= deadline:
                        raise RuntimeError("PHP server did not become ready")
                    time.sleep(0.05)
            yield port
        finally:
            process.terminate()
            try:
                process.wait(timeout=5)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait(timeout=5)
            record["exitCodeAfterStop"] = process.returncode
    record["stdout"] = (directory / "server.stdout.log").read_text(encoding="utf-8", errors="replace")
    record["stderr"] = (directory / "server.stderr.log").read_text(encoding="utf-8", errors="replace")


class FormParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.forms, self.inputs, self.labels, self.buttons, self.links = [], [], [], [], []

    def handle_starttag(self, tag, attrs):
        values = dict(attrs)
        for name, target in (("form", self.forms), ("input", self.inputs),
                             ("label", self.labels), ("button", self.buttons), ("a", self.links)):
            if tag == name:
                target.append(values)


def http_request(port: int, path: str, expected: str, method: str = "GET", fields=None) -> dict:
    encoded = urlencode(fields or {}).encode("ascii")
    body = encoded if method == "POST" else None
    headers = {"Content-Type": "application/x-www-form-urlencoded"} if body is not None else {}
    connection = http.client.HTTPConnection("127.0.0.1", port, timeout=5)
    try:
        connection.request(method, path, body, headers)
        response = connection.getresponse()
        payload = response.read()
        content_type = response.getheader("Content-Type", "")
        passed = (response.status == 200 and payload.decode("utf-8", errors="replace") == expected
                  and content_type.lower().startswith("text/html"))
        return {"method": method, "path": path, "requestBody": encoded.decode("ascii") if body is not None else None,
                "httpStatus": response.status, "contentType": content_type,
                "expectedBody": expected, "body": payload.decode("utf-8", errors="replace"),
                "bodySha256": digest(payload), "status": "verified" if passed else "failed"}
    finally:
        connection.close()


def php_http_checks(topics: list, executable: str, directory: Path, requested_ids: set | None = None) -> dict:
    directory.mkdir()
    available = {topic["id"].split("-zero-", 1)[1]: topic for topic in topics}
    requested = set(available) if requested_ids is None else {key.split("-zero-", 1)[1] for key in requested_ids}
    for key, topic in available.items():
        if topic.get("language") == "PHP" or key == "projet-local":
            (directory / f"{key}.php").write_bytes(topic["example"].encode("utf-8"))
    for key, filename in (("requete-get", "bonjour.php"), ("post-validation", "proposition.php"),
                          ("formulaire-html", "formulaire.html"), ("formulaire-post", "proposition.html"),
                          ("tableaux-boucles", "missions.php"), ("projet-local", "index.php"),
                          ("validation-reutilisable", "validation.php")):
        if key in available:
            (directory / filename).write_bytes(available[key]["example"].encode("utf-8"))
    result = {"status": "failed", "server": {}, "checks": [], "formChecks": []}
    if "validation-reutilisable" in available and requested & {"validation-reutilisable", "tests-validation"}:
        # The exact calling example is printed in the lesson's walkthrough.
        caller = "<?php require __DIR__ . '/validation.php'; $titre = nettoyerTitre($_GET['titre'] ?? ''); echo '<p>' . htmlspecialchars($titre, ENT_QUOTES, 'UTF-8') . '</p>';"
        (directory / "essai-validation.php").write_bytes(caller.encode("utf-8"))
        result["walkthroughCaller"] = {"path": str(directory / "essai-validation.php"),
                                        "sha256": digest(caller.encode("utf-8")),
                                        "origin": "php-zero-validation-reutilisable walkthrough, distinct from published definition"}
    try:
        with php_server(executable, directory, result["server"]) as port:
            for key, expected in EXPECTED["php"].items():
                if key in available and key in requested and key not in ("validation-reutilisable", "tests-validation"):
                    result["checks"].append({"topicId": f"php-zero-{key}", "case": "original_default",
                                              **http_request(port, f"/{key}.php", expected)})
            if "validation-reutilisable" in available and requested & {"validation-reutilisable", "tests-validation"}:
                for name, query, expected in (
                    ("trim", {"titre": "  Mina  "}, "<p>Mina</p>"),
                    ("missing", {}, "<p></p>"), ("array", {"titre[]": "Mina"}, "<p></p>"),
                    ("zero-string", {"titre": "0"}, "<p>0</p>"),
                    ("whitespace", {"titre": " \t\n "}, "<p></p>"),
                    ("html-unicode", {"titre": '<Mina> & "Léo"'}, "<p>&lt;Mina&gt; &amp; &quot;Léo&quot;</p>"),
                ):
                    path = "/essai-validation.php" + ("?" + urlencode(query) if query else "")
                    result["checks"].append({"topicId": "php-zero-validation-reutilisable", "case": name,
                                              **http_request(port, path, expected)})
            if "requete-get" in available and ("requete-get" in requested or "projet-local" in requested):
                for name, query, expected_name in (
                    ("text", {"pseudo": "Mina"}, "Mina"), ("empty_string", {"pseudo": ""}, ""),
                    ("zero_string", {"pseudo": "0"}, "0"),
                    ("array_type", {"pseudo[]": "Mina"}, "Explorateur"),
                    ("unicode_and_html", {"pseudo": '<script>alert("x")</script> & Léo'},
                     '&lt;script&gt;alert(&quot;x&quot;)&lt;/script&gt; &amp; Léo'),
                    ("quotes", {"pseudo": "Mina 'A'"}, "Mina &#039;A&#039;"),
                    ("missing_after_other_requests", {}, "Explorateur"),
                ):
                    path = "/bonjour.php" + ("?" + urlencode(query) if query else "")
                    result["checks"].append({"topicId": "php-zero-requete-get", "case": name,
                                              **http_request(port, path, f"<h1>Bienvenue, {expected_name} !</h1>")})
            if "post-validation" in available and ("post-validation" in requested or "projet-local" in requested):
                for name, fields, expected in (
                    ("missing", {}, "<p>Écris une mission avant de l’envoyer.</p>"),
                    ("whitespace", {"mission": " \t\r\n "}, "<p>Écris une mission avant de l’envoyer.</p>"),
                    ("array_type", {"mission[]": "Mina"}, "<p>Écris une mission avant de l’envoyer.</p>"),
                    ("trim", {"mission": "  Explorer le jardin  "}, "<p>Proposition reçue : Explorer le jardin</p>"),
                    ("zero_string", {"mission": "0"}, "<p>Proposition reçue : 0</p>"),
                    ("unicode_and_html", {"mission": ' <Mina> & "Léo" '},
                     "<p>Proposition reçue : &lt;Mina&gt; &amp; &quot;Léo&quot;</p>"),
                    ("missing_after_other_requests", {}, "<p>Écris une mission avant de l’envoyer.</p>"),
                ):
                    result["checks"].append({"topicId": "php-zero-post-validation", "case": name,
                                              **http_request(port, "/proposition.php", expected, "POST", fields)})
            for key, filename, method, action, field, value, expected in (
                ("formulaire-html", "formulaire.html", "get", "bonjour.php", "pseudo", "Mina", "<h1>Bienvenue, Mina !</h1>"),
                ("formulaire-post", "proposition.html", "post", "proposition.php", "mission", "Explorer", "<p>Proposition reçue : Explorer</p>"),
            ):
                if key not in available or (key not in requested and "projet-local" not in requested):
                    continue
                served = http_request(port, "/" + filename, available[key]["example"])
                form = FormParser()
                form.feed(served["body"])
                linked = (len(form.forms) == 1 and form.forms[0].get("method") == method
                          and form.forms[0].get("action") == action
                          and any(item.get("name") == field and item.get("id") == field and "required" in item for item in form.inputs)
                          and any(label.get("for") == field for label in form.labels)
                          and any(button.get("type") == "submit" for button in form.buttons))
                submission = http_request(port, "/" + action + ("?" + urlencode({field: value}) if method == "get" else ""),
                                          expected, method.upper(), {field: value} if method == "post" else None)
                result["formChecks"].append({"topicId": f"php-zero-{key}", "formAttributesVerified": linked,
                                             "served": served, "submission": submission,
                                              "status": "verified" if linked and served["status"] == submission["status"] == "verified" else "failed"})
            if "projet-local" in requested:
                landing = http_request(port, "/index.php", EXPECTED["php"]["projet-local"])
                links = FormParser()
                links.feed(landing["body"])
                targets = [("missions.php", EXPECTED["php"]["tableaux-boucles"]),
                           ("formulaire.html", available["formulaire-html"]["example"]),
                           ("proposition.html", available["formulaire-post"]["example"])]
                linked = [a.get("href") for a in links.links] == [name for name, _ in targets]
                result["checks"].append({"topicId": "php-zero-projet-local", "case": "navigation-links",
                                          "status": "verified" if linked else "failed", "landing": landing})
                for filename, expected in targets:
                    result["checks"].append({"topicId": "php-zero-projet-local", "case": "follow-link-" + filename,
                                              **http_request(port, "/" + filename, expected)})
        checks = result["checks"] + result["formChecks"]
        # Access logs are expected on stderr; PHP diagnostics are not.
        diagnostics = re.search(r"(?:PHP\s+(?:Fatal error|Warning|Parse error|Deprecated)|Fatal error:|Warning:|Parse error:)",
                                result["server"].get("stderr", ""), re.I)
        result["phpDiagnosticFound"] = bool(diagnostics)
        result["status"] = "verified" if checks and all(item["status"] == "verified" for item in checks) else "failed"
        if diagnostics:
            result["status"] = "failed"
    except (OSError, RuntimeError, KeyError, http.client.HTTPException) as error:
        result["diagnostic"] = f"{type(error).__name__}: {error}"
    write_json(directory / "http-report.json", result)
    return result


def coverage_status(examples: list[dict], integrations: list[dict]) -> tuple[str, int]:
    states = Counter(item["status"] for item in examples)
    if states["failed"] or any(item["status"] == "failed" for item in integrations):
        return "failed", 1
    if not examples or any(state not in ("verified", "instructions_not_program") for state in states):
        return "partial", 2
    if not states["verified"]:
        return "partial", 2
    if any(item["status"] != "verified" for item in integrations):
        return "partial", 2
    return "verified_requested_programs", 0


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--snapshot", type=Path, help="Explicit frozen export; default: export current Dart catalogue")
    parser.add_argument("--literal-inputs", action="store_true",
                        help="Explicit diagnostic mode: freeze raw Dart literals without compiling the catalogue; no Dart export claim")
    parser.add_argument("--sources", type=Path, help="Frozen Dart directory for --snapshot (default: snapshot's directory)")
    parser.add_argument("--output", type=Path, help="New evidence directory; must not already exist")
    parser.add_argument("--courses", nargs="+", choices=COURSES, default=list(COURSES))
    parser.add_argument("--tool", action="append", default=[], metavar="NAME=PATH")
    parser.add_argument("--only-new", action="store_true", help="Exclude known pre-0.10 IDs; unknown new IDs still require review")
    parser.add_argument("--baseline", type=Path, help="With --only-new, compare bytes to an explicit older export instead of known IDs")
    parser.add_argument("--variants", action="store_true", help="Also execute reviewed task mutations and intentional errors")
    args = parser.parse_args(argv)
    if args.sources and not args.snapshot:
        parser.error("--sources requires --snapshot; a live export freezes its own Dart inputs")
    if args.literal_inputs and args.snapshot:
        parser.error("--literal-inputs cannot be combined with --snapshot")
    if args.baseline and not args.only_new:
        parser.error("--baseline requires --only-new")
    overrides = {}
    for value in args.tool:
        if "=" not in value:
            parser.error("--tool requires NAME=PATH")
        key, path = value.split("=", 1)
        if key not in ("dart", "javac", *COURSES) or not path:
            parser.error(f"Invalid tool override: {key}")
        overrides[key] = path
    args.courses = list(dict.fromkeys(args.courses))
    output = (args.output or FINAL_EVIDENCE / ("run-" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ"))).resolve()
    output.mkdir(parents=True, exist_ok=False)
    report = {"schemaVersion": 2, "status": "partial", "startedAt": datetime.now(timezone.utc).isoformat(),
              "invocation": [sys.executable, str(Path(__file__).resolve()), *(argv if argv is not None else sys.argv[1:])],
              "requestedCourses": args.courses, "onlyNew": args.only_new,
              "selectionMode": "baseline_bytes" if args.baseline else "pre_0_10_ids" if args.only_new else "all",
              "verifierSha256": digest(Path(__file__).read_bytes()), "pythonVersion": sys.version,
              "scope": "Exact exported examples; manually reviewed stdout contracts; native subprocesses and PHP loopback HTTP",
              "sourceSnapshots": {}, "tools": {}, "examples": [], "variants": [], "integrations": [],
              "courseSummary": {}, "excludedExisting": [],
              "limitations": ["No Flutter, Gradle, paid API, account, or remote compiler is used.",
                               "Environment installation instructions are recorded, not executed as programs.",
                               "PHP HTTP checks use an HTTP client, not a browser; no visual or required-field browser validation claim.",
                               "Rust uses rustc for complete dependency-free examples, not the Cargo installation workflow.",
                               "Only explicitly listed task mutations are executed; quizzes and other error branches are not certified.",
                               "A successful TinyCC run does not establish GCC availability or full ISO C17 conformance.",
                               "Results apply to frozen input hashes; later edits and courses outside the requested nine are not certified."]}
    (output / "verifier-source.py").write_bytes(Path(__file__).read_bytes())

    def finish():
        for course in args.courses:
            items = [item for item in report["examples"] if item["course"] == course]
            report["courseSummary"][course] = dict(Counter(item["status"] for item in items))
        report["counts"] = dict(Counter(item["status"] for item in report["examples"]))
        report["variantCounts"] = dict(Counter(item["status"] for item in report["variants"]))
        report["status"], exit_code = coverage_status(report["examples"], report["integrations"] + report["variants"])
        report.update(exitCode=exit_code, completedAt=datetime.now(timezone.utc).isoformat())
        write_json(output / "report.json", report)
        print(json.dumps({"status": report["status"], "exitCode": exit_code,
                          "snapshotSha256": report.get("snapshot", {}).get("sha256"),
                          "counts": report["counts"], "variantCounts": report["variantCounts"],
                          "excludedExisting": len(report["excludedExisting"]),
                          "courseSummary": report["courseSummary"], "report": str(output / "report.json")},
                         ensure_ascii=False, indent=2))
        return exit_code

    try:
        if args.literal_inputs:
            snapshot, sources, report["export"] = freeze_literal_inputs(output, args.courses)
        elif args.snapshot:
            snapshot, sources = args.snapshot, args.sources or args.snapshot.parent
            report["export"] = {"mode": "explicit_snapshot", "status": "not_executed"}
        else:
            snapshot, sources, report["export"] = export_current(output, find_dart(overrides.get("dart")))
            if report["export"]["status"] != "verified":
                report["inputDiagnostic"] = report["export"].get("reason")
                return finish()
        snapshot_bytes = snapshot.read_bytes()
        (output / "foundations.snapshot.json").write_bytes(snapshot_bytes)
        report["snapshot"] = {"originalPath": str(snapshot.resolve()), "sha256": digest(snapshot_bytes), "bytes": len(snapshot_bytes)}
        selected = index_snapshot(json.loads(snapshot_bytes))
        baseline = None
        if args.baseline:
            baseline_bytes = args.baseline.read_bytes()
            (output / "baseline.snapshot.json").write_bytes(baseline_bytes)
            baseline = index_snapshot(json.loads(baseline_bytes))
            report["baseline"] = {"originalPath": str(args.baseline.resolve()), "sha256": digest(baseline_bytes)}
    except (OSError, ValueError, KeyError, TypeError) as error:
        report["inputDiagnostic"] = f"{type(error).__name__}: {error}"
        return finish()
    tools, report["tools"] = find_tools({key: value for key, value in overrides.items() if key != "dart"})
    for course in args.courses:
        if course not in selected:
            report["examples"].append({"course": course, "id": course, "status": "missing_snapshot_course"})
            continue
        all_topics = selected[course]["topics"]
        previous = baseline.get(course, {"topics": []})["topics"] if baseline is not None else None
        topics, excluded = (select_added_topics(course, all_topics) if args.only_new and baseline is None
                            else select_topics(all_topics, previous))
        report["excludedExisting"].extend({"course": course, **item} for item in excluded)
        source = sources / ("foundations_frameworks.dart" if course == "php" else "foundations_languages.dart")
        source_error = None
        try:
            source_bytes = source.read_bytes()
            (output / source.name).write_bytes(source_bytes)
            report["sourceSnapshots"][source.name] = {"path": str(source.resolve()), "sha256": digest(source_bytes)}
            source_topics = dart_examples(source, course)
        except (OSError, ValueError) as error:
            source_topics, source_error = {}, str(error)
        required = ("javac", "java") if course == "java" else ("kotlin", "java") if course == "kotlin" else (course,)
        missing_tools = [key for key in required if not tools.get(key)]
        preflight = None
        if course in ("c", "cpp", "go", "rust") and topics and not missing_tools:
            preflight = native_preflight(course, tools[course], output / f"{course}-toolchain-probe")
            report["tools"][course]["preflight"] = preflight
        for topic in topics:
            kind = classify(course, topic)
            original = source_topics.get(topic["id"], {})
            item = {"course": course, "id": topic["id"], "title": topic["title"], "kind": kind,
                    "exampleSha256": digest(topic["example"].encode("utf-8")),
                    "sourceParity": original.get("example") == topic["example"],
                    "sourceLine": original.get("sourceLine"), "topicBlockSha256": original.get("topicBlockSha256")}
            if source_error:
                item["sourceDiagnostic"] = source_error
            if not item["sourceParity"]:
                item.update(status="source_snapshot_mismatch", reason="Export does not match the frozen Dart example")
            elif not reviewed_example(topic):
                item.update(status="unreviewed_contract", reason="Exact example bytes have no independently reviewed contract")
            elif kind == "instructions_not_program":
                item.update(status="instructions_not_program", reason="Terminal/installation instructions; not executed as language code")
            elif kind == "unreviewed_program":
                item.update(status="unreviewed_contract", reason="No independently reviewed expected stdout")
            elif missing_tools:
                item.update(status="tool_missing", missingTools=missing_tools)
            elif preflight and not preflight["ready"]:
                item.update(status="toolchain_blocked", reason=preflight["reason"], diagnosticFile=f"{course}-toolchain-probe")
            elif kind in ("http_form", "http_page"):
                item.update(status="http_pending")
            else:
                key = topic["id"].split("-zero-", 1)[1]
                support_files = {}
                program_topic = dict(topic)
                if course == "php" and key == "tests-validation":
                    dependency = next((t for t in all_topics if t["id"] == "php-zero-validation-reutilisable"), None)
                    if dependency is None or not reviewed_example(dependency):
                        item.update(status="unreviewed_contract", reason="Reviewed validation.php dependency is missing")
                        report["examples"].append(item)
                        continue
                    support_files["validation.php"] = dependency["example"]
                if (course in ("go", "ruby") and key == "text-files") or (course == "rust" and key == "file-propagation"):
                    support_files["notes-atelier.txt"] = "Carte trouvee\n"
                if course == "java" and key == "text-files":
                    program_topic["expectedFiles"] = {"notes-atelier.txt": "Carte trouvee"}
                item.update(execute_program(course, program_topic, EXPECTED[course][key], output / topic["id"], tools,
                                            support_files=support_files))
                if kind == "php_library" and item["status"] == "verified":
                    item["status"] = "library_pending"
            report["examples"].append(item)
            if args.variants and item["status"] == "verified" and kind == "complete_program":
                try:
                    variants = learning_variants(course, topic)
                except ValueError as error:
                    report["variants"].append({"course": course, "topicId": topic["id"],
                                               "status": "failed", "reason": str(error)})
                    continue
                for variant in variants:
                    run = execute_program(course, {"example": variant["example"], "expectedFiles": variant["expectedFiles"]}, variant["expected"],
                                          output / (topic["id"] + "--" + variant["name"]), tools,
                                          rejection=variant["rejection"],
                                          support_files=variant["supportFiles"] if variant["supportFiles"] is not None else support_files)
                    report["variants"].append({**run, "course": course, "topicId": topic["id"],
                                               "case": variant["name"], "sourceUnmodified": False,
                                               "originalExampleSha256": item["exampleSha256"],
                                               "changes": variant["changes"]})
        present_ids = {topic["id"] for topic in all_topics}
        previous_ids = ({topic["id"] for topic in previous} if previous is not None else PRE_010_IDS[course])
        # The frozen Dart source defines this snapshot's scope. Later contracts
        # must not make an internally complete historical snapshot incomplete.
        expected_ids = (set(source_topics) if source_error is None else
                        {f"{course}-zero-{key}" for key in EXPECTED[course]})
        for expected_id in sorted(expected_ids):
            if args.only_new and expected_id in previous_ids:
                continue
            if expected_id not in present_ids:
                report["examples"].append({"course": course, "id": expected_id,
                                           "status": "missing_snapshot_example",
                                           "reason": "A reviewed example is absent from the selected snapshot"})
        if course == "php" and topics and not missing_tools:
            php_items = [item for item in report["examples"] if item["course"] == "php"]
            all_source_parity = all(source_topics.get(t["id"], {}).get("example") == t["example"] for t in all_topics)
            eligible_http = {item["id"] for item in php_items if item["status"] in ("verified", "http_pending", "library_pending")}
            if all(item.get("sourceParity", False) for item in php_items) and all_source_parity and eligible_http:
                integration = php_http_checks([t for t in all_topics if reviewed_example(t)], tools["php"], output / "php-http",
                                              eligible_http)
                report["integrations"].append({"course": "php", **integration})
                forms = {form["topicId"]: form for form in integration["formChecks"]}
                for item in php_items:
                    if item["status"] in ("http_pending", "library_pending"):
                        if item["kind"] in ("http_page", "php_library"):
                            checks = [c for c in integration["checks"] if c["topicId"] == item["id"]]
                            item["status"] = "verified" if checks and all(c["status"] == "verified" for c in checks) else "failed"
                        else:
                            item["status"] = forms.get(item["id"], {"status": "failed"})["status"]
                        item["evidenceFile"] = "php-http/http-report.json"
            elif all(item.get("sourceParity", False) for item in php_items) and not all_source_parity:
                report["integrations"].append({"course": "php", "status": "partial",
                                               "reason": "HTTP dependency examples are missing or differ from frozen sources"})
    if report["export"]["mode"] == "direct_dart_vm":
        report["sourceDriftAtFinish"] = [name for name, sha in report["export"]["sources"].items()
                                         if digest((APP / name).read_bytes()) != sha]
    return finish()


if __name__ == "__main__":
    raise SystemExit(main())
