-- Turkish (trTR): the guide forever/class/rogue/plundering-the-plunderers (forever/class/rogue/plundering-the-plunderers.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7676} Thistle Tea
	["Ten {item:7676}, the rogue energy drink, from the Horde lockpicking jobs at 16."] = "16. seviyedeki Horde kilit açma işlerinden on {item:7676} (Rogue enerji içeceği).",

	-- Step 1: To Orgrimmar!
	-- {npc:3170} Kaplak · {area:362} Razor Hill · {npc:3401} Shenthul · {zone:1454} Orgrimmar
	["At 16 {npc:3170}, the rogue trainer in {area:362}, sends you to {npc:3401} in {zone:1454}."] = "16. seviyede {area:362}'deki Rogue eğitmeni {npc:3170}, seni {zone:1454}'daki {npc:3401}'a gönderir.",

	-- Step 2: Find the Shattered Hand
	-- {npc:6467} Mennet Carkad · {object:36073} Rogues' Quarter · {npc:3401} Shenthul · {zone:1454} Orgrimmar · {quest:1998} Fenwick Thatros · {zone:1421} Silverpine Forest
	["At 16 {npc:6467} in the {object:36073} sends you to {npc:3401} in {zone:1454}. Take {quest:1998} from him too; it is done in {zone:1421} at the end of this guide."] = "16. seviyede {object:36073}'daki {npc:6467}, seni {zone:1454}'daki {npc:3401}'a gönderir. Ondan {quest:1998} görevini de al; bu rehberin sonunda {zone:1421}'ta yapılır.",

	-- Step 3: Shenthul and Zando'zan
	-- {npc:3401} Shenthul · {quest:2379} Zando'zan
	["{npc:3401} and {quest:2379}"] = "{npc:3401} ve {quest:2379}",
	-- {zone:1458} Undercity · {zone:1411} Durotar · {npc:3401} Shenthul · {quest:2379} Zando'zan · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {spell:1804} Pick Lock
	["Undead take the zeppelin from the towers outside the {zone:1458} to {zone:1411}. {npc:3401} and {quest:2379} stand in the {object:172960}, the canyon under the {object:172982}. Train {spell:1804} from {npc:3401} (or any rogue trainer) now if you lack it: this job is a lockpicking test."] = "Undead'ler {zone:1458}'nin dışındaki kulelerden zeplinle {zone:1411}'a gider. {npc:3401} ve {quest:2379}, {object:172982}'in altındaki kanyon olan {object:172960}'da durur. {spell:1804} sende yoksa şimdi {npc:3401}'dan (ya da herhangi bir Rogue eğitmeninden) öğren: bu iş bir kilit açma sınavıdır.",

	-- Step 4: Wrenix the Wretched
	-- {area:392} Ratchet · {zone:1413} Barrens · {npc:7161} Wrenix the Wretched · {item:7970} E.C.A.C. · {item:5060} Thieves' Tools · {spell:1804} Pick Lock
	["Fly or walk to {area:392} on the {zone:1413} coast. {npc:7161} stands in a small shed near the bank, up the hill to the left before the docks. His Gizmotronic Apparatus beside him hands out what the job needs: take an {item:7970} and {item:5060} ({spell:1804} does not work without the tools in your bags)."] = "{zone:1413} kıyısındaki {area:392}'e uç ya da yürü. {npc:7161}, rıhtımlardan önce soldaki tepenin yukarısında, bankanın yakınındaki küçük bir barakada durur. Yanındaki Gizmotronic Apparatus işin gerektirdiklerini verir: bir {item:7970} ve {item:5060} al (aletler çantanda olmadan {spell:1804} çalışmaz).",

	-- Step 5: Southsea Treasure
	-- {area:392} Ratchet · {object:123462} The Jewel of the Southsea · {npc:7168} Polly · {item:7970} E.C.A.C. · {item:7968} Southsea Treasure
	-- was: ["Follow the coast south from {area:392} to the first beached pirate ship, the Tide Razor, and climb aboard up its bow. On the middle deck the Buccaneer's Strongboxes come back fast: pick them until your Lockpicking is about 30 (a few are trapped with a frost nova or turn you into a rat; picking still works as a rat). Keep picking while they still give skill: the poisons job at 20 ends at a lockbox that needs about 75, and these boxes are the closest practice. Then go down to the bottom hold and pick the lock of {object:123462}: it is empty, but opening it calls a giant level 50 {npc:7168} into the next room. Stay stealthed, put the {item:7970} on your action bar, target {npc:7168} and use it: the parrot shrinks to level 18. Kill it for the {item:7968}."] = "Folge der Küste südlich von {area:392} bis zum ersten gestrandeten Piratenschiff, der Tide Razor, und klettere am Bug an Bord. Auf dem Mitteldeck kommen die Buccaneer's Strongboxes schnell wieder: Knacke sie, bis dein Schlossknacken bei etwa 30 liegt (einige sind mit einer Frostnova versehen oder verwandeln dich in eine Ratte; Knacken geht auch als Ratte). Knacke weiter, solange sie noch Fertigkeit bringen: Der Giftauftrag mit 20 endet an einer Schließkiste, die etwa 75 braucht, und diese Kisten sind die nächste Übungsmöglichkeit. Geh dann hinunter in den untersten Laderaum und knacke das Schloss von {object:123462}: Sie ist leer, aber ihr Öffnen ruft einen riesigen {npc:7168} der Stufe 50 in den nächsten Raum. Bleib getarnt, lege {item:7970} auf deine Aktionsleiste, wähle {npc:7168} als Ziel und benutze ihn: Der Papagei schrumpft auf Stufe 18. Töte ihn für {item:7968}."
	["Follow the coast south from {area:392} to the first beached pirate ship, the Tide Razor, and climb aboard up its bow. On the middle deck the Buccaneer's Strongboxes come back fast: pick them until your Lockpicking is about 30 (a few are trapped with a frost nova or turn you into a rat; picking still works as a rat). Keep picking while they still give skill: the poisons job at 20 ends at a lockbox that needs about 75, and these boxes are the closest practice. Then go down to the bottom hold and pick the lock of {object:123462}: it is empty, but opening it calls a giant level 50 {npc:7168} into the next room. The {item:7970}, used on {npc:7168} from stealth, shrinks the parrot to level 18, and it drops the {item:7968}."] = "{area:392}'den kıyı boyunca güneye, karaya oturmuş ilk korsan gemisi Tide Razor'a git ve pruvasından güverteye tırman. Orta güvertede Buccaneer's Strongbox'lar hızlı geri gelir: Lockpicking'in yaklaşık 30 olana kadar bunları aç (birkaçında frost nova tuzağı vardır ya da seni fareye çevirir; fareyken de kilit açabilirsin). Hâlâ beceri puanı verdikleri sürece açmaya devam et: 20. seviyedeki zehir işi yaklaşık 75 isteyen bir kilitli kutuyla biter ve en yakın alıştırma bu kutulardır. Sonra en alttaki ambara in ve {object:123462} kilidini aç: boştur, ama açmak yan odaya 50. seviye dev bir {npc:7168} çağırır. Gizlenmiş haldeyken {npc:7168} üzerinde kullanılan {item:7970} papağanı 18. seviyeye küçültür; papağan da {item:7968} düşürür.",
	-- {item:7968} Southsea Treasure · {npc:7168} Polly · {item:7970} E.C.A.C.
	["{item:7968}: {npc:7168}, after the {item:7970}"] = "{item:7968}: {item:7970}'den sonra {npc:7168}",

	-- Step 6: Back to Wrenix the Wretched
	-- {npc:7161} Wrenix the Wretched
	["Back to {npc:7161}"] = "{npc:7161}'e dön",
	-- {npc:7161} Wrenix the Wretched · {item:7676} Thistle Tea
	["{npc:7161}: ten {item:7676}"] = "{npc:7161}: on {item:7676}",

	-- Step 7: Fenwick Thatros
	-- {zone:1454} Orgrimmar · {zone:1458} Undercity · {quest:1998} Fenwick Thatros · {area:1338} Lordamere Lake · {area:228} Sepulcher
	["Take the zeppelin from {zone:1454} to the {zone:1458} and head south into Silverpine. {quest:1998} (level 16) stands alone on the old ferry dock on {area:1338}, north-east of the {area:228}. His Uppercut knocks you back, so do not fight him at the dock's edge. He always drops his head and is back 4 1/2 minutes after a death."] = "{zone:1454}'dan zeplinle {zone:1458}'ye git ve güneye, Silverpine'a ilerle. {quest:1998} (seviye 16), {area:228}'ın kuzeydoğusunda, {area:1338} üzerindeki eski feribot iskelesinde tek başına durur. Uppercut'ı seni geriye savurur, bu yüzden onunla iskelenin kenarında dövüşme. Kafasını her zaman düşürür ve öldükten 4,5 dakika sonra geri gelir.",

	-- Step 8: Mennet Carkad
	-- {item:5060} Thieves' Tools · {npc:6566} Estelle Gendry · {object:36073} Rogues' Quarter
	["If you have no {item:5060} left, ask {npc:6566}, the outfitter in the {object:36073}."] = "Hiç {item:5060} kalmadıysa {object:36073}'daki teçhizatçı {npc:6566}'ye sor.",

	-- Step 9: Ambermill
	-- {area:233} Ambermill · {object:103815} Ambermill Strongbox · {item:5060} Thieves' Tools
	["The Kirin Tor keep their reports in walled {area:233}, in south-east Silverpine. Facing the town hall, take the building on the right: the {object:103815} is in a corner room upstairs (any Lockpicking opens it; the {item:5060} must be in your bags). Three casters of level 19-20 guard that floor and see through stealth, one walking in and out of the strongbox room: time it or fight them one at a time."] = "Kirin Tor raporlarını Silverpine'ın güneydoğusundaki surlarla çevrili {area:233}'de saklar. Belediye binasına bakarken sağdaki binaya gir: {object:103815} üst kattaki bir köşe odasındadır (herhangi bir Lockpicking değeri açar; {item:5060} çantanda olmalı). O katı 19-20. seviye üç büyücü korur ve Stealth'i görür; biri kasa odasına girip çıkar: zamanlamayı ayarla ya da onlarla teker teker dövüş.",

	-- Step 10: Back to Mennet Carkad
	-- {npc:6467} Mennet Carkad
	["Back to {npc:6467}"] = "{npc:6467}'a dön",
}
