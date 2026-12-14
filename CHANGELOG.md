# Changelog

## 1.6.0

English:
- New: Auction House prices of the materials (idea from a player). Each missing material shows what it costs, with the total for the current step and for the whole shopping list.
- Prices come from your own Auction House searches, from Gold Rush when it is installed, or from Auctionator or TSM. The tooltip shows the price of one unit, its source and its age. Materials sold by a merchant are left out.
- New setting to hide the prices.
- Fix: some texts of the window could still stay empty at the first opening. The fonts are now redrawn each time the window opens.

Français :
- Nouveau : prix des composants à l'hôtel des ventes (idée d'un joueur). Chaque composant qui manque affiche son coût, avec le total pour l'étape en cours et pour toute la liste de courses.
- Les prix viennent de tes recherches à l'hôtel des ventes, de Gold Rush s'il est installé, ou d'Auctionator ou TSM. L'infobulle montre le prix d'une unité, sa source et son âge. Les composants vendus par un marchand sont laissés de côté.
- Nouveau réglage pour masquer les prix.
- Correction : certains textes de la fenêtre pouvaient encore rester vides à la première ouverture. Les polices sont maintenant redessinées à chaque ouverture de la fenêtre.

## 1.5.2

- Fix: some texts of the window still stayed empty the first time it opened after launching the game. The window now switches its texts to the game's font for an instant and back to its own font, which makes the game draw them (tested in game).
- Fix: the "Camp objects" and "Reputations" titles of the Camp tab now show.

## 1.5.1

- Fix: the first time you opened the window after logging in, some of its texts could stay empty until a /reload. The window's fonts now load as soon as you log in, and its texts are written again once the fonts are ready.

## 1.5.0

- New **Camp** tab: the camp objects of the profession, whether you know each one, where to learn it and its materials: Reagent Bot (trainer, skill 20), Repair Bot (blueprint from Sneed, The Deadmines, skill 140) and Anarchist's Workbench (blueprint from Ezra Grimm, Stratholme, skill 300; its Essence of Anarchy also drops from Ezra Grimm).
- Reputations in the Camp tab: every reputation your recipes ask for, your standing, how much you still need for the highest standing asked, and how to gain it (repeatable turn-ins with the items and how many, quests and zones).
- Recipes sold against a reputation now show how much reputation you still need, or "reached".
- The reputation each reputation recipe asks for (Timbermaw Hold, Argent Dawn, Thorium Brotherhood, Zandalar Tribe, Cenarion Circle, Nightclaw Druids, Earthen Ring, Kirin Tor, Barkskin Burrow) is now shown, from Wowhead's WoW Forever database.
- Shorter tab names (Step, Shopping) so the three tabs fit.

## 1.4.1

- Merchant's Favor help updated for the 8 December 2026 hotfixes: the new one-time camp quests "You're Hired!" (3 more crates: 25 Favor, 3000 reputation) and "Special Deliveries" (3 Craftsman's Writs: 30 Favor, 4000 reputation), and Craftsman's Writs, now one-time quests worth 175 / 225 / 300 reputation and up to 1g / 2g 50s / 6g (Journeyman / Expert / Artisan; Expert from level 20, Artisan from level 35).
- Schematic: Gyrofreeze Ice Reflector can be bought again from Xizzer Fizzbolt (Everlook, Winterspring) since the 8 December 2026 hotfixes, as the addon already showed.

## 1.4.0

- Merchant's Favor: the schematics sold by the Azeroth Commerce Authority and Durotar Supply and Logistics camps now show their price in Merchant's Favor and the reputation they need (Friendly or Honored), with how to earn the Favor.

## 1.3.4

- French client: the names WoW Forever added since Classic (vendors, trainers, monsters and quests) are now in French too, from Wowhead's French WoW Forever pages.

## 1.3.3

- French client: the names of vendors, trainers, monsters, quests and containers are now in French ("Blizrik Chevrotine", "Fantassin ragenclume"). Names WoW Forever added since Classic stay in English for now.

## 1.3.2

