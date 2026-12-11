-- Turkish (trTR): the guide forever/class/mage/polymorph-pig (forever/class/mage/polymorph-pig.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:118} Polymorph
	["A new look for {spell:118}: it turns the target into a pig rather than a sheep."] = "{spell:118} için yeni bir görünüm: hedefi koyun yerine domuza çevirir.",

	-- Step 1: Xylem's tower
	["Xylem's tower"] = "Xylem'in kulesi",
	-- {area:3137} Talrendis Point · {area:1237} Valormok · {npc:8395} Sanath Lim-yo · {npc:8379} Archmage Xylem · {zone:1447} Azshara · {area:1221} Ruins of Eldarath
	["Fly to {area:3137} (Alliance) or {area:1237} (Horde). {npc:8395} camps below {npc:8379}'s tower, a short way east of {area:1237}: from the fork of {zone:1447}'s main road at the {area:1221}, head straight north to the cliffs. Dismount, and he teleports you up; a trail climbs to the Archmage at the top of the tower."] = "{area:3137}'e (Alliance) ya da {area:1237}'a (Horde) uç. {npc:8395}, {area:1237}'un biraz doğusunda, {npc:8379}'in kulesinin altında kamp kurmuştur: {zone:1447}'nın ana yolunun {area:1221} harabelerindeki çatalından dümdüz kuzeye, uçurumlara git. Bineğinden in, o da seni yukarı ışınlar; bir patika kulenin tepesindeki Archmage'e çıkar.",

	-- Step 2: Scalebeard
	-- {quest:90789} Scalebeard · {item:23250} Prismatic Shell
	["{quest:90789} (level 55) drops the {item:23250}; the arrow leads to where it spawns."] = "",

	-- Step 3: Archmage Xylem
	-- {npc:8395} Sanath Lim-yo
	["Back to {npc:8395} and up to the tower. Xylem hands the shell back with the next quest: keep it in your bags."] = "{npc:8395}'ya dön ve kuleye çık. Xylem bir sonraki görevle birlikte kabuğu sana geri verir: çantanda tut.",

	-- Step 4: Polymorph Clones
	-- plural, as words: Polymorph Clones = {npc:16479} Polymorph Clone
	["Polymorph Clones"] = "Polymorph Clones",
	-- {area:1221} Ruins of Eldarath · {spell:118} Polymorph · {spell:122} Frost Nova · {spell:1449} Arcane Explosion
	-- plural, as words: Polymorph Clones = {npc:16479} Polymorph Clone
	["Back to the {area:1221}, full of Spitelash naga. Cast your sheep {spell:118} (the turtle one does nothing) on a naga and wait a few seconds: it splits into two to six Polymorph Clones of about 150 health that run off fast. Stand next to the sheep and hit them the moment they appear with {spell:122} and {spell:1449}. Fifty clones are needed, so it takes a while; not in a raid group."] = "Spitelash nagalarıyla dolu {area:1221} harabelerine dön. Bir nagaya koyun {spell:118} büyünü (kaplumbağa olanı işe yaramaz) at ve birkaç saniye bekle: naga, yaklaşık 150 canı olan ve hızla kaçan iki ile altı arası Polymorph Clone'a bölünür. Koyunun yanında dur ve ortaya çıktıkları anda {spell:122} ve {spell:1449} ile vur. Elli klon gerekiyor, bu yüzden biraz sürer; raid grubundayken olmaz.",

	-- Step 5: Fragmented Magic
	-- {npc:8395} Sanath Lim-yo
	["Back to {npc:8395} and up to the tower."] = "{npc:8395}'ya dön ve kuleye çık.",
	-- {npc:8379} Archmage Xylem · {spell:118} Polymorph
	["{npc:8379}: {spell:118} (pig)"] = "{npc:8379}: {spell:118} (domuz)",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:8408} (level 55, not elite, Strike and {spell:99}) hides behind his Spitelash guards in the {area:1223}, the biggest building in the middle of the {area:1221}. He always drops the {item:23250} and is back 5 1/2 minutes after a kill. Leave any raid group first: a raid gets no credit, a party is fine."] = "{npc:8408} (55. seviye, elit değil, Strike ve {spell:99}), {area:1221} harabelerinin ortasındaki en büyük yapı olan {area:1223} tapınağında Spitelash muhafızlarının arkasına saklanır. {item:23250}'i her zaman düşürür ve öldürüldükten 5 1/2 dakika sonra geri gelir. Önce raid grubundaysan ayrıl: raid grubunda görev sayılmaz, normal grup sorun değil.",
}
