# Observations initiales

Date du releve : 4 decembre 2026. Sources : commandes ADB executees sur le telephone connecte.

## Environnement confirme

| Element | Valeur observee |
| --- | --- |
| Modele | Motorola Edge 2024 |
| Version Android | 16 |
| Resolution physique | 1080 x 2400 px |
| Densite physique | 400 dpi |
| Etat ADB | `device`, connexion autorisee |
| Package cible | `tech.coddy.coddyapp` |
| Activite principale | `tech.coddy.coddyapp/.MainActivity` |
| Version de l'application | 2.3.10 |
| Code de version | 163 |
| SDK minimal declare | 32 |
| SDK cible declare | 36 |
| Architecture installee | arm64-v8a |

Le telephone s'est initialement verrouille automatiquement, puis l'interface est redevenue accessible. Des captures PNG de Coddy ont ete obtenues et relues. L'inventaire detaille se trouve dans `FEATURES.md`.

L'extraction de l'arbre d'accessibilite a initialement echoue avec le message Android `ERROR: could not get idle state.` Elle a ensuite reussi dans une lecon HTML : la capture `034` contient un arbre de 56 noeuds. La plupart des premiers releves restent fondes sur les captures d'ecran.

L'outil de capture refuse les captures lorsque le verrouillage ou une autre application occupe le premier plan. Les captures PNG et leurs metadonnees JSON restent dans `evidence/screens/`, hors du suivi Git.

## A determiner par observation

- Ecrans et parcours effectivement accessibles dans cette installation.
- Regles de progression et de correction des exercices.
- Langues, contenus, notifications et reglages.
- Dependances reseau et besoins du futur mode hors connexion.
- Technologies de notre implementation, a choisir selon les besoins observes.

Ces informations ne permettent pas encore d'affirmer qu'une reconstruction est complete ni qu'un parcours a ete teste de bout en bout.