- The skill bar text now has a soft shadow instead of a thick outline: cleaner and still readable over the filled bar.
- The window now sits above the game's unit frames and other buttons, which no longer show through it.
- Shopping list: the "Hide ready" button is hidden while the profession isn't learned.

## 1.3.1

- Zone names no longer show the English name in brackets after the French one ("Gangrebois (Felwood)"), and Thunder Bluff is written in French on a French client.
- The skill bar text is outlined, so it stays readable over the filled part of the bar.
- Shorter source line at the bottom of the window, so it no longer runs into the border.
- Counts now read "3 / 20" in French, with no more "1 objets".

## 1.3.0

- New look, "Explosive Goblin": dark metal with a yellow border and hazard stripes, so the window can be recognised at a glance.
- New fonts: Russo One for titles and Barlow Condensed for text (SIL Open Font License, in Media\Fonts). If the game can't load them, it keeps its own font.

## 1.2.5

- Fix: closing the profession window no longer brings back a window it had hidden on another profession tab. Closing the profession window now closes the assistants with it, including one you had opened with the minimap button.

## 1.2.4

- Fix: a window opened with the minimap button no longer stays on screen when the profession window shows another profession, so the assistants no longer stack. It comes back on its own profession tab, and when the profession window closes.

## 1.2.3

- Fix: item names no longer stay on "Loading..." for items your character has never seen. The addon now also listens to the game's other item-data event and retries by itself for a few seconds.

## 1.2.2

- Fix: once you have moved the window, it now opens where you left it, also when it opens by itself with the profession window or when you switch profession tabs. `/enga reset` puts it back next to the profession window.

## 1.2.1

- Fix: when you switch profession with the tabs of the profession window, the window now follows: it opens for Engineering and closes for any other profession, so the assistants no longer stack on top of each other.
- Fix: the shopping list no longer says "Nothing left" when the profession is not learned yet.

## 1.2.0

- The window opens by itself next to the Engineering window and closes with it (checkbox in Options > AddOns to turn it off).
- New "Gear to craft and wear": up to three pieces you can craft and wear at your level, picked for your class (goggles, guns, trinkets, cloaks...).
- Where to get every schematic: vendor and zone (for your faction), monster with zone and level, quest, or container. Shown for the route and for the gear suggestions.
- Tools reminder checked against Wowhead: the Arclight Spanner is needed from 125, and no route recipe needs the Gyromatic Micro-Adjustor, so it is no longer asked for.
- The recipe icon now shows the crafted item (same fix as Leatherworking Assistant, where some recipes showed the WoW logo).

## 1.1.0

- Minimap button: left click opens or closes the window, right click opens the settings, drag it to move it around the minimap.
- New settings page in the game menu: Options > AddOns > Engineering Assistant, with a button to open the window and the list of commands.
- Option to hide the minimap button, and new command `/enga minimap`.

## 1.0.0

- First release for WoW Forever (interface 16001).
- Engineering route from 1 to 300, from Wowhead's leveling guide (November 2026).
- Current step, crafts left and materials with bag and bank counts.
- Recipe source (known, trainer or schematic vendor of your faction) and next rank reminder.
- Tools reminder: Blacksmith Hammer, Arclight Spanner, Gyromatic Micro-Adjustor.
- Smart shopping list that counts the parts the route makes and the extra ones to craft.
- English and French.

---

# Journal des modifications

## 1.3.2

- Le texte de la barre de compétence a maintenant une ombre légère au lieu d'un contour épais : plus net, toujours lisible sur la barre remplie.
- La fenêtre passe au-dessus des cadres de personnage du jeu et des autres boutons, qui ne s'affichent plus par-dessus.
- Liste de courses : le bouton « Masquer réunis » est caché tant que le métier n'est pas appris.

## 1.3.1

- Les noms de zone n'affichent plus le nom anglais entre parenthèses (« Gangrebois (Felwood) »), et Thunder Bluff s'écrit Les Pitons-du-Tonnerre sur un client français.
- Le texte de la barre de compétence est entouré d'un contour : il reste lisible sur la partie remplie de la barre.
- Ligne de source plus courte en bas de la fenêtre : elle ne déborde plus sur la bordure.
- Les compteurs s'écrivent « 3 / 20 » : plus de « 1 objets ».

