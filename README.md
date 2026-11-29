# Engineering Assistant

**For World of Warcraft: Forever.** A small window that tells you what to craft next to level Engineering from 1 to 300, which parts and materials you still need, and which tools to carry.

## Features

- Detects your Engineering skill and shows the current step of the route: the recipe, its range, and about how many crafts are left.
- Lists the materials for the rest of the step, with what you have in your bags and bank (green when you have enough, red when you don't).
- Tells you where the recipe comes from: already known, your trainer, or the vendor who sells the schematic and their zone (only the vendors of your faction are shown).
- Tools reminder: Blacksmith Hammer, Arclight Spanner and Gyromatic Micro-Adjustor, in green when they are in your bags and in red when they are missing. Steps that make a tool tell you to keep it.
- Reminds you to train the next rank (Journeyman, Expert, Artisan) when you reach it, with the character level it needs.
- Smart shopping list from your current skill to 300. Engineering reuses its own parts (bolts, blasting powder, tubes, frameworks...): the list does not ask you to buy parts the route makes for you. When the route uses more of a part than it makes, it tells you how many extra to craft and adds their materials to the list.
- Progress bar per material and a button to hide what you already have.
- Opens by itself next to the Engineering window, and closes with it. You can turn this off in the settings.
- Recipe and item names come from the game, so they appear in your client's language. The interface is in English and French.
- Hover a recipe or a material to see its tooltip.

## Commands

- `/enga` or `/inge`: show or hide the window
- `/enga list` or `/inge courses`: open the shopping list tab
- `/enga reset`: move the window back to its default position
- `/enga help` or `/inge aide`: list the commands

You can also open it from the addon menu next to the minimap. Drag the window to move it.

## Notes

- The bank is only counted after you have opened it once in the session.
- The route follows Wowhead's WoW Forever Engineering leveling guide (updated 3 November 2026). Craft counts are estimates: each craft does not always give a skill point.

## Minimap button and settings

- A button sits around the minimap: left click opens or closes the window, right click opens the settings, and you can drag it around the minimap.
- Engineering Assistant has its own page in the game menu: Options > AddOns > Engineering Assistant.
- To hide or show the minimap button: the checkbox on that page, or `/enga minimap`.
- The same page has a checkbox to open the window automatically next to the Engineering window.

## License

MIT. Made by Aipickk.


---

# Assistant Ingénierie

**Pour World of Warcraft: Forever.** Une petite fenêtre qui te dit quoi fabriquer pour monter l'Ingénierie de 1 à 300, quelles pièces et quels matériaux il te manque, et quels outils avoir sur toi.

## Fonctions

- Détecte ta compétence d'Ingénierie et affiche l'étape actuelle de la route : la recette, sa tranche et environ combien de fabrications il reste.
- Liste les matériaux pour finir l'étape, avec ce que tu as dans tes sacs et ta banque (en vert quand tu en as assez, en rouge sinon).
- Indique où apprendre la recette : déjà connue, chez ton maître, ou chez le vendeur du schéma et sa zone (seuls les vendeurs de ta faction sont affichés).
- Rappel des outils : Marteau de forgeron, Clé plate arc-lumière et Micro-ajusteur gyromatique, en vert quand ils sont dans tes sacs et en rouge quand ils manquent. Les étapes qui fabriquent un outil te disent de le garder.
- Te rappelle d'apprendre le rang suivant (Compagnon, Expert, Artisan) au bon moment, avec le niveau de personnage requis.
- Liste de courses intelligente de ta compétence actuelle jusqu'à 300. L'Ingénierie réutilise ses propres pièces (boulons, poudres d'explosion, tubes, armatures…) : la liste ne te fait pas acheter les pièces que la route te fait fabriquer. Quand la route utilise plus d'une pièce qu'elle n'en fabrique, elle t'indique combien en fabriquer en plus et ajoute leurs matériaux à la liste.
- Une barre de progression par matériau et un bouton pour masquer ce que tu as déjà.
- S'ouvre tout seul à côté de la fenêtre d'Ingénierie et se ferme avec elle. Tu peux le désactiver dans les réglages.
- Les noms des recettes et des objets viennent du jeu, dans la langue de ton client. L'interface est en français et en anglais.
- Survole une recette ou un matériau pour voir son infobulle.

## Commandes

- `/inge` ou `/enga` : afficher ou cacher la fenêtre
- `/inge courses` ou `/enga list` : ouvrir l'onglet liste de courses
- `/inge reset` : replacer la fenêtre à sa position par défaut
- `/inge aide` : lister les commandes

Tu peux aussi l'ouvrir depuis le menu des addons à côté de la minicarte. Fais glisser la fenêtre pour la déplacer.

## Remarques

- La banque n'est comptée qu'après l'avoir ouverte une fois pendant la session.
- La route suit le guide de montée d'Ingénierie de Wowhead pour WoW Forever (mis à jour le 3 novembre 2026). Les nombres de fabrications sont des estimations : chaque fabrication ne donne pas toujours un point.

## Bouton de la minicarte et réglages

- Un bouton se trouve autour de la minicarte : clic gauche pour ouvrir ou fermer la fenêtre, clic droit pour les réglages, et tu peux le faire glisser autour de la minicarte.
- Assistant Ingénierie a sa propre page dans le menu du jeu : Options > AddOns > Assistant Ingénierie.
- Pour cacher ou afficher le bouton de la minicarte : la case de cette page, ou `/inge minicarte`.
- La même page a une case pour ouvrir la fenêtre automatiquement à côté de la fenêtre d'Ingénierie.

## Licence

MIT. Créé par Aipickk.
