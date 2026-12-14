# Engineering Assistant

**For World of Warcraft: Forever.** A small window that tells you what to craft next to level Engineering from 1 to 300, which parts and materials you still need, and which tools to carry.

## Features

- Detects your Engineering skill and shows the current step of the route: the recipe, its range, and about how many crafts are left.
- Lists the materials for the rest of the step, with what you have in your bags and bank (green when you have enough, red when you don't).
- Tells you where the recipe comes from: already known, your trainer, or where to get the schematic: vendor and zone (only the vendors of your faction are shown), monster, zone and level if it drops, quest and zone if a quest gives it.
- Tools reminder: the Blacksmith Hammer (from 30) and the Arclight Spanner (from 125), in green when they are in your bags and in red when they are missing. The step that makes the spanner tells you to keep it.
- **Gear to craft and wear**: under the materials, up to three pieces you can craft now and wear at your level, one per slot, picked for your class (goggles, guns, trinkets, cloaks...). Pieces whose recipe you know and that still give skill points come first; otherwise the note says where to get the schematic: the vendor and zone, the monster with its zone and level, or the quest. Pieces you already have, or slots where you already wear gear of the same or higher level, are hidden.
- Reminds you to train the next rank (Journeyman, Expert, Artisan) when you reach it, with the character level it needs.
- Smart shopping list from your current skill to 300. Engineering reuses its own parts (bolts, blasting powder, tubes, frameworks...): the list does not ask you to buy parts the route makes for you. When the route uses more of a part than it makes, it tells you how many extra to craft and adds their materials to the list.
- **Auction House prices**: each missing material shows what it costs at the Auction House, with the total for the current step and for the whole shopping list. Prices come from your own Auction House searches, from Gold Rush when it is installed (full scans), or from Auctionator or TSM. The tooltip shows the price of one unit, where it comes from and how old it is. Materials sold by a merchant (threads, dyes, salt, flux, vials, spices...) are left out. Can be turned off in the settings.
- Progress bar per material and a button to hide what you already have.
- Opens by itself next to the Engineering window, and closes with it. You can turn this off in the settings.
- Recipe and item names come from the game, so they appear in your client's language. The interface is in English and French.
- Hover a recipe or a material to see its tooltip.
- **Merchant's Favor**: the 28 schematics sold by the Azeroth Commerce Authority (Alliance) and Durotar Supply and Logistics (Horde) camps show their price in Merchant's Favor, the reputation they need (Friendly or Honored) and how to earn the Favor (fill Waylaid Crates and hand them in at the camp).
- **Camp tab**: the camp objects of the profession (Reagent Bot (trainer, skill 20), Repair Bot (blueprint from Sneed, The Deadmines, skill 140) and Anarchist's Workbench (blueprint from Ezra Grimm, Stratholme, skill 300; its Essence of Anarchy also drops from Ezra Grimm)), whether you know each one, and its materials. Below, every reputation your recipes ask for: your standing, how much you still need, and how to gain it (repeatable turn-ins with the items and how many, quests and zones). Recipes sold against a reputation also show how much you still need.

## Commands

- `/enga` or `/inge`: show or hide the window
- `/enga list` or `/inge courses`: open the shopping list tab
- **Prix à l'hôtel des ventes** : chaque composant qui manque affiche son prix à l'hôtel des ventes, avec le total pour l'étape en cours et pour toute la liste de courses. Les prix viennent de tes propres recherches à l'hôtel des ventes, de Gold Rush s'il est installé (relevés complets), ou d'Auctionator ou TSM. L'infobulle montre le prix d'une unité, d'où il vient et de quand il date. Les composants vendus par un marchand (fils, teintures, sel, flux, fioles, épices…) sont laissés de côté. Se désactive dans les réglages.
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


## Names in French

On a French client, the names of vendors, trainers, monsters, quests and containers are shown in French. They come from the French World of Warcraft Classic database of pfQuest (github.com/shagu/pfQuest, MIT license). Names that WoW Forever added since Classic come from Wowhead's French WoW Forever pages.

## Fonts

The window uses Barlow Condensed and Russo One, under the SIL Open Font License (license files in Media/Fonts).

---

# Assistant Ingénierie

**Pour World of Warcraft: Forever.** Une petite fenêtre qui te dit quoi fabriquer pour monter l'Ingénierie de 1 à 300, quelles pièces et quels matériaux il te manque, et quels outils avoir sur toi.

## Fonctions

- Détecte ta compétence d'Ingénierie et affiche l'étape actuelle de la route : la recette, sa tranche et environ combien de fabrications il reste.
- Liste les matériaux pour finir l'étape, avec ce que tu as dans tes sacs et ta banque (en vert quand tu en as assez, en rouge sinon).
- Indique où apprendre la recette : déjà connue, chez ton maître, ou où trouver le schéma : vendeur et zone (seuls les vendeurs de ta faction sont affichés), monstre, zone et niveau s'il tombe sur des monstres, quête et zone s'il vient d'une quête.
- Rappel des outils : le Marteau de forgeron (dès 30) et la Clé plate arc-lumière (dès 125), en vert quand ils sont dans tes sacs et en rouge quand ils manquent. L'étape qui fabrique la clé te dit de la garder.
- **À fabriquer pour t'équiper** : sous les matériaux, jusqu'à trois pièces que tu peux fabriquer maintenant et porter à ton niveau, une par emplacement, choisies selon ta classe (lunettes, fusils, bijoux, capes…). Les pièces dont tu connais la recette et qui font encore monter ta compétence passent en premier ; sinon, la note dit où trouver le schéma : le vendeur et sa zone, le monstre avec sa zone et son niveau, ou la quête. Les pièces que tu as déjà, ou les emplacements où tu portes déjà une pièce de même niveau ou plus, sont cachés.
- Te rappelle d'apprendre le rang suivant (Compagnon, Expert, Artisan) au bon moment, avec le niveau de personnage requis.
- Liste de courses intelligente de ta compétence actuelle jusqu'à 300. L'Ingénierie réutilise ses propres pièces (boulons, poudres d'explosion, tubes, armatures…) : la liste ne te fait pas acheter les pièces que la route te fait fabriquer. Quand la route utilise plus d'une pièce qu'elle n'en fabrique, elle t'indique combien en fabriquer en plus et ajoute leurs matériaux à la liste.
- Une barre de progression par matériau et un bouton pour masquer ce que tu as déjà.
- S'ouvre tout seul à côté de la fenêtre d'Ingénierie et se ferme avec elle. Tu peux le désactiver dans les réglages.
- Les noms des recettes et des objets viennent du jeu, dans la langue de ton client. L'interface est en français et en anglais.
- Survole une recette ou un matériau pour voir son infobulle.
- **Faveur marchande** : les 28 schémas vendus par les camps de l'Autorité commerciale d'Azeroth (Alliance) et des Transports logistiques Durotar (Horde) indiquent leur prix en Faveurs marchandes, la réputation demandée (Amical ou Honoré) et comment gagner la Faveur (remplir des Caisses égarées et les rapporter au camp).
- **Onglet Camp** : les objets de camp du métier (Robot vendeur de composants (maître, compétence 20), Robot réparateur (plan sur Sneed, Les Mortemines, compétence 140) et Établi d'anarchiste (plan sur Ezra Grimm, Stratholme, compétence 300 ; son Essence d'anarchie tombe aussi sur Ezra Grimm)), si tu connais chacun, et ses composants. En dessous, chaque réputation que demandent tes recettes : où tu en es, combien il te manque et comment la gagner (objets à rendre en boucle et combien, quêtes et zones). Les recettes vendues contre une réputation indiquent aussi combien il te manque.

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

## Noms en français

Sur un client français, les noms des vendeurs, des maîtres, des monstres, des quêtes et des coffres sont en français. Ils viennent de la base française de World of Warcraft Classic de pfQuest (github.com/shagu/pfQuest, licence MIT). Les noms que WoW Forever a ajoutés depuis Classic viennent des pages françaises WoW Forever de Wowhead.

## Polices

La fenêtre utilise Barlow Condensed et Russo One, sous licence SIL Open Font License (fichiers de licence dans Media/Fonts).