## 1.3.0

- Nouvelle apparence, « Gobelin explosif » : métal sombre avec une bordure jaune et des rayures de danger, pour reconnaître la fenêtre au premier coup d'œil.
- Nouvelles polices : Russo One pour les titres et Barlow Condensed pour le texte (licence SIL Open Font License, dans Media\Fonts). Si le jeu ne peut pas les charger, il garde sa propre police.

## 1.2.5

- Correction : fermer la fenêtre de métier ne fait plus réapparaître une fenêtre qu'elle avait cachée sur l'onglet d'un autre métier. Fermer la fenêtre de métier ferme maintenant les assistants avec elle, même celui que tu avais ouvert avec le bouton de la minicarte.

## 1.2.4

- Correction : une fenêtre ouverte avec le bouton de la minicarte ne reste plus à l'écran quand la fenêtre de métier affiche un autre métier, les assistants ne s'empilent plus. Elle revient sur l'onglet de son métier, et quand la fenêtre de métier se ferme.

## 1.2.3

- Correction : les noms d'objets ne restent plus bloqués sur « Chargement... » pour les objets que ton personnage n'a jamais vus. L'addon écoute maintenant aussi l'autre événement du jeu qui annonce les données d'objet, et réessaie tout seul pendant quelques secondes.

## 1.2.2

- Correction : une fois que tu as déplacé la fenêtre, elle s'ouvre maintenant là où tu l'as laissée, aussi quand elle s'ouvre toute seule avec la fenêtre de métier ou quand tu changes d'onglet de métier. `/inge reset` la remet à côté de la fenêtre de métier.

## 1.2.1

- Correction : quand tu changes de métier avec les onglets de la fenêtre de métier, la fenêtre suit maintenant : elle s'ouvre pour l'Ingénierie et se ferme pour tout autre métier, les assistants ne s'empilent plus les uns sur les autres.
- Correction : la liste de courses n'affiche plus « Plus rien » quand le métier n'est pas encore appris.

## 1.2.0

- La fenêtre s'ouvre toute seule à côté de la fenêtre d'Ingénierie et se ferme avec elle (case dans Options > AddOns pour le désactiver).
- Nouveau « À fabriquer pour t'équiper » : jusqu'à trois pièces à fabriquer et porter à ton niveau, choisies selon ta classe (lunettes, fusils, bijoux, capes…).
- Où trouver chaque schéma : vendeur et zone (de ta faction), monstre avec sa zone et son niveau, quête ou coffre. Affiché pour la route et pour les pièces à fabriquer.
- Rappel des outils vérifié sur Wowhead : la Clé plate arc-lumière sert à partir de 125, et aucune recette de la route n'a besoin du Micro-ajusteur gyromatique, il n'est donc plus demandé.
- L'icône de la recette montre maintenant l'objet fabriqué (même correction que pour Assistant Travail du cuir, où certaines recettes affichaient le logo WoW).

## 1.1.0

- Bouton autour de la minicarte : clic gauche pour ouvrir ou fermer la fenêtre, clic droit pour les réglages, glisser pour le déplacer.
- Nouvelle page de réglages dans le menu du jeu : Options > AddOns > Assistant Ingénierie, avec un bouton pour ouvrir la fenêtre et la liste des commandes.
- Option pour cacher le bouton de la minicarte, et nouvelle commande `/inge minicarte`.

## 1.0.0

- Première version pour WoW Forever (interface 16001).
- Route d'Ingénierie de 1 à 300, tirée du guide de montée Wowhead (novembre 2026).
- Étape en cours, fabrications restantes et matériaux, avec ce que tu as dans tes sacs et à la banque.
- Source de la recette (déjà connue, maître ou vendeur du schéma de ta faction) et rappel du prochain rang.
- Rappel des outils : Marteau de forgeron, Clé plate arc-lumière, Micro-ajusteur gyromatique.
- Liste de courses intelligente qui tient compte des pièces fabriquées par la route et de celles à fabriquer en plus.
- Français et anglais.
