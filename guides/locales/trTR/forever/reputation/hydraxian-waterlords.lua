-- Turkish (trTR): the guide forever/reputation/hydraxian-waterlords (forever/reputation/hydraxian-waterlords.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Hydraxian Waterlords Reputation"] = "Hydraxian Waterlords itibarı",
	-- {item:22754} Eternal Quintessence · {area:2717} Molten Core
	["The reputation kills to Honored, and the reusable {item:22754} at Revered once the {area:2717} opens."] = "Honored'a kadar itibar veren öldürmeler ve {area:2717} açıldığında Revered'de tekrar kullanılabilen {item:22754}.",

	-- Step 1: Elementals to Honored
	["Elementals to Honored"] = "Honored'a kadar elementaller",
	-- {npc:13278} Duke Hydraxis · {area:2717} Molten Core · {npc:11744} Dust Stormer · {npc:11746} Desert Rumbler · {area:2740} Crystal Vale · {zone:1451} Silithus · {npc:7032} Greater Obsidian Elemental · {zone:1428} Burning Steppes · {npc:14478} Huricanian · {npc:9017} Lord Incendius · {object:174825} Black Anvil · {area:1584} Blackrock Depths
	["Everyone starts Neutral with the Waterlords, and their reputation comes from killing the servants of fire, air and earth. {npc:13278}'s quests aren't offered on Forever yet: they come back when the {area:2717} opens. The numbers in this guide leave out the Legacy perk Diplomat, which adds up to 10%.\nNeutral to Honored is 9,000 reputation. It comes from the elementals: 5 per {npc:11744} or {npc:11746}, which drift around the {area:2740} in the north-west of {zone:1451}, or {npc:7032} (the {zone:1428}), about 1,800 kills from Neutral. They stop at 5,999 of 6,000 Friendly, one point short, so the last point needs a kill that still counts there: {npc:14478}, a rare air elemental in the {area:2740} (25), or {npc:9017} at the {object:174825} in {area:1584} (15, a five-player dungeon). Those two keep paying through Honored as well."] = "Herkes Waterlords ile Neutral başlar ve itibarları ateş, hava ve toprak hizmetkârlarını öldürmekten gelir. {npc:13278}'in görevleri Forever'da henüz sunulmuyor: {area:2717} açıldığında geri gelir. Bu rehberdeki sayılar, %10'a kadar ekleyen Legacy avantajı Diplomat'ı hesaba katmaz.\nNeutral'dan Honored'a 9.000 itibar. Bu itibar elementallerden gelir: {zone:1451}'un kuzeybatısındaki {area:2740} çevresinde süzülen her {npc:11744} ya da {npc:11746} veya {npc:7032} ({zone:1428}) için 5; Neutral'dan yaklaşık 1.800 öldürme. Friendly'de 6.000'in 5.999'unda, bir puan eksikle dururlar; bu yüzden son puan için orada hâlâ sayılan bir öldürme gerekir: {area:2740}'deki nadir hava elementali {npc:14478} (25) ya da {area:1584}'teki {object:174825}'in başında {npc:9017} (15, beş kişilik bir zindan). Bu ikisi Honored boyunca da itibar vermeye devam eder.",
	-- {npc:14478} Huricanian
	["{npc:14478}, rare, 25"] = "{npc:14478}, nadir, 25",
	-- {npc:9017} Lord Incendius · {area:1584} Blackrock Depths
	["{npc:9017}, {area:1584}: 15, group up"] = "{npc:9017}, {area:1584}: 15, grup kur",

	-- Step 2: Pyroguard Emberseer
	-- {npc:9816} Pyroguard Emberseer · {area:254} Blackrock Mountain · {item:12344} Seal of Ascension
	["{npc:9816} is a boss in Upper Blackrock Spire, inside {area:254}: a group of up to ten, and someone needs the {item:12344} to open the door. He pays 50 reputation per kill up to 11,999 of 12,000 Honored."] = "{npc:9816}, {area:254} içindeki Upper Blackrock Spire'da bir boss: en fazla on kişilik grup ve kapıyı açmak için birinde {item:12344} olması gerekir. Honored'da 12.000'in 11.999'una kadar öldürme başına 50 itibar verir.",
	-- {npc:9816} Pyroguard Emberseer
	["{npc:9816}: raid of ten"] = "{npc:9816}: on kişilik raid",

	-- Step 3: Molten Core to Revered
	-- {area:2717} Molten Core
	["{area:2717} to Revered"] = "Revered'e kadar {area:2717}",
	-- {npc:227939} The Molten Core · {npc:11988} Golemagg the Incinerator · {npc:11502} Ragnaros · {npc:9017} Lord Incendius · {npc:9816} Pyroguard Emberseer
	-- plural, as words: Firewalkers = {npc:11666} Firewalker · Flameguards = {npc:11667} Flameguard · Lava Elementals = {npc:12076} Lava Elemental · Lava Reavers = {npc:12100} Lava Reaver · Molten Destroyers = {npc:11659} Molten Destroyer · Lava Surgers = {npc:12101} Lava Surger · Molten Giants = {npc:11658} Molten Giant · Ancient Core Hounds = {npc:11673} Ancient Core Hound
	["{npc:227939} is a raid of 40 and not open on Forever yet. Once it is: every elemental there pays, Firewalkers, Flameguards, Lava Elementals, Lava Reavers and Molten Destroyers 40, Firelords, Lava Surgers, Molten Giants and Ancient Core Hounds 20, up to 11,999 of 12,000 Honored; about 3,360 for a full clear of the trash.\nHonored to Revered is 12,000 reputation. The trash still counts, so a full clear pays about 3,360 plus 700 from the seven bosses, 150 from {npc:11988} and 200 from {npc:11502}: about three clears. {npc:9017} (15) and {npc:9816} (50) count too while you are Honored. The trash stops at 11,999 of 12,000 Honored; the bosses carry you over."] = "{npc:227939} 40 kişilik bir raid ve Forever'da henüz açık değil. Açıldığında oradaki her elemental itibar verir: Firewalker, Flameguard, Lava Elemental, Lava Reaver ve Molten Destroyer'lar 40, Firelord, Lava Surger, Molten Giant ve Ancient Core Hound'lar 20, Honored'da 12.000'in 11.999'una kadar; trash'in (sıradan düşmanlar) tam temizliği yaklaşık 3.360.\nHonored'dan Revered'e 12.000 itibar. Trash hâlâ sayılır, yani tam temizlik yaklaşık 3.360 artı yedi boss'tan 700, {npc:11988}'dan 150 ve {npc:11502}'tan 200 verir: yaklaşık üç temizlik. Honored iken {npc:9017} (15) ve {npc:9816} (50) da sayılır. Trash Honored'da 12.000'in 11.999'unda durur; boss'lar seni öteye taşır.",
	-- {npc:12118} Lucifron
	["{npc:12118} and the other bosses, 100: they carry you past 11,999"] = "{npc:12118} ve diğer boss'lar, 100: seni 11.999'un ötesine taşırlar",

	-- Step 4: The Eternal Quintessence
	-- {item:22754} Eternal Quintessence
	["The {item:22754}"] = "{item:22754}",
	-- {npc:13278} Duke Hydraxis · {zone:1447} Azshara · {item:22754} Eternal Quintessence · {area:2717} Molten Core · {npc:12018} Majordomo Executus · {npc:11502} Ragnaros
	["{npc:13278} stands on a small island off the east coast of {zone:1447}; swim out to him. At Revered he gives you the {item:22754}: pour it on a rune in the {area:2717} to douse it. It is not used up, so you never come back for another. With every rune doused, {npc:12018} comes out, and after him {npc:11502}."] = "{npc:13278}, {zone:1447}'nın doğu kıyısının açığındaki küçük bir adada durur; ona yüzerek git. Revered'de sana {item:22754}'i verir: {area:2717}'daki bir rünü söndürmek için üzerine dök. Tükenmez, yani bir tane daha almak için asla geri gelmezsin. Bütün rünler söndürülünce {npc:12018} ortaya çıkar, ondan sonra da {npc:11502}.",
	-- {item:22754} Eternal Quintessence
	["{item:22754}, ask the Duke"] = "{item:22754}, Duke'tan iste",

	-- Step 5: Molten Core to Exalted
	-- {area:2717} Molten Core
	["{area:2717} to Exalted"] = "Exalted'a kadar {area:2717}",
	-- {npc:11988} Golemagg the Incinerator · {npc:11502} Ragnaros
	["Revered to Exalted is 21,000 reputation. The trash has stopped, but all nine bosses still pay while you are Revered: 100 each from the seven, 150 from {npc:11988} and 200 from {npc:11502}, 1,050 a clear: about 20 clears. The seven stop at 20,999 of 21,000 Revered, so the last point comes from {npc:11988} or {npc:11502}, and from Exalted on only those two pay."] = "Revered'den Exalted'a 21.000 itibar. Trash artık sayılmaz, ama Revered iken dokuz boss'un hepsi hâlâ itibar verir: yedisinden tanesi 100, {npc:11988}'dan 150 ve {npc:11502}'tan 200; temizlik başına 1.050: yaklaşık 20 temizlik. Yedisi Revered'de 21.000'in 20.999'unda durur, bu yüzden son puan {npc:11988}'dan ya da {npc:11502}'tan gelir ve Exalted'dan itibaren yalnızca bu ikisi itibar verir.",
}
