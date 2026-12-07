-- Turkish (trTR): the guide forever/class/warlock/dread-mage-hat (forever/class/warlock/dread-mage-hat.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["A cloth hat in your late 20s: Zardeth's errand for any Alliance player pays warlocks this extra."] = "20'li seviyelerinin sonunda bir kumaş şapka: Zardeth'in her Alliance oyuncusuna verdiği iş, Warlock'lara ek olarak bunu da kazandırır.",

	-- Step 1: Zardeth of the Black Claw
	-- {npc:1435} Zardeth of the Black Claw · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter · {zone:1431} Duskwood · {zone:1437} Wetlands
	["At 25 {npc:1435}, in the cellar of the {object:2164} in the {object:2101} (beside the warlock trainers), wants two ingredients for a brew. Do it when your leveling takes you to {zone:1431} and the {zone:1437}."] = "25. seviyede {object:2101}'daki {object:2164}'in mahzenindeki (Warlock eğitmenlerinin yanında) {npc:1435}, bir içki için iki malzeme ister. Seviye atlarken yolun {zone:1431} ve {zone:1437} bölgelerine düştüğünde yap.",

	-- Step 2: Tear of Tilloa
	-- {area:1098} Manor Mistmantle · {zone:1431} Duskwood · {area:42} Darkshire · {object:321} Tear of Tilloa · {npc:315} Stalvan Mistmantle
	-- plural, as words: Fetid Corpses = {npc:1270} Fetid Corpse
	["{area:1098} stands in the north-east of {zone:1431}, north of {area:42}. The {object:321} is a small white flower low in the grass of the fenced garden beside Stalvan's house: hard to see, so sweep the garden with your mouse. Fetid Corpses (level 29) wander the grounds and come quickly: at 25, send your voidwalker at the nearest one, grab the flower and leave. {npc:315} (32) is inside the house; leave him alone."] = "{area:1098}, {zone:1431}'un kuzeydoğusunda, {area:42}'ın kuzeyinde. {object:321}, Stalvan'ın evinin yanındaki çitle çevrili bahçede, çimenlerin arasında alçakta duran küçük beyaz bir çiçek: görmesi zor, bu yüzden bahçeyi fareyle tara. Fetid Corpse'lar (29. seviye) arazide dolaşır ve çabuk gelir: 25. seviyedeysen voidwalker'ını en yakındakine gönder, çiçeği kap ve git. {npc:315} (32) evin içinde; ona bulaşma.",

	-- Step 3: Musquash Root
	-- {area:836} Dun Algaz · {object:147516} Dark Iron · {area:146} Stonewrought Dam
	["The root grows at the water's edge in the pool below the small falls east of {area:836}, beside the {object:147516} cave below the {area:146}: a tall, spiky wooden root, not at the foot of the dam itself."] = "Kök, {area:836}'ın doğusundaki küçük şelalenin altındaki gölcükte, su kenarında, {area:146} barajının altındaki {object:147516} mağarasının yanında yetişir: uzun, dikenli, tahta bir kök; barajın tam dibinde değil.",

	-- Step 4: A Noble Brew
	-- {item:2788} Black Claw Stout · {npc:1439} Lord Baurles K. Wishock · {object:2117} Stormwind Keep
	["Back to Zardeth. He brews the {item:2788} and gives it to you for {npc:1439} in the Hall of Petitioners, the first hall on the right inside {object:2117}."] = "Zardeth'e dön. {item:2788} içkisini hazırlar ve {object:2117}'in içinde sağdaki ilk salon olan Hall of Petitioners'daki {npc:1439} için sana verir.",

	-- Step 5: You Have Served Us Well
	-- {npc:1733} Zggi
	["Back to Zardeth once more: he offers warlocks a reward, which his imp {npc:1733}, standing beside him, hands over."] = "Bir kez daha Zardeth'e dön: Warlock'lara bir ödül sunar; ödülü yanında duran imp'i {npc:1733} verir.",
}
