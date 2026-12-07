-- Turkish (trTR): the guide forever/class/mage/celestial-orb (forever/class/mage/celestial-orb.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7515} Celestial Orb
	["{item:7515} and Stave"] = "{item:7515} ve asa",
	["An off-hand orb or a staff for the late 30s, your pick."] = "30'lu seviyelerin sonu için bir off-hand küre ya da bir asa, seçim senin.",

	-- Step 1: Return to the Marsh (Stormwind)
	-- {npc:5497} Jennea Cannon · {zone:1453} Stormwind · {object:2101} Mage Quarter · {npc:6546} Tabetha · {zone:1455} Ironforge
	["{npc:5497} at the top of the Wizard's Sanctum, {zone:1453}'s {object:2101}, sends you back to {npc:6546}; Bink in {zone:1455} gives the same quest."] = "{zone:1453}'in {object:2101} semtindeki Wizard's Sanctum'un en üstünde bulunan {npc:5497} seni {npc:6546}'ya geri gönderir; {zone:1455}'daki Bink de aynı görevi verir.",

	-- Step 2: Return to the Marsh (Orgrimmar)
	-- {npc:5885} Deino · {zone:1454} Orgrimmar · {object:173161} Darkbriar Lodge · {npc:6546} Tabetha · {npc:4568} Anastasia Hartwell · {zone:1458} Undercity · {npc:3048} Ursyn Ghull · {zone:1456} Thunder Bluff
	["{npc:5885}, one of {zone:1454}'s mage trainers in {object:173161}, sends you back to {npc:6546}; {npc:4568} in the {zone:1458} and {npc:3048} in {zone:1456} give the same quest."] = "{zone:1454}'ın {object:173161} binasındaki Mage eğitmenlerinden {npc:5885} seni {npc:6546}'ya geri gönderir; {zone:1458}'deki {npc:4568} ve {zone:1456}'taki {npc:3048} de aynı görevi verir.",

	-- Step 3: Tabetha
	-- {npc:6546} Tabetha · {area:508} Stonemaul Ruins
	["{npc:6546}'s cottage is deep in the marsh west of Theramore, just north of the {area:508}; come in from the west road, the elites roam its east side."] = "{npc:6546}'nın kulübesi Theramore'un batısındaki bataklığın derinliklerinde, {area:508} harabelerinin hemen kuzeyindedir; batı yolundan gel, elitler kulübenin doğu tarafında dolaşır.",

	-- Step 4: The Infernal Orb
	-- {area:602} Mannoroc Coven · {zone:1443} Desolace · {area:2408} Shadowprey Village · {item:7291} Infernal Orb · {spell:686} Shadow Bolt · {zone:1412} Mulgore · {zone:1456} Thunder Bluff
	-- plural, as words: Burning Blade Summoners = {npc:4668} Burning Blade Summoner · Nether Maidens = {npc:4679} Nether Maiden
	["The Burning Blade Summoners (level 38-39, not elite) work the {area:602} in southern {zone:1443}, east of {area:2408}, and every one carries an {item:7291}. They cast {spell:686} from 40 yards, keep an imp at their side and run for help at low health; Nether Maidens patrol the pillared ruin beside them, so pull with care. Horde mages: one more summoner stands alone in western {zone:1412}, south-west of {zone:1456}."] = "Burning Blade Summoners (38-39. seviye, elit değil) {zone:1443} bölgesinin güneyinde, {area:2408} köyünün doğusundaki {area:602} çevresinde çalışır ve her biri bir {item:7291} taşır. 40 yard'dan {spell:686} atarlar, yanlarında bir imp tutarlar ve canları azalınca yardım çağırmaya kaçarlar; yanlarındaki sütunlu harabede Nether Maiden'lar devriye gezer, bu yüzden dikkatli çek. Horde Mage'leri: {zone:1456}'ın güneybatısında, {zone:1412} bölgesinin batısında tek başına duran bir summoner daha var.",

	-- Step 5: The Exorcism
	-- {npc:6546} Tabetha · {quest:1955} The Exorcism · {npc:6549} Demon of the Orb
	["Back at {npc:6546}'s. Hand in the orb now; {quest:1955} waits for level 40. Kill the critters around the cottage first: they join the fight. Accepting {quest:1955} starts a 3 minute timer, and {npc:6546} calls the {npc:6549} out in her garden: a level 40 elite that resists many spells, roots and slows. Grouping up is encouraged: a mage of 40 may need help or potions, at about 45 it is soloable. You can pull it from range from the dock. The timer keeps running after it dies, so hand the quest in straight away. If time runs out, abandon the quest and take it again; she calls the demon again."] = "{npc:6546}'nın evine dön. Küreyi şimdi teslim et; {quest:1955} görevi 40. seviyeyi bekliyor. Önce kulübenin çevresindeki küçük hayvanları öldür: savaşa katılırlar. {quest:1955} görevini kabul edince 3 dakikalık bir sayaç başlar ve {npc:6546} bahçesine {npc:6549}'u çağırır: birçok büyüye, köklemeye ve yavaşlatmaya direnen 40. seviye bir elit. Grup kurman önerilir: 40. seviye bir Mage'in yardıma ya da iksirlere ihtiyacı olabilir, yaklaşık 45. seviyede tek başına yapılabilir. İskeleden uzaktan çekebilirsin. Öldükten sonra da sayaç işlemeye devam eder, o yüzden görevi hemen teslim et. Süre dolarsa görevi iptal et ve yeniden al; iblisi tekrar çağırır.",
	-- {npc:6549} Demon of the Orb
	["{npc:6549} (elite, 40)"] = "{npc:6549} (elit, 40)",

	-- Step 6: Power in Uldaman
	-- {area:1517} Uldaman · {zone:1418} Badlands · {area:1898} Dustwind Gulch · {npc:7023} Obsidian Sentinel · {npc:7209} Obsidian Shard
	["{area:1517} is a dungeon in the northern {zone:1418}: a group of five, from level 40 here. Go in by the rear entrance, a cave in {area:1898} south-east of the main entrance (elite dragons fly nearby): the {npc:7023} (level 42 elite) stands just past the first door. At 80, 60, 40 and 20 percent it breaks off an {npc:7209}, an elite too; while a shard lives, both reflect targeted spells, so use area spells and your wand on them. A solo trick: step out through the nearby zone line each time a shard appears; the Sentinel heals but keeps shrinking. It always drops the power source, and takes 2 hours to come back."] = "{area:1517}, {zone:1418} bölgesinin kuzeyinde bir zindan: beş kişilik grup, burada 40. seviyeden itibaren. Arka girişten gir; bu, ana girişin güneydoğusunda, {area:1898} vadisindeki bir mağara (yakınlarda elit ejderhalar uçar): {npc:7023} (42. seviye elit) ilk kapının hemen ardında durur. Canı yüzde 80, 60, 40 ve 20'ye indiğinde kendinden bir {npc:7209} koparır; o da elittir. Bir shard hayattayken ikisi de hedefli büyüleri yansıtır, bu yüzden onlara alan büyüleri ve wand'ını kullan. Tek başına yapılabilecek bir hile: her shard çıktığında yakındaki bölge sınırından dışarı adım at; Sentinel iyileşir ama küçülmeye devam eder. Güç kaynağını her zaman düşürür ve geri gelmesi 2 saat sürer.",

	-- Step 7: Mana Surges
	-- {npc:6546} Tabetha · {quest:1957} Mana Surges · {spell:403} Lightning Bolt
	["Back to {npc:6546}. Accepting {quest:1957} opens a rift beside her cottage and starts a 10 minute timer: twelve {quest:1957} (level 40, Shock and {spell:403}) come out about four at a time. Attacking one does not pull the rest. Standing at the edge of the field draws them all; the tree south-west of it is out of their reach but in your spell range. Kill twelve and hand in before the timer runs out."] = "{npc:6546}'ya dön. {quest:1957} görevini kabul edince kulübesinin yanında bir yarık açılır ve 10 dakikalık bir sayaç başlar: on iki {quest:1957} (40. seviye, Shock ve {spell:403}) yaklaşık dörder dörder çıkar. Birine saldırmak diğerlerini çekmez. Alanın kenarında durursan hepsi üstüne gelir; alanın güneybatısındaki ağaç onların ulaşamayacağı ama senin büyü menzilinde kalan bir yer. On ikisini öldür ve sayaç dolmadan teslim et.",
	-- {quest:1958} Celestial Power · {item:7515} Celestial Orb · {item:9517} Celestial Stave
	["{quest:1958}: the {item:7515} (off-hand) or the {item:9517}"] = "{quest:1958}: {item:7515} (off-hand) ya da {item:9517}",

	-- Step 8: Tabetha's Task (optional)
	-- {quest:2861} Tabetha's Task
	["{quest:2861} (optional)"] = "{quest:2861} (isteğe bağlı)",
	-- {npc:6546} Tabetha · {npc:5497} Jennea Cannon · {npc:4568} Anastasia Hartwell · {npc:5885} Deino · {quest:2861} Tabetha's Task · {quest:2846} Tiara of the Deep · {npc:7795} Hydromancer Velratha · {area:978} Zul'Farrak · {zone:1446} Tanaris · {item:9527} Spellshifter Rod · {item:9531} Gemshale Pauldrons
	["At 40 the mage trainers who send you to {npc:6546} ({npc:5497}, Bink, {npc:4568}, {npc:5885}) also have {quest:2861}, a quest any class can do. {npc:6546} then wants the {quest:2846} from {npc:7795}, a level 46 elite naga in {area:978}, the troll dungeon in north-western {zone:1446}: a group of five, level 44-54. The reward window shows the {item:9527} and the {item:9531}."] = "40. seviyede seni {npc:6546}'ya gönderen Mage eğitmenleri ({npc:5497}, Bink, {npc:4568}, {npc:5885}) her sınıfın yapabileceği {quest:2861} görevini de verir. Ardından {npc:6546}, {zone:1446} bölgesinin kuzeybatısındaki troll zindanı {area:978}'ta bulunan 46. seviye elit naga {npc:7795}'dan {quest:2846} tacını ister: beş kişilik grup, 44-54. seviye. Ödül penceresinde {item:9527} ve {item:9531} görünüyor.",

	-- Step 9: Tiara of the Deep in Zul'Farrak
	-- {quest:2846} Tiara of the Deep · {area:978} Zul'Farrak
	["{quest:2846} in {area:978}"] = "{area:978} zindanında {quest:2846}",
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {npc:7795} Hydromancer Velratha
	["{area:978}, the troll dungeon in north-western {zone:1446}, needs a group of five; the guide waits for level 46. {npc:7795} is one of the bosses by the sacred pool, and the tiara always drops."] = "{zone:1446} bölgesinin kuzeybatısındaki troll zindanı {area:978} beş kişilik grup ister; rehber 46. seviyeyi bekler. {npc:7795} kutsal havuzun yanındaki boss'lardan biridir ve taç her zaman düşer.",
}
