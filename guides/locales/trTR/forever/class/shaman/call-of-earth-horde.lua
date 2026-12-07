-- Turkish (trTR): the guide forever/class/shaman/call-of-earth-horde (forever/class/shaman/call-of-earth-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:1516} Call of Earth
	["{quest:1516} (Horde)"] = "{quest:1516} (Horde)",
	-- {item:5175} Earth Totem · {spell:8071} Stoneskin Totem
	["Your {item:5175}: without it no earth totem can be cast. {spell:8071} comes with it at level 4."] = "{item:5175} eşyan: o olmadan hiçbir toprak totemi dikilemez. {spell:8071} de 4. seviyede onunla birlikte gelir.",

	-- Step 1: Canaga Earthcaller
	-- {npc:5887} Canaga Earthcaller · {area:363} Valley of Trials
	["{npc:5887} stands just outside the Den, the cave in the middle of the {area:363}. The quest opens at level 4."] = "{npc:5887}, {area:363}'ın ortasındaki mağara olan Den'in hemen dışında durur. Görev 4. seviyede açılır.",

	-- Step 2: Felstalker Hooves
	["Felstalker Hooves"] = "Felstalker Hooves",
	-- {area:365} Burning Blade Coven · {npc:3102} Felstalker
	-- plural, as words: Felstalkers = {npc:3102} Felstalker · Vile Familiars = {npc:3101} Vile Familiar
	["Felstalkers (level 3-4) prowl the slope below the {area:365}, the cave in the north of the valley, and just inside its mouth among the Vile Familiars. Nearly every {npc:3102} drops a hoof (four kills in five); they respawn in a little over three minutes."] = "Felstalker'lar (seviye 3-4), vadinin kuzeyindeki mağara olan {area:365}'ın altındaki yamaçta ve ağzının hemen içinde, Vile Familiar'ların arasında dolaşır. Neredeyse her {npc:3102} bir toynak düşürür (beş öldürmede dört); üç dakikadan biraz fazla sürede yeniden doğarlar.",

	-- Step 3: Canaga Earthcaller
	-- {npc:5887} Canaga Earthcaller · {quest:1462} Earth Sapta
	["Back to {npc:5887} outside the Den. She hands you the {quest:1462}: do not drink it yet."] = "Den'in dışındaki {npc:5887}'a dön. Sana {quest:1462} verir: henüz içme.",

	-- Step 4: Lost the Earth Sapta?
	-- {quest:1463} Earth Sapta
	["Lost the {quest:1463}?"] = "{quest:1463}'yı mı kaybettin?",
	-- {quest:1463} Earth Sapta · {npc:5887} Canaga Earthcaller
	["Only if the {quest:1463} is gone from your bags (drunk away from the rock, or sold): {npc:5887} gives you another."] = "Yalnızca {quest:1463} çantandan gittiyse (kayadan uzakta içildiyse ya da satıldıysa): {npc:5887} sana bir tane daha verir.",
	-- {npc:5887} Canaga Earthcaller · {quest:1463} Earth Sapta
	["{npc:5887}: a new {quest:1463}"] = "{npc:5887}: yeni bir {quest:1463}",

	-- Step 5: Spirit Rock
	-- {area:639} Spirit Rock · {area:638} Hidden Path · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["{area:639} sits on a ledge in the hills just south of the Den. The {area:638} up starts at the foot of the hills south-west of the Den, between two idle peons; it climbs south-west into the hills, then bends back east to the rock. Stand right beside the stone and drink the {item:6635}: the {npc:5891} appears for a short while, so speak to it at once (walk almost under it if it does not answer). Coming back, you can drop down the ledge towards the Den instead of walking the path."] = "{area:639}, Den'in hemen güneyindeki tepelerde bir çıkıntının üzerindedir. Yukarı çıkan {area:638}, Den'in güneybatısında, tepelerin eteğinde, boş duran iki peon'un arasında başlar; güneybatıya, tepelere tırmanır, sonra doğuya kıvrılarak kayaya döner. Taşın hemen yanında dur ve {item:6635}'yı iç: {npc:5891} kısa bir süre için belirir, bu yüzden hemen onunla konuş (cevap vermezse neredeyse altına kadar yürü). Dönerken patikayı yürümek yerine çıkıntıdan Den'e doğru aşağı atlayabilirsin.",
	-- {item:6635} Earth Sapta · {area:639} Spirit Rock
	["{item:6635}, beside {area:639}"] = "{item:6635}, {area:639}'un yanında",
	-- {item:6656} Rough Quartz
	["it hands you the {item:6656}: keep it"] = "sana {item:6656} verir: sakla",

	-- Step 6: Canaga Earthcaller
	-- {item:6656} Rough Quartz · {npc:5887} Canaga Earthcaller · {item:5175} Earth Totem
	["Bring the {item:6656} back to {npc:5887} outside the Den. Keep the {item:5175} she gives you in your bags for good: every earth totem needs it."] = "{item:6656}'u Den'in dışındaki {npc:5887}'a geri götür. Verdiği {item:5175}'i kalıcı olarak çantanda tut: her toprak totemi onu gerektirir.",
	-- {npc:5887} Canaga Earthcaller · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5887}: {spell:8071} and your {item:5175}"] = "{npc:5887}: {spell:8071} ve {item:5175}'in",
	["the level 4 shaman spells"] = "4. seviye Shaman büyüleri",

	-- Step 7: Seer Ravenfeather
	-- {npc:5888} Seer Ravenfeather · {area:221} Camp Narache
	["{npc:5888} stands in {area:221}. She may show no quest mark over her head: speak to her anyway. The quest opens at level 4."] = "{npc:5888}, {area:221}'ta durur. Başının üstünde görev işareti görünmeyebilir: yine de onunla konuş. Görev 4. seviyede açılır.",

	-- Step 8: Ritual Salve
	-- {area:358} Brambleblade Ravine · {spell:403} Lightning Bolt
	-- plural, as words: Bristleback Shamans = {npc:2953} Bristleback Shaman
	["The Bristleback Shamans (level 3-4) stand among the quilboar huts of {area:358}, east of the camp, and throw the odd {spell:403}. Four kills in five drop a salve; they respawn in about four minutes."] = "Bristleback Shaman'lar (seviye 3-4), kampın doğusundaki {area:358}'in quilboar kulübeleri arasında durur ve arada bir {spell:403} atar. Beş öldürmeden dördünde bir merhem düşer; yaklaşık dört dakikada yeniden doğarlar.",

	-- Step 9: Seer Ravenfeather
	-- {area:221} Camp Narache · {quest:1462} Earth Sapta
	["Back to the Seer in {area:221}. She hands you the {quest:1462}: do not drink it yet."] = "{area:221}'taki Seer'e dön. Sana {quest:1462} verir: henüz içme.",

	-- Step 10: Lost the Earth Sapta?
	-- {quest:1462} Earth Sapta
	["Lost the {quest:1462}?"] = "{quest:1462}'yı mı kaybettin?",
	-- {quest:1462} Earth Sapta
	["Only if the {quest:1462} is gone from your bags: the Seer gives you another."] = "Yalnızca {quest:1462} çantandan gittiyse: Seer sana bir tane daha verir.",
	-- {npc:5888} Seer Ravenfeather · {quest:1462} Earth Sapta
	["{npc:5888}: a new {quest:1462}"] = "{npc:5888}: yeni bir {quest:1462}",

	-- Step 11: Kodo Rock
	-- {area:637} Kodo Rock · {npc:2991} Greatmother Hawkwind · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["{area:637} is a small pillar on a low mound due east of {npc:2991}'s well, east of the camp; it only shows from about fifteen yards away, and hostile boars graze around it. Stand beside it and drink the {item:6635}, then speak to the {npc:5891} before it fades (drink again if it does)."] = "{area:637}, kampın doğusunda, {npc:2991}'in kuyusunun tam doğusundaki alçak bir tümseğin üzerinde küçük bir sütundur; ancak yaklaşık on beş yardadan görünür ve çevresinde düşman yaban domuzları otlar. Yanında dur ve {item:6635}'yı iç, sonra {npc:5891} kaybolmadan onunla konuş (kaybolursa yeniden iç).",
	-- {item:6635} Earth Sapta · {area:637} Kodo Rock
	["{item:6635}, beside {area:637}"] = "{item:6635}, {area:637}'un yanında",

	-- Step 12: Seer Ravenfeather
	-- {item:6656} Rough Quartz · {item:5175} Earth Totem
	["Bring the {item:6656} back to the Seer. Keep the {item:5175} in your bags for good: every earth totem needs it."] = "{item:6656}'u Seer'e geri götür. {item:5175}'i kalıcı olarak çantanda tut: her toprak totemi onu gerektirir.",
	-- {npc:5888} Seer Ravenfeather · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5888}: {spell:8071} and your {item:5175}"] = "{npc:5888}: {spell:8071} ve {item:5175}'in",

	-- Step 13: Windshaper Boro
	-- {npc:251374} Windshaper Boro · {area:16635} Thendal Village
	["{npc:251374}, the shaman trainer, stands in {area:16635}. The quest opens at level 3."] = "Shaman eğitmeni {npc:251374}, {area:16635}'de durur. Görev 3. seviyede açılır.",

	-- Step 14: Signet of Akir
	-- {item:251924} Signet of Akir · {npc:252095} Hanaa Nightwind
	["Any Al'Aketh cultist can carry the {item:251924}: the Converts (level 2-3) around the standing stones just east of the village, or the Brutes and Neophytes (level 4) in the camp beyond {npc:252095}, south-west of the village. Keep killing until one drops it."] = "Herhangi bir Al'Aketh tarikatçısı {item:251924} taşıyabilir: köyün hemen doğusundaki dikili taşların çevresindeki Convert'ler (seviye 2-3) ya da köyün güneybatısında, {npc:252095}'in ötesindeki kamptaki Brute ve Neophyte'lar (seviye 4). Biri düşürene kadar öldürmeye devam et.",

	-- Step 15: Windshaper Boro
	-- {area:16635} Thendal Village · {quest:1462} Earth Sapta
	["Back to Boro in {area:16635}. He hands you the {quest:1462}: do not drink it yet."] = "{area:16635}'deki Boro'ya dön. Sana {quest:1462} verir: henüz içme.",

	-- Step 16: The Rise of Spirits
	-- {area:16988} Rise of Spirits
	["The {area:16988}"] = "{area:16988}",
	-- {area:16988} Rise of Spirits · {item:6635} Earth Sapta · {npc:251166} Minor Manifestation of Earth
	["The {area:16988} is the hilltop shrine north-east of Boro: the path up starts on the hill just above the clearing where the flies were. Drink the {item:6635} beside the shrine and speak to the {npc:251166} before it fades."] = "{area:16988}, Boro'nun kuzeydoğusundaki tepedeki tapınaktır: yukarı çıkan patika, sineklerin olduğu açıklığın hemen üstündeki tepede başlar. Tapınağın yanında {item:6635}'yı iç ve {npc:251166} kaybolmadan onunla konuş.",
	-- {item:6635} Earth Sapta
	["{item:6635}, beside the shrine"] = "{item:6635}, tapınağın yanında",

	-- Step 17: Windshaper Boro
	-- {item:6656} Rough Quartz · {item:5175} Earth Totem
	["Bring the {item:6656} back to Boro. Keep the {item:5175} in your bags for good: every earth totem needs it."] = "{item:6656}'u Boro'ya geri götür. {item:5175}'i kalıcı olarak çantanda tut: her toprak totemi onu gerektirir.",
	-- {npc:251374} Windshaper Boro · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:251374}: {spell:8071} and your {item:5175}"] = "{npc:251374}: {spell:8071} ve {item:5175}'in",
}
