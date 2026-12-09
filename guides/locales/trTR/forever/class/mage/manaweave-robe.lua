-- Turkish (trTR): the guide forever/class/mage/manaweave-robe (forever/class/mage/manaweave-robe.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1453} Stormwind · {zone:1432} Loch Modan
	["A robe at 15 for Alliance mages, from {zone:1453} and {zone:1432}."] = "{zone:1453} ve {zone:1432} bölgelerinden, Alliance Mage'leri için 15. seviyede bir cübbe.",

	-- Step 1: Zaldimar Wefhellt (Goldshire)
	-- {npc:328} Zaldimar Wefhellt · {area:87} Goldshire
	["{npc:328} is the {area:87} mage trainer, upstairs in the Lion's Pride Inn."] = "{npc:328}, {area:87} kasabasının Mage eğitmeni; Lion's Pride Inn'in üst katında.",

	-- Step 2: Dink (Ironforge)
	-- {npc:7312} Dink · {zone:1455} Ironforge · {object:32362} Mystic Ward · {area:2257} Deeprun Tram · {object:171524} Tinker Town · {zone:1453} Stormwind
	["{npc:7312} teaches mages in {zone:1455}'s {object:32362}. Take the {area:2257} from {object:171524} to {zone:1453} afterwards."] = "{npc:7312}, {zone:1455} şehrinin {object:32362} bölümünde Mage'leri eğitir. Sonrasında {object:171524} semtinden {area:2257} ile {zone:1453} şehrine git.",

	-- Step 3: Jennea Cannon
	-- {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {item:7247} Chest of Containment Coffers · {item:7308} Cantation of Manifestation
	["{npc:5497} stands at the top of the Wizard's Sanctum, the violet tower of the {object:2101}: climb the spiral ramp and take the portal near the top. The {item:7247} and the {item:7308} lie on the table behind her (both come back 5 minutes after someone takes them). You hand both in at the end, so keep them."] = "{npc:5497}, {object:2101} semtinin mor kulesi Wizard's Sanctum'un tepesinde durur: spiral rampaya tırman ve tepeye yakın portalı kullan. {item:7247} ve {item:7308} onun arkasındaki masada duruyor (ikisi de biri aldıktan 5 dakika sonra geri gelir). İkisini de sonda teslim edeceksin, o yüzden sakla.",

	-- Step 4: The Blue Recluse
	-- {object:2169} The Blue Recluse · {object:2101} Mage Quarter · {item:7308} Cantation of Manifestation · {spell:122} Frost Nova · {item:7247} Chest of Containment Coffers · {item:7292} Filled Containment Coffer
	-- plural, as words: Rift Spawns = {npc:6492} Rift Spawn
	["{object:2169} is the tavern in the {object:2101}. Read the {item:7308} inside to make the invisible Rift Spawns (level 16-17) show: in the basement it brings out one, on the balcony or in the kitchen two, in the main room or by the door three, so read it downstairs. They hit hard and break out of {spell:122} fast. Beat one down: it does not die but sits stunned with a spiral over its head; use the {item:7247} on it while it is stunned, then click the {item:7292} it leaves on the floor (clicking before it appears wastes a charge). You need three, and the cantation works only once every 5 minutes (logging out does not reset it), so plan on three rounds."] = "{object:2169}, {object:2101} semtindeki tavernadır. Görünmez Rift Spawn'ları (16-17. seviye) ortaya çıkarmak için içeride {item:7308}'u oku: bodrumda bir tane, balkonda ya da mutfakta iki, ana salonda ya da kapının yanında üç tane çıkarır, bu yüzden aşağıda oku. Sert vururlar ve {spell:122} etkisinden çabuk kurtulurlar. Birini döverek indir: ölmez, başının üstünde bir spiralle sersemlemiş halde oturur; sersemken üzerinde {item:7247} kullan, sonra yerde bıraktığı {item:7292} eşyasına tıkla (o görünmeden tıklamak bir şarjı boşa harcar). Üç tane gerekiyor ve büyü metni yalnızca 5 dakikada bir çalışır (oyundan çıkmak süreyi sıfırlamaz), bu yüzden üç tur planla.",
	-- {npc:6492} Rift Spawn
	["{npc:6492}, down to the stun"] = "{npc:6492}, sersemleyene kadar vur",
	-- {item:7247} Chest of Containment Coffers · {npc:6492} Rift Spawn
	["{item:7247}, on the stunned {npc:6492}"] = "{item:7247}, sersemlemiş {npc:6492} üzerinde",

	-- Step 5: Back to Jennea Cannon
	-- {npc:5497} Jennea Cannon
	["Back to {npc:5497}"] = "{npc:5497} yanına dön",

	-- Step 6: Linen Cloth
	-- {item:2589} Linen Cloth · {area:149} Silver Stream Mine · {object:2096} Trade District
	["Any humanoid drops {item:2589}, and the Tunnel Rats in the {area:149} drop it while you gather the gems; the Auction House in the {object:2096} sells it. You hand in ten."] = "Her insansı yaratık {item:2589} düşürür, {area:149} madenindeki Tunnel Rat'lar da sen mücevherleri toplarken düşürür; {object:2096} semtindeki Auction House da satar. On tane teslim edeceksin.",
	-- {item:2589} Linen Cloth
	["{item:2589}: humanoids, or the Auction House"] = "{item:2589}: insansı yaratıklar ya da Auction House",

	-- Step 7: The Silver Stream Mine
	-- {area:149} Silver Stream Mine
	["The {area:149}"] = "{area:149}",
	-- {area:2257} Deeprun Tram · {zone:1455} Ironforge · {zone:1432} Loch Modan · {area:149} Silver Stream Mine · {area:144} Thelsamar · {object:271} Miners' League Crates
	["Take the {area:2257} to {zone:1455}, then the road east through the South Gate tunnel into {zone:1432}. The {area:149} is at the north end of the loch, north of {area:144}; Tunnel Rat kobolds hold it. The gems come only from the tall stacked {object:271} (the cursor shows a cog over them; single boxes hold nothing): every crate gives one, there are fourteen and they come back after 3 to 5 minutes. You may have to go as deep as the end chamber for six. The same crates serve the dwarves' Filthy Paws quest."] = "{area:2257} ile {zone:1455} şehrine git, sonra South Gate tünelinden doğuya giden yolu izleyip {zone:1432} bölgesine geç. {area:149} madeni gölün kuzey ucunda, {area:144} köyünün kuzeyinde; Tunnel Rat kobold'ları burayı tutar. Mücevherler yalnızca uzun, üst üste yığılmış {object:271} sandıklarından çıkar (imleç üzerlerinde bir dişli gösterir; tek kutularda bir şey yok): her sandık bir tane verir, on dört tane var ve 3 ila 5 dakika sonra geri gelirler. Altı tane için en dipteki odaya kadar inmen gerekebilir. Aynı sandıklar Dwarf'ların Filthy Paws görevine de yarar.",

	-- Step 8: Wynne Larson
	-- {zone:1453} Stormwind · {npc:1309} Wynne Larson · {object:23296} Larson Clothiers · {object:2101} Mage Quarter
	["Back to {zone:1453} by the tram. {npc:1309} works at {object:23296} in the {object:2101}."] = "Tramla {zone:1453} şehrine dön. {npc:1309}, {object:2101} semtindeki {object:23296} dükkânında çalışır.",
}
