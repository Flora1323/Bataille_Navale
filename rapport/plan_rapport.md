# Rapport : Fouille archéologique (RDC1 2026-2027)
## 1. Thème et correspondance avec la bataille navale

Pour ce projet, nous avons misé sur une pointe d'originalité, on a remplacé les navires par des vestiges archéologiques enfouis sous le sable. Chaque joueur dissimule les siens sur une grille de 10 × 10 (colonnes A à J, lignes 1 à 10), et son adversaire creuse case par case pour les retrouver. Les règles de la bataille navale sont conservées, seul le nom des navires est revisité.

| Bataille navale | Fouille archéologique | Taille | Effectif |
|---|---|---|---|
| Porte-avions | Dinosaure (squelette) | 6 cases | 1 |
| Croiseur | Sarcophage | 4 cases | 2 |
| Contre-torpilleur | Statue | 3 cases | 3 |
| Sous-marin | Poignard | 2 cases | 4 |
| À l'eau | Que du sable | | |
| Touché | Fragment découvert | | |
| Coulé | Vestige exhumé | | |

La flotte complète compte 10 vestiges, soit 31 cases. Deux vestiges ne doivent jamais se toucher, ni par un côté ni par un coin. La partie se termine quand tous les vestiges d'un joueur sont exhumés.

## 2. Structure XML

Un document XML décrit l'état d'une grille à un instant donné. Sa racine fouille contient deux parties :

vestiges : la liste des vestiges placés. Chaque vestige possède un id (par exemple p4) et un type (dinosaure, sarcophage, statue ou poignard). Il contient autant d'éléments case que de cases occupées, chacune avec une colonne col (A à J) et une ligne lig (1 à 10).
coups : la liste des coups tirés par l'adversaire. Chaque coup a les mêmes attributs col et lig.

Exemple : 
```xml
<fouille>
  <vestiges>
    <vestige id="p4" type="poignard">
      <case col="A" lig="8"/><case col="B" lig="8"/>
    </vestige>
  </vestiges>
  <coups>
    <coup col="A" lig="8"/>
  </coups>
</fouille>
```

Choix de conception : 

Les cases de chaque vestige sont listées explicitement plutôt que résumées par une position de départ et une orientation. Cela permet de représenter des vestiges mal formés (non alignés, discontinus) pour tester les contrôles d'erreur, et simplifie la détection des contacts.

Le résultat d'un coup (touché, raté, coulé) n'est pas stocké : il est déduit par la feuille XSLT en comparant les coups aux vestiges. Cela évite toute incohérence entre les données.

Le schéma XSD reste volontairement permissif sur la composition de la flotte, pour que des grilles vides, partielles ou invalides restent des documents XML valides. Les règles du jeu sont contrôlées par le XSLT.

## 3. Validations assurées par le XSD (A)

## 4. Validations assurées par le XSLT
### 4.1 Forme des vestiges (A)

### 4.2 Règles : flotte, chevauchements, contacts

Principe : Les trois règles de validité d'une grille portent sur la relation entre plusieurs vestiges. Un schéma XSD 1.0 ne peut pas les exprimer, car il valide la structure d'un élément sans pouvoir le comparer à ses voisins. Nous les avons donc confiées à la feuille XSLT. Chaque contrôle produit un message d'erreur qui nomme précisément le problème.

Règle 1 : composition de la flotte. Pour chaque type de vestige, le template "verifier-type" compte les vestiges déclarés (count avec un filtre sur l'attribut type) et le compare à l'effectif attendu : 1 dinosaure, 2 sarcophages, 3 statues, 4 poignards. Ce template est paramétré (type et effectif) et appelé quatre fois, ce qui évite de répéter le code.

Règle 2 : chevauchement. Pour chaque case de chaque vestige, on cherche une case de même colonne et même ligne dans les vestiges qui suivent dans le document. On ne regarde que vers l'avant pour ne signaler chaque chevauchement qu'une fois. Le message indique les deux vestiges et la case concernée.

Règle 3 : contact. Deux vestiges se touchent si l'une de leurs cases est voisine d'une case de l'autre, côtés et coins compris. Les lignes sont déjà des nombres, et les colonnes sont converties en nombres par la position de la lettre dans la chaîne ABCDEFGHIJ. Il y a contact quand l'écart en colonne et l'écart en ligne valent au plus 1 en valeur absolue. XPath 1.0 n'ayant pas de valeur absolue, on teste que le carré de chaque écart est inférieur ou égal à 1. Le cas « même case » est exclu du test (il relève de la règle 2).

Choix de conception. Deux vestiges qui se chevauchent se touchent aussi. Nous avons choisi de signaler les deux problèmes, car chacun est vrai et cela simplifie le code. C'est pour cela que lors des tests dans le fichier invalide_chevauchement.xml nous avons également la présence des contacts affichés.

Verdict global. Tous les messages d'erreur sont rassemblés dans une variable de fouille.xsl. Si elle est vide, la grille est déclarée valide (fidèle à l'énoncé), et l'état de la partie peut alors être affiché.

### 4.3 Affichage et état de la partie (C)

## 5. Jeux d'exemples et résultats attendus


AJOUTER DES TRUCS ICI LES GARS 

### **Tableau de règles :**

| Fichier | Ce qu'il teste | Résultat attendu | Résultat obtenu | 
|---|---|---|---| 
| grille_complete.xml | flotte du sujet, valide | "Grille valide", aucune erreur |![grille valide](captures/valide_grille.png)| 
| invalide_flotte.xml | un seul dinosaure | 3 messages : 2 sarcophages, 3 statues, 4 poignards manquants|![flotte](captures/invalide_flotte.png)| 
| invalide_chevauchement.xml | poignard p4 sur A6 | 1 chevauchement (A6) + 3 contacts |![chevauchement](captures/chevauchement.png)| 
| invalide_contact.xml (test 1) | p4 en B7-C7 | 1 contact en diagonale (s2 A6 et p4 B7) |![contact1](captures/contact1.png) | 
| invalide_contact.xml (test 2)	| p4 en A7-B7 | 2 contacts (côté et coin) |![contact2](captures/contact2.png) | 