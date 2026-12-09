-- Turkish (trTR): the guide forever/class/shaman/call-of-earth-alliance (forever/class/shaman/call-of-earth-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94373} Call of Earth
	["{quest:94373} (Alliance)"] = "{quest:94373} (Alliance)",
	-- {item:5175} Earth Totem · {spell:8071} Stoneskin Totem
	["Your {item:5175}: without it no earth totem can be cast. {spell:8071} comes with it at level 4."] = "{item:5175} eşyan: o olmadan hiçbir toprak totemi dikilemez. {spell:8071} de 4. seviyede onunla birlikte gelir.",

	-- Step 1: Archaic Rune
	-- {quest:94373} Call of Earth · {quest:98581} Archaic Rune · {npc:658} Sten Stoutarm · {area:132} Coldridge Valley · {quest:179} Dwarven Outfitters · {npc:257446} Teo Hammerstorm · {area:77} Anvilmar
	["Teo's {quest:94373} needs the {quest:98581} handed in first: {npc:658}, where you entered {area:132}, gives it to Dwarf shamans after his {quest:179}. Bring it up the road to {npc:257446} inside {area:77}."] = "Teo'nun {quest:94373} görevi için önce {quest:98581} görevini teslim etmen gerekir: {area:132}'ye girdiğin yerdeki {npc:658}, {quest:179} görevinden sonra onu Dwarf Shaman'lara verir. Onu yolun yukarısına, {area:77}'ın içindeki {npc:257446}'a götür.",

	-- Step 2: Teo Hammerstorm
	-- {npc:257446} Teo Hammerstorm · {area:77} Anvilmar · {area:132} Coldridge Valley · {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {npc:258113} Ingrid Dunwald · {area:131} Kharanos · {quest:94373} Call of Earth
	["{npc:257446} trains shamans inside {area:77}, the hall at the south end of {area:132}. The quest opens at level 4. Never took it and now 10 or more? {npc:258098} in {zone:1455} or {npc:258113} in {area:131} gives you {quest:94373}, a pointer back to Teo: take it for the experience on the way."] = "{npc:257446}, {area:132}'nin güney ucundaki salon olan {area:77}'ın içinde Shaman'ları eğitir. Görev 4. seviyede açılır. Görevi hiç almadın ve artık 10. seviye ya da üstünde misin? {zone:1455}'daki {npc:258098} ya da {area:131}'taki {npc:258113} sana, seni Teo'ya geri yönlendiren {quest:94373} görevini verir: yol üstünde XP için al.",

	-- Step 3: Iceclaw Bear Pendants
	-- plural, as words: Iceclaw Bear Pendants = {item:264356} Iceclaw Bear Pendant
	["Iceclaw Bear Pendants"] = "Iceclaw Bear Pendants",
	-- {area:77} Anvilmar
	-- plural, as words: Frostmane Troll Whelps = {npc:706} Frostmane Troll Whelp · Frostmane Novices = {npc:946} Frostmane Novice · Frostbolts = {spell:116} Frostbolt
	["The Frostmane Troll Whelps (level 3-4) hold the snowy slopes west and south-west of {area:77}, and the Frostmane Novices (level 3-4, they throw Frostbolts from range) camp south of it. Both carry the pendants; they respawn in about three minutes."] = "Frostmane Troll Whelp'ler (3-4. seviye) {area:77}'ın batısındaki ve güneybatısındaki karlı yamaçları tutar, Frostmane Novice'ler (3-4. seviye, uzaktan Frostbolt atarlar) ise güneyinde kamp kurmuştur. İkisi de kolyeleri taşır; yaklaşık üç dakikada yeniden doğarlar.",

	-- Step 4: Teo Hammerstorm
	-- {area:77} Anvilmar · {item:6635} Earth Sapta
	["Back to Teo inside {area:77}. He hands you the {item:6635}: do not drink it yet."] = "{area:77}'ın içindeki Teo'ya dön. Sana {item:6635} verir: henüz içme.",

	-- Step 5: Lost the Earth Sapta?
	-- {quest:94472} Earth Sapta
	["Lost the {quest:94472}?"] = "{quest:94472} eşyasını mı kaybettin?",
	-- {quest:94472} Earth Sapta
	["Only if the {quest:94472} is gone from your bags (drunk away from the stone, or sold): Teo gives you another."] = "Yalnızca {quest:94472} çantanda yoksa (taştan uzakta içtiysen ya da sattıysan): Teo sana bir tane daha verir.",
	-- {npc:257446} Teo Hammerstorm · {quest:94472} Earth Sapta
	["{npc:257446}: a new {quest:94472}"] = "{npc:257446}: yeni bir {quest:94472}",

	-- Step 6: The Spirit Stone
	["The Spirit Stone"] = "Spirit Stone",
	-- {area:77} Anvilmar · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["The Spirit Stone stands on a snowy ridge north-west of {area:77}. The trail is easy to miss: it climbs the hill from the valley floor; at the small camp near the top turn left and the stone comes into view. Stand beside it, drink the {item:6635} and speak to the {npc:5891} before it fades."] = "Spirit Stone, {area:77}'ın kuzeybatısında karlı bir sırtta duruyor. Patikayı gözden kaçırmak kolay: vadi tabanından tepeye tırmanır; zirveye yakın küçük kampta sola dön, taş görünür. Yanında dur, {item:6635} iç ve kaybolmadan önce {npc:5891} ile konuş.",
	-- {item:6635} Earth Sapta
	["{item:6635}, beside the Spirit Stone"] = "{item:6635}, Spirit Stone'un yanında",
	-- {item:6656} Rough Quartz
	["it hands you the {item:6656}: keep it"] = "sana {item:6656} verir: sakla",

	-- Step 7: Teo Hammerstorm
	-- {item:6656} Rough Quartz · {area:77} Anvilmar · {item:5175} Earth Totem
	["Bring the {item:6656} back to Teo inside {area:77}. Keep the {item:5175} in your bags for good: every earth totem needs it."] = "{item:6656} eşyasını {area:77}'ın içindeki Teo'ya geri götür. {item:5175} eşyasını hep çantanda tut: her toprak totemi ona ihtiyaç duyar.",
	-- {npc:257446} Teo Hammerstorm · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:257446}: {spell:8071} and your {item:5175}"] = "{npc:257446}: {spell:8071} ve {item:5175} eşyan",
	["the level 4 shaman spells"] = "4. seviye Shaman büyüleri",
}
