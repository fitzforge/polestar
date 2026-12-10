-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/paladin-charger (forever/collectibles/mounts/alliance/paladin-charger.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Paladin Charger"] = "Paladin Charger",
	["Your epic mount at 60, summoned at will: the faster step up from the Warhorse."] = "60. seviyede istediğin zaman çağırabildiğin Epic bineğin: Warhorse'tan sonraki daha hızlı basamak.",

	-- Step 1: Lord Grayson Shadowbreaker (Ironforge)
	-- {npc:5149} Brandur Ironhammer · {object:32362} Mystic Ward · {quest:7670} Lord Grayson Shadowbreaker · {zone:1453} Stormwind
	["At 60 {npc:5149} in the {object:32362} sends you to {quest:7670} in {zone:1453}'s Cathedral of Light."] = "60. seviyede {object:32362}'daki {npc:5149}, seni {zone:1453}'deki Cathedral of Light'ta bulunan {quest:7670}'a gönderir.",

	-- Step 2: Lord Grayson Shadowbreaker
	-- {spell:23214} Summon Charger · {area:2279} Stratholme · {area:2057} Scholomance · {item:14047} Runecloth · {item:8836} Arthas' Tears · {npc:6171} Duthorian Rall
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["The {spell:23214} chain is long: {area:2279}, Dire Maul West and {area:2057} with a group, 350 gold in donations, and materials worth several hundred more (6 Arcanite Bars, 40 {item:14047}, 10 {item:8836}, two diamonds). Start saving early. Lord Grayson stands in the Cathedral of Light, {npc:6171} nearby."] = "{spell:23214} zinciri uzun: grupla {area:2279}, Dire Maul West ve {area:2057}, 350 altın bağış ve birkaç yüz altın daha değerinde malzeme (6 Arcanite Bar, 40 {item:14047}, 10 {item:8836}, iki elmas). Erkenden biriktirmeye başla. Lord Grayson, Cathedral of Light'ta duruyor, {npc:6171} de yakınında.",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}, Cathedral of Light"] = "{npc:6171}, Cathedral of Light",

	-- Step 3: High Priest Rohan
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["{npc:11406}, the priest trainer, walks about the {object:32386} in {zone:1455}'s {object:32362}. He gives you his censer for a donation of 150 gold, taken at the hand-in. Keep the censer."] = "Priest eğitmeni {npc:11406}, {zone:1455}'un {object:32362} kısmındaki {object:32386}'de dolaşır. 150 altınlık bir bağış karşılığında sana buhurdanını verir; para teslimde alınır. Buhurdanı sakla.",
	-- {npc:11406} High Priest Rohan
	["{npc:11406}: 150 gold"] = "{npc:11406}: 150 altın",

	-- Step 4: Back to Lord Grayson
	["Back to Lord Grayson"] = "Lord Grayson'a dön",
	-- {item:18752} Exorcism Censer · {area:2627} Terrordale
	["Lord Grayson blesses the censer into the {item:18752} for {area:2627}."] = "Lord Grayson, {area:2627} için buhurdanı kutsayarak {item:18752}'e dönüştürür.",

	-- Step 5: Fly to Chillwind Camp
	-- {area:3197} Chillwind Camp
	["Fly to {area:3197}"] = "{area:3197}'e uç",
	-- {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {area:2627} Terrordale
	["Fly to {area:3197} in the {zone:1422} for the ride to {area:2627}."] = "",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 6: Terrordale
	-- {area:2627} Terrordale · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {area:2619} Thondroril River
	["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates: from {area:3197} in the {zone:1422}, ride north-east over the {area:2619}."] = "",

	-- Step 7: Exorcising Terrordale
	-- {object:179747} Terrordale Haunting Spirit · {item:18752} Exorcism Censer · {spell:7713} Wailing Dead · {spell:2878} Turn Undead
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	-- was: ["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates. Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) and use the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and use {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "{area:2627}, {zone:1423} bölgesinin en kuzeybatısında, {area:2279} kapılarının batısında. Yerdeki yeşil parlayan bir lekenin ({object:179747}; bazıları yıkık evlerin içinde) içinde dur ve {item:18752} eşyasını kullan: üç taneye kadar Terrordale Spirit (59-60. seviye) belirip saldırır. {spell:7713} tüm statlarını %30 düşürür: onlarla tek tek dövüş ve {spell:2878} kullan. Lekeler çabuk geri gelir; birkaç Paladin yan yana çalışabilir."
	["Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) and use the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and use {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "",
	-- {item:18752} Exorcism Censer
	["{item:18752}, inside a green patch"] = "{item:18752}, yeşil bir lekenin içinde",
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	["Terrordale Spirits x25"] = "Terrordale Spirit x25",

	-- Step 8: Lord Grayson Shadowbreaker
	["Lord Grayson takes the censer back."] = "Lord Grayson buhurdanı geri alır.",

	-- Step 9: Grimand Elmore
	-- {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {object:28027} Dwarven District · {item:18753} Arcanite Barding
	["{npc:1416} works in {zone:1453}'s {object:28027}. He forges the {item:18753} from your materials and 150 gold."] = "{npc:1416}, {zone:1453}'in {object:28027} kısmında çalışıyor. Getirdiğin malzemeler ve 150 altın karşılığında {item:18753} döver.",

	-- Step 10: Grimand Elmore's materials
	-- {npc:1416} Grimand Elmore
	["{npc:1416}'s materials"] = "{npc:1416}'un malzemeleri",
	-- {item:14047} Runecloth · {area:2255} Everlook · {area:2577} Dire Maul · {item:8836} Arthas' Tears · {skill:182} Herbalism · {area:3197} Chillwind Camp · {item:12360} Arcanite Bar · {item:12359} Thorium Bar · {item:12363} Arcane Crystal
	["{item:14047} drops from humanoids of level 50 and up ({area:2255}'s Bruisers, the Scarlet Crusade in the Plaguelands, the {area:2577} ogres). {item:8836} is a Plaguelands herb ({skill:182} 220), common around {area:3197}. An {item:12360} is an alchemist's transmute from a {item:12359} and an {item:12363}, once every two days per alchemist: ask a guild alchemist early, or buy the bars. The Auction House sells all three."] = "{item:14047}, 50. seviye ve üstü insansılardan düşer ({area:2255}'un Bruiser'ları, Plaguelands'deki Scarlet Crusade, {area:2577} ogre'ları). {item:8836} bir Plaguelands bitkisidir ({skill:182} 220), {area:3197} çevresinde yaygındır. {item:12360}, bir Alchemy ustasının bir {item:12359} ve bir {item:12363} kullanarak yaptığı bir transmute'tur; her Alchemy ustası iki günde bir yapabilir: loncandaki bir Alchemy ustasına erkenden sor ya da barları satın al. Auction House üçünü de satar.",
	-- {item:14047} Runecloth
	["{item:14047} x40"] = "{item:14047} x40",
	-- {item:8836} Arthas' Tears
	["{item:8836} x10"] = "{item:8836} x10",
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["Arcanite Bars x6: an alchemist, or the Trade District Auction House"] = "Arcanite Bar x6: bir Alchemy ustası ya da Trade District'teki Auction House",

	-- Step 11: Stratholme Holy Water
	-- {area:2279} Stratholme · {zone:1423} Eastern Plaguelands
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["{area:2279} is a dungeon for a group of five at 58-60, at the north end of the {zone:1423}. Stratholme Supply Crates along the streets of both halves hold the Holy Water, one to three each; they come back after three minutes. Some crates let out a swarm of plagued rats or maggots: be ready. The main gate (the Scarlet half) needs no key."] = "{area:2279}, {zone:1423} bölgesinin kuzey ucunda, 58-60. seviyede beş kişilik grup için bir zindan. İki yarının sokakları boyunca bulunan Stratholme Supply Crate'lerin her birinde bir ila üç Holy Water olur; üç dakika sonra geri gelirler. Bazı sandıklardan veba kapmış fare ya da kurtçuk sürüsü çıkar: hazırlıklı ol. Ana kapı (Scarlet yarısı) anahtar gerektirmez.",
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["Stratholme Supply Crates, inside"] = "Stratholme Supply Crate'ler, içeride",

	-- Step 12: Grimand Elmore
	-- {npc:1416} Grimand Elmore · {item:18753} Arcanite Barding
	["Bring the materials and 150 gold, taken at the hand-in. {npc:1416} walks to his forge and hands you the {item:18753}."] = "Malzemeleri ve 150 altını getir; para teslimde alınır. {npc:1416} ocağına yürür ve sana {item:18753} verir.",
	-- {npc:1416} Grimand Elmore
	["{npc:1416}: 150 gold"] = "{npc:1416}: 150 altın",

	-- Step 13: Lord Grayson Shadowbreaker
	["Lord Grayson keeps the barding for now: you get it back with the next quest."] = "Lord Grayson at zırhını şimdilik saklar: bir sonraki görevle geri alırsın.",
	-- {npc:928} Lord Grayson Shadowbreaker · {item:18753} Arcanite Barding
	["{npc:928}: the {item:18753}"] = "{npc:928}: {item:18753}",

	-- Step 14: Enriched Manna Biscuits
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits"] = "Enriched Manna Biscuits",
	-- {object:2160} The Argent Dawn · {object:92525} Argent Dawn · {npc:10857} Argent Quartermaster Lightspark · {area:3197} Chillwind Camp · {npc:11536} Quartermaster Miranda Breechlock · {area:2268} Light's Hope Chapel
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["{object:2160} quartermasters sell Enriched Manna Biscuits, five for 60 silver, once the {object:92525} is Friendly with you: {npc:10857} at {area:3197} or {npc:11536} at {area:2268}. Scourgestones and the Plaguelands quests raise the standing."] = "{object:92525} ile Friendly olduğunda {object:2160} levazımcıları Enriched Manna Biscuits satar, beş tanesi 60 gümüş: {area:3197}'teki {npc:10857} ya da {area:2268}'daki {npc:11536}. Scourgestone'lar ve Plaguelands görevleri itibarını yükseltir.",
	-- {npc:10857} Argent Quartermaster Lightspark · {area:3197} Chillwind Camp
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits: {npc:10857}, {area:3197}"] = "Enriched Manna Biscuits: {npc:10857}, {area:3197}",

	-- Step 15: Merideth Carlson
	-- {npc:2357} Merideth Carlson · {area:271} Southshore · {quest:7645} Manna-Enriched Horse Feed
	["{npc:2357} breeds horses in {area:271}'s stable. She makes the {quest:7645} from the 20 biscuits and 50 gold, taken at the hand-in."] = "{npc:2357}, {area:271}'un ahırında at yetiştiriyor. 20 bisküvi ve 50 altınla {quest:7645} hazırlar; para teslimde alınır.",

	-- Step 16: Dire Maul: Tendris Warpwood
	-- {area:2577} Dire Maul · {zone:1444} Feralas · {item:18249} Crescent Key · {npc:11489} Tendris Warpwood · {npc:11459} Ironbark Protector · {quest:7643} Ancient Equine Spirit · {item:18753} Arcanite Barding
	["{area:2577} lies in central {zone:1444}. From the gate at the foot of the ruins, walk up through the outer courtyards to the West wing's door at their north end; it needs a {item:18249} (from Pusillin in Dire Maul East) or a rogue's lockpicking. {npc:11489} (level 60 elite) stands at the far end of the West wing's first courtyard. Once attacked he calls every {npc:11459} still alive in the courtyard: kill them first. His death frees the {quest:7643}: talk to it to give it the horse feed and the {item:18753}, and it blesses the barding. A group of five at 60."] = "{area:2577}, {zone:1444} bölgesinin ortasında. Harabelerin dibindeki kapıdan dış avlular boyunca yukarı, kuzey uçlarındaki West kanadının kapısına yürü; kapı bir {item:18249} (Dire Maul East'teki Pusillin'den) ya da bir Rogue'un kilit açması gerektirir. {npc:11489} (60. seviye elit), West kanadının ilk avlusunun en ucunda duruyor. Saldırıya uğrayınca avluda hâlâ hayatta olan her {npc:11459}'ı çağırır: önce onları öldür. Ölümü {quest:7643}'i serbest bırakır: at yemini ve {item:18753} eşyasını vermek için onunla konuş, o da at zırhını kutsar. 60. seviyede beş kişilik bir grup.",
	["Dire Maul West's door"] = "Dire Maul West'in kapısı",
	-- {npc:11489} Tendris Warpwood
	["{npc:11489}, inside the West wing"] = "{npc:11489}, West kanadının içinde",

	-- Step 18: Two diamonds
	["Two diamonds"] = "İki elmas",
	-- {item:12800} Azerothian Diamond · {item:18335} Pristine Black Diamond · {npc:14695} Lord Blackwood
	["An {item:12800} comes from Thorium veins and obsidian, about one vein in a hundred; a {item:18335} drops rarely from elites of level 59 and up (Revanchion and {npc:14695} about one kill in nine and one in a hundred). The Auction House is the usual source of both."] = "{item:12800}, Thorium damarlarından ve obsidyenden çıkar, yaklaşık yüz damarda bir; {item:18335} ise 59. seviye ve üstü elitlerden nadiren düşer (Revanchion'dan yaklaşık dokuz öldürmede bir, {npc:14695}'dan yüzde bir). İkisinin de olağan kaynağı Auction House.",

	-- Step 19: Lord Grayson Shadowbreaker
	-- {item:18804} Lord Grayson's Satchel · {item:18746} Divination Scryer · {item:18792} Blessed Arcanite Barding
	["Lord Grayson hands you {item:18804}: open it for the {item:18746} and the {item:18792}. Keep both."] = "Lord Grayson sana {item:18804} verir: {item:18746} ve {item:18792} için onu aç. İkisini de sakla.",
	-- {item:18792} Blessed Arcanite Barding
	["{item:18792}, from the satchel"] = "{item:18792}, çantadan",

	-- Step 20: The Great Ossuary
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:13704} Skeleton Key · {object:179746} The Great Ossuary · {item:18746} Divination Scryer · {spell:1105} Seal of Wisdom · {npc:14516} Death Knight Darkreaver · {item:18749} Charger's Lost Soul · {item:18792} Blessed Arcanite Barding · {npc:14568} Darkreaver's Fallen Charger
	["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}; the door needs the {item:13704} (The Key to {area:2057}). Clear the {object:179746}, Rattlegore's room in the basement, then use the {item:18746} at its centre. Four waves of spirits come, each ending with an Aspect: players judge them with {spell:1105}, Justice, Righteousness and then Light, which stuns them. {npc:14516} (level 62 elite) comes after the last; he mind-controls players. Loot the {item:18749}, use it inside the Ossuary to redeem it, and give it and the {item:18792} to {npc:14568}. If the group wipes, the gates lock and the scryer is gone: abandon the quest and take it again from Lord Grayson for a new satchel. A group of five at 60. Again Into the {object:179746}, after the mount, lets you fight him again."] = "{area:2057}, {zone:1422} bölgesinin güneydoğusundaki ada kasabası {area:2298}'nun altında; kapı {item:13704} (The Key to {area:2057}) gerektirir. Bodrumdaki Rattlegore'un odası {object:179746}'yi temizle, sonra ortasında {item:18746} eşyasını kullan. Dört dalga ruh gelir, her biri bir Aspect ile biter: oyuncular onlara sırasıyla {spell:1105}, Justice, Righteousness ve Light mühürleriyle Judgement uygular; bu onları sersemletir. Sonuncusundan sonra {npc:14516} (62. seviye elit) gelir; oyuncuları zihin kontrolüne alır. {item:18749}'u topla, kurtarmak için Ossuary'nin içinde kullan, sonra onu ve {item:18792} eşyasını {npc:14568}'a ver. Grup ölürse kapılar kilitlenir ve scryer kaybolur: görevi iptal et ve yeni bir çanta için Lord Grayson'dan yeniden al. 60. seviyede beş kişilik bir grup. Binekten sonra Again Into the {object:179746} görevi onunla yeniden dövüşmeni sağlar.",
	-- {item:18749} Charger's Lost Soul · {object:179746} The Great Ossuary
	["{item:18749}, inside the {object:179746}"] = "{item:18749}, {object:179746} içinde",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates. Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) and use the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and use {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "{area:2627}, {zone:1423} bölgesinin en kuzeybatısında, {area:2279} kapılarının batısında. Yerdeki yeşil parlayan bir lekenin ({object:179747}; bazıları yıkık evlerin içinde) içinde dur ve {item:18752} eşyasını kullan: üç taneye kadar Terrordale Spirit (59-60. seviye) belirip saldırır. {spell:7713} tüm statlarını %30 düşürür: onlarla tek tek dövüş ve {spell:2878} kullan. Lekeler çabuk geri gelir; birkaç Paladin yan yana çalışabilir.",
}
