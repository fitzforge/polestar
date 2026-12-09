-- Turkish (trTR): the guide forever/class/mage/astral-knot-garment (forever/class/mage/astral-knot-garment.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["A robe or a blouse for Alliance mages in their late 20s."] = "20'lerin sonundaki seviyelerde Alliance Mage'leri için bir cübbe ya da bluz.",

	-- Step 1: Bink (Ironforge)
	-- {npc:5144} Bink · {zone:1455} Ironforge · {object:32362} Mystic Ward · {area:2257} Deeprun Tram · {object:171524} Tinker Town · {zone:1453} Stormwind
	["{npc:5144} teaches mages in {zone:1455}'s {object:32362}. Take the {area:2257} from {object:171524} to {zone:1453} afterwards."] = "{npc:5144}, {zone:1455} şehrinin {object:32362} bölümünde Mage'leri eğitir. Sonrasında {object:171524} semtinden {area:2257} ile {zone:1453} şehrine git.",

	-- Step 2: Jennea Cannon (Stormwind)
	-- {npc:5497} Jennea Cannon · {object:2101} Mage Quarter
	["{npc:5497} stands at the top of the Wizard's Sanctum, the violet tower of the {object:2101}; the portal near the top of the spiral ramp takes you to her."] = "{npc:5497}, {object:2101} semtinin mor kulesi Wizard's Sanctum'un tepesinde durur; spiral rampanın tepesine yakın portal seni ona götürür.",

	-- Step 3: High Sorcerer Andromath (Skyborne)
	-- {quest:1939} High Sorcerer Andromath
	["{quest:1939} (Skyborne)"] = "{quest:1939} (Skyborne)",
	-- {zone:1453} Stormwind · {object:2101} Mage Quarter · {quest:1939} High Sorcerer Andromath · {npc:5497} Jennea Cannon
	["You do not need a letter: at 26 climb the Wizard's Sanctum, the violet tower of {zone:1453}'s {object:2101}. {quest:1939} waits on the spiral walkway, just past the door of the portal room near the top, and has the quest for you. ({npc:5497} may also offer you {quest:1939}, the pointer quest; it is only a pointer and you can skip it.)"] = "Mektuba ihtiyacın yok: 26. seviyede {zone:1453} şehrinin {object:2101} semtindeki mor kule Wizard's Sanctum'a tırman. {quest:1939} spiral yürüyüş yolunda, tepeye yakın portal odasının kapısını hemen geçince bekler ve senin için görevi vardır. ({npc:5497} da sana yönlendirme görevi olan {quest:1939} görevini verebilir; bu yalnızca bir yönlendirmedir, atlayabilirsin.)",

	-- Step 4: High Sorcerer Andromath
	-- {quest:1939} High Sorcerer Andromath
	["{quest:1939} waits on the spiral walkway of the Wizard's Sanctum, just past the door of the portal room as you walk down from the trainers."] = "{quest:1939}, Wizard's Sanctum'un spiral yürüyüş yolunda, eğitmenlerden aşağı inerken portal odasının kapısını hemen geçince bekler.",

	-- Step 5: The Tower of Ilgalar
	-- {area:96} Tower of Ilgalar
	["The {area:96}"] = "{area:96}",
	-- {zone:1429} Elwynn Forest · {area:69} Lakeshire · {area:96} Tower of Ilgalar · {spell:2691} Mana Burn
	["Head east through {zone:1429} into Redridge, or fly to {area:69}. The {area:96} stands alone in the east of the zone. Climb to the very top floor (not the one below): the treatise is the book sticking out of the shelf where the stairs come up. Two gnoll dogs and a gnoll caster guard the shelf; the dogs' {spell:2691} interrupts the click, so fight them on the stairs out of their sight. Morganth (level 26 elite) stands across the top floor: you do not need him, keep to the left edge of the ramp so he stays put. The book is back two seconds after anyone takes it. If you die, your ghost can run up and come back to life beside it."] = "{zone:1429} üzerinden doğuya, Redridge'e git ya da {area:69}'a uç. {area:96} bölgenin doğusunda tek başına durur. En üst kata tırman (bir alttakine değil): risale, merdivenlerin çıktığı yerdeki raftan dışarı taşan kitaptır. İki gnoll köpeği ve bir gnoll büyücü rafı korur; köpeklerin {spell:2691} büyüsü tıklamanı keser, bu yüzden onlarla görüş alanlarının dışında, merdivenlerde dövüş. Morganth (26. seviye elit) en üst katın karşı tarafında durur: ona ihtiyacın yok, yerinden kımıldamasın diye rampanın sol kenarından git. Kitap biri aldıktan iki saniye sonra geri gelir. Ölürsen hayaletin yukarı koşup onun yanında dirilebilir.",

	-- Step 6: Back to Andromath
	["Back to Andromath"] = "Andromath'a dön",

	-- Step 7: Carrion Recluses
	-- plural, as words: Carrion Recluses = {npc:949} Carrion Recluse
	["Carrion Recluses"] = "Carrion Recluse'lar",
	-- {area:492} Raven Hill Cemetery · {zone:1431} Duskwood · {spell:3609} Paralyzing Poison · {npc:522} Mor'Ladim
	-- plural, as words: Carrion Recluses = {npc:949} Carrion Recluse · Black Widow Hatchlings = {npc:930} Black Widow Hatchling
	["{area:492} in western {zone:1431}: the six Carrion Recluses (level 25-26, green, {spell:3609}) walk the graves, the central statue and the riverbank, and every one drops a silk; they come back after 5 minutes. The Black Widow Hatchlings (24-25) on the slopes east of the cemetery drop it about one time in six, so mix them in while you wait. {npc:522}, a level 35 elite skeleton, walks the cemetery: watch for him."] = "Batı {zone:1431} bölgesindeki {area:492}: altı Carrion Recluse (25-26. seviye, yeşil, {spell:3609}) mezarlarda, ortadaki heykelin çevresinde ve nehir kıyısında dolaşır ve her biri bir ipek düşürür; 5 dakika sonra geri gelirler. Mezarlığın doğusundaki yamaçlardaki Black Widow Hatchling'ler (24-25) onu yaklaşık altıda bir ihtimalle düşürür, bu yüzden beklerken onları da araya kat. 35. seviye elit bir iskelet olan {npc:522} mezarlıkta dolaşır: ona dikkat et.",

	-- Step 8: Wynne Larson
	-- {npc:1309} Wynne Larson · {object:23296} Larson Clothiers · {object:2101} Mage Quarter
	["{npc:1309} works at {object:23296} in the {object:2101}. The robe gives intellect, stamina and spirit; the blouse more intellect and stamina but no spirit."] = "{npc:1309}, {object:2101} semtindeki {object:23296} dükkânında çalışır. Cübbe Intellect, Stamina ve Spirit verir; bluz daha fazla Intellect ve Stamina verir ama Spirit vermez.",
}
