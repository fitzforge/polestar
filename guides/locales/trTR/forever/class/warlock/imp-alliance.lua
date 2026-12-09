-- Turkish (trTR): the guide forever/class/warlock/imp-alliance (forever/class/warlock/imp-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Imp (Alliance)"] = "Imp (Alliance)",
	["Your first demon at level 1-4: the imp, from your start zone's warlock trainer."] = "1-4. seviyede ilk iblisin: başlangıç bölgendeki Warlock eğitmeninden imp.",

	-- Step 1: Drusilla La Salle (Humans)
	-- {npc:459} Drusilla La Salle
	["{npc:459} (Humans)"] = "{npc:459} (Human)",
	-- {item:9576} Tainted Letter · {npc:197} Marshal McBride · {npc:459} Drusilla La Salle · {area:24} Northshire Abbey
	["Your first letter ({item:9576}, from {npc:197} after Kobold Camp Cleanup) points you to {npc:459}, the warlock trainer in the little graveyard beside {area:24}. She asks for a book the Defias stole."] = "İlk mektubun ({item:9576}, Kobold Camp Cleanup'tan sonra {npc:197}'dan) seni {area:24}'nin yanındaki küçük mezarlıktaki Warlock eğitmeni {npc:459}'e yönlendirir. Defias'ın çaldığı bir kitabı ister.",

	-- Step 2: The Stolen Books
	-- {object:83763} Stolen Books
	["The {object:83763}"] = "{object:83763}",
	-- plural, as words: Defias Thugs = {npc:38} Defias Thug
	["The Defias tent stands in the vineyard east of the Abbey. The book is small: it lies on the ground just right of the tent's opening, beside a blue jug. Three Defias Thugs (level 3-4) guard the tent; pull them one at a time, or step inside the tent and click the book, where they cannot reach you. The book respawns three minutes after someone takes it."] = "Defias çadırı Abbey'nin doğusundaki bağda duruyor. Kitap küçük: çadırın girişinin hemen sağında, mavi bir testinin yanında yerde duruyor. Üç Defias Thug (3-4. seviye) çadırı korur; onları tek tek çek ya da çadırın içine girip kitaba tıkla, orada sana ulaşamazlar. Kitap biri aldıktan üç dakika sonra yeniden belirir.",
	-- {item:6785} Powers of the Void · {object:83763} Stolen Books
	["{item:6785}, from the {object:83763}"] = "{item:6785}, {object:83763}'tan",

	-- Step 3: Summon Imp
	-- {npc:459} Drusilla La Salle · {spell:688} Summon Imp
	["{npc:459} teaches you {spell:688} at the hand-in: summon it right away, it costs nothing and fights beside you."] = "Teslim ettiğinde {npc:459} sana {spell:688} öğretir: hemen çağır: hiçbir bedeli yok ve yanında savaşır.",

	-- Step 4: Alamar Grimm (Gnomes)
	-- {npc:460} Alamar Grimm
	["{npc:460} (Gnomes)"] = "{npc:460} (Gnome)",
	-- {item:9577} Tainted Memorandum · {npc:658} Sten Stoutarm · {npc:460} Alamar Grimm · {area:77} Anvilmar
	-- plural, as words: Feather Charms = {item:6753} Feather Charm
	["Your first letter ({item:9577}, from {npc:658} after Dwarven Outfitters) points you to {npc:460}, the warlock trainer upstairs inside {area:77}. He asks for three Feather Charms."] = "İlk mektubun ({item:9577}, Dwarven Outfitters'tan sonra {npc:658}'dan) seni {area:77}'ın içinde, üst kattaki Warlock eğitmeni {npc:460}'e yönlendirir. Senden üç Feather Charm ister.",

	-- Step 5: Feather Charms
	-- plural, as words: Feather Charms = {item:6753} Feather Charm
	["Feather Charms"] = "Feather Charms",
	-- {area:77} Anvilmar · {area:132} Coldridge Valley
	-- plural, as words: Frostmane Novices = {npc:946} Frostmane Novice
	["The Frostmane Novices (level 3-4) sit at the back of the troll cave south of {area:77}, near Grek'nir the Cold by the icy pool: take the left tunnel past the entrance. Four kills in five drop a charm, but only two or three novices spawn, so you may wait out their three-minute respawn. They throw frostbolts from range; the Troll Whelps at the cave mouth jump anyone who passes. With the charms, your hearthstone takes you straight back: a new character's is set to {area:132}."] = "Frostmane Novice'ler (3-4. seviye), {area:77}'ın güneyindeki troll mağarasının arka tarafında, buzlu havuzun yanında Grek'nir the Cold'un yakınında durur: girişi geçince soldaki tünele gir. Beş öldürmede dördü bir tılsım düşürür, ama yalnızca iki üç novice doğar, bu yüzden üç dakikalık yeniden doğmalarını beklemen gerekebilir. Uzaktan frostbolt atarlar; mağara ağzındaki Troll Whelp'ler önünden geçen herkese saldırır. Tılsımlar elindeyken Hearthstone seni doğrudan geri götürür: yeni bir karakterinki {area:132}'ye bağlıdır.",

	-- Step 6: Summon Imp
	-- {npc:460} Alamar Grimm · {spell:688} Summon Imp
	["{npc:460} teaches you {spell:688} at the hand-in: summon it right away, it costs nothing and fights beside you."] = "Teslim ettiğinde {npc:460} sana {spell:688} öğretir: hemen çağır: hiçbir bedeli yok ve yanında savaşır.",
}
