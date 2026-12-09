-- Turkish (trTR): the guide forever/collectibles/pets/lil-timmy (forever/collectibles/pets/lil-timmy.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Lil Timmy
	-- {npc:8666} Lil Timmy · {npc:7386} White Kitten · {object:2098} Cathedral Square · {object:2096} Trade District · {object:2100} Old Town · {object:28027} Dwarven District
	["{npc:8666} sells the {npc:7386} (60s). He starts at {object:2098} and walks through the {object:2096}, {object:2100} and the {object:28027} before he vanishes near the square again; if he is not around, wait for him at {object:2098}. By beta reports he carries one kitten at a time: if he has none, someone just bought it. Each pet item teaches its companion when you use it; the goal stays ticked afterwards."] = "{npc:8666}, {npc:7386} satar (60 gümüş). {object:2098} meydanından yola çıkar, {object:2096}, {object:2100} ve {object:28027} semtlerinden geçer, sonra meydanın yakınında yeniden kaybolur; ortalarda yoksa onu {object:2098} meydanında bekle. Beta raporlarına göre aynı anda bir yavru kedi taşır: hiç yoksa biri az önce satın almıştır. Her evcil hayvan eşyasını kullandığında o evcil hayvanı öğrenirsin; hedef sonrasında işaretli kalır.",
	-- {item:8489} Cat Carrier (White Kitten)
	["{item:8489}, 60s"] = "{item:8489}, 60 gümüş",

	-- Step 2: Xaphod Bizznox
	-- {npc:7386} White Kitten · {npc:262471} Xaphod Bizznox · {area:2539} Malaka'jin · {zone:1442} Stonetalon Mountains · {zone:1413} Barrens
	["Horde players buy the {npc:7386} (60s) from {npc:262471}, a trader new in Forever, at {area:2539}, the Darkspear camp at the southern tip of {zone:1442}, on the way up from the {zone:1413}. He keeps one kitten at a time: if he has none, someone just bought it. Each pet item teaches its companion when you use it; the goal stays ticked afterwards."] = "Horde oyuncuları {npc:7386}'i (60 gümüş), {zone:1413} bölgesinden yukarı çıkan yol üzerinde, {zone:1442} bölgesinin güney ucundaki Darkspear kampı {area:2539}'de bulunan, Forever'a yeni eklenmiş tüccar {npc:262471}'tan satın alır. Aynı anda bir yavru kedi bulundurur: hiç yoksa biri az önce satın almıştır. Her evcil hayvan eşyasını kullandığında o evcil hayvanı öğrenirsin; hedef sonrasında işaretli kalır.",
}
