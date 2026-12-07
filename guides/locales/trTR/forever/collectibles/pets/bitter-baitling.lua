-- Turkish (trTR): the guide forever/collectibles/pets/bitter-baitling (forever/collectibles/pets/bitter-baitling.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Riggle Bassbait
	-- {item:276275} Bitter Baitling · {item:274026} Extravagant Extravaganza Coin · {area:35} Booty Bay · {npc:15077} Riggle Bassbait · {quest:8193} Master Angler · {skill:356} Fishing
	["The {item:276275} costs one {item:274026}, the prize for winning the Stranglethorn Fishing Extravaganza. The contest runs on Sundays from 2 to 4 pm server time: be on the {area:35} docks by {npc:15077} when it starts. {quest:8193} is not a quest you take: {npc:15077} takes the fish straight from his window when you bring them. Bring your best {skill:356} skill and lures so no fish gets away, a mount and empty bags, and bind your hearthstone in {area:35}."] = "{item:276275}, Stranglethorn Fishing Extravaganza'yı kazanmanın ödülü olan bir {item:274026} karşılığında alınır. Yarışma pazar günleri sunucu saatiyle 14.00-16.00 arasında yapılır: başladığında {area:35} iskelesinde, {npc:15077}'in yanında ol. {quest:8193} alınan bir görev değildir: balıkları getirdiğinde {npc:15077} onları doğrudan kendi penceresinden alır. Hiçbir balık kaçmasın diye en iyi {skill:356} beceri seviyeni ve yemlerini getir, bir binek ve boş çantalar da yanında olsun; Hearthstone'unu {area:35}'e bağla.",

	-- Step 2: Schools of Tastyfish
	["Schools of Tastyfish"] = "Tastyfish sürüleri",
	-- {item:19807} Speckled Tastyfish · {area:35} Booty Bay
	["While the contest runs, schools of {item:19807} appear along the Stranglethorn coast, none inside {area:35}. Fish 40 {item:19807} from them; each school lasts only a few casts, so ride on to the next as soon as one is gone. The arrow takes you up the west coast north of {area:35}; more schools lie further north and just south of {area:35}."] = "Yarışma sürerken Stranglethorn kıyısı boyunca {item:19807} sürüleri belirir, {area:35} içinde hiç yoktur. Bunlardan 40 {item:19807} tut; her sürü yalnızca birkaç olta atışında tükenir, o yüzden biri biter bitmez bineğinle sonrakine geç. Ok seni {area:35}'in kuzeyinde, batı kıyısı boyunca yukarı götürür; daha kuzeyde ve {area:35}'in hemen güneyinde başka sürüler de vardır.",

	-- Step 3: Back to Riggle Bassbait
	-- {npc:15077} Riggle Bassbait
	["Back to {npc:15077}"] = "{npc:15077}'e dön",
	-- {npc:15077} Riggle Bassbait · {npc:15078} Jang
	["Hurry back and hand the 40 Tastyfish to {npc:15077}: the first players to do so win, and the winners get the coin with their prize. If you are too late to win, {npc:15078} still pays a little gold for every 5 Tastyfish."] = "Acele et ve 40 Tastyfish'i {npc:15077}'e teslim et: bunu ilk yapan oyuncular kazanır ve kazananlar ödülleriyle birlikte jetonu da alır. Kazanmak için geç kaldıysan {npc:15078} yine de her 5 Tastyfish için biraz altın öder.",
	-- {npc:15077} Riggle Bassbait
	["The winner's coin, from {npc:15077}"] = "Kazananın jetonu, {npc:15077}'ten",

	-- Step 4: Jang
	-- {npc:15078} Jang · {npc:15077} Riggle Bassbait · {area:35} Booty Bay · {item:276275} Bitter Baitling
	["{npc:15078}, {npc:15077}'s apprentice, stands beside him on the {area:35} docks and trades the {item:276275} for the coin."] = "{npc:15077}'in çırağı {npc:15078}, {area:35} iskelesinde onun yanında durur ve jeton karşılığında {item:276275} verir.",
}
