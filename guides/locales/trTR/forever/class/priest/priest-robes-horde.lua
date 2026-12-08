-- Turkish (trTR): the guide forever/class/priest/priest-robes-horde (forever/class/priest/priest-robes-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Priest Robes at 5 (Horde)"] = "5. seviyede Priest cüppeleri (Horde)",
	["A free uncommon robe at 5: heal and fortify a wounded guard near your first town."] = "5. seviyede ücretsiz bir Uncommon cübbe: ilk kasabanın yakınındaki yaralı bir muhafızı iyileştir ve güçlendir.",

	-- Step 1: In Favor of Spirituality
	-- {npc:3707} Ken'jai · {area:363} Valley of Trials · {npc:3706} Tai'jin · {area:362} Razor Hill · {spell:613} Lesser Heal
	["At 5, {npc:3707}, the priest trainer in the Den in the middle of the {area:363}, sends you to {npc:3706} in {area:362}. Train {spell:613} (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "5. seviyede {area:363}'ın ortasındaki Den'deki Priest eğitmeni {npc:3707}, seni {area:362}'deki {npc:3706}'e gönderir. Buradayken ondan {spell:613} (Rank 2) öğren: 4. seviyede 1 gümüşe açılır ve sonraki görev tam olarak bu rank'ı ister.",

	-- Step 2: Tai'jin
	-- {area:363} Valley of Trials · {area:362} Razor Hill · {npc:3706} Tai'jin
	["Follow the road out of the {area:363} north-east to {area:362}. {npc:3706} is inside the barracks, the first building on the right as you come into town."] = "{area:363}'dan çıkan yolu kuzeydoğuya, {area:362}'e kadar izle. {npc:3706} kışlanın içindedir; kasabaya girerken sağdaki ilk bina.",
	-- {spell:613} Lesser Heal · {npc:3707} Ken'jai
	["{spell:613} (Rank 2), if {npc:3707} did not teach it yet"] = "{spell:613} (Rank 2), {npc:3707} henüz öğretmediyse",

	-- Step 3: Grunt Kor'ja
	-- {npc:12430} Grunt Kor'ja · {area:362} Razor Hill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12430} kneels behind a group of rocks just off the road, a short walk south of {area:362}. Cast {spell:613} (Rank 2) on her first, then {spell:1243}. Rank 1 of {spell:613} does not count; drag Rank 2 onto your bar from the spellbook. She leaves once both land and is back in about 5 minutes."] = "{npc:12430}, {area:362}'in biraz güneyinde, yolun hemen kenarındaki bir grup kayanın arkasında diz çökmüş durur. Önce ona {spell:613} (Rank 2), sonra {spell:1243} kullan. {spell:613} Rank 1 sayılmaz; Rank 2'yi Spellbook'tan eylem çubuğuna sürükle. İkisi de isabet edince ayrılır ve yaklaşık 5 dakika sonra geri gelir.",
	-- {npc:12430} Grunt Kor'ja
	["Heal and fortify {npc:12430}"] = "{npc:12430}'yı iyileştir ve güçlendir",

	-- Step 4: Tai'jin
	-- {area:362} Razor Hill · {npc:3706} Tai'jin · {item:16606} Juju Hex Robes
	["Back in the {area:362} barracks: {npc:3706} gives you the {item:16606}."] = "Yeniden {area:362} kışlasında: {npc:3706} sana {item:16606} verir.",

	-- Step 5: In Favor of Darkness
	-- {npc:2123} Dark Cleric Duesten · {area:154} Deathknell · {npc:2129} Dark Cleric Beryl · {area:159} Brill · {spell:613} Lesser Heal
	["At 5, {npc:2123}, the priest trainer in the chapel of {area:154}, sends you to {npc:2129} in {area:159}. Train {spell:613} (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "5. seviyede {area:154}'in şapelindeki Priest eğitmeni {npc:2123}, seni {area:159}'deki {npc:2129}'e gönderir. Buradayken ondan {spell:613} (Rank 2) öğren: 4. seviyede 1 gümüşe açılır ve sonraki görev tam olarak bu rank'ı ister.",

	-- Step 6: Dark Cleric Beryl
	-- {area:154} Deathknell · {area:159} Brill · {npc:2129} Dark Cleric Beryl · {area:2119} Gallows' End Tavern
	["Follow the road east out of {area:154} to {area:159}. {npc:2129} is upstairs in the inn, {area:2119}."] = "{area:154}'den doğuya çıkan yolu {area:159}'e kadar izle. {npc:2129}, handın, yani {area:2119}'ın üst katındadır.",
	-- {spell:613} Lesser Heal
	["{spell:613} (Rank 2), if Duesten did not teach it yet"] = "{spell:613} (Rank 2), Duesten henüz öğretmediyse",

	-- Step 7: Deathguard Kel
	-- {npc:12428} Deathguard Kel · {area:159} Brill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12428} kneels, half-dead, beside the north gate of {area:159}'s graveyard, a short walk north of the inn. Cast {spell:613} (Rank 2) on him first, then {spell:1243}: Fortitude first does not count, nor does Rank 1 of {spell:613}. If an addon gets in the way, cast both from the spellbook."] = "{npc:12428}, handın biraz kuzeyinde, {area:159} mezarlığının kuzey kapısının yanında yarı ölü halde diz çökmüş durur. Önce ona {spell:613} (Rank 2), sonra {spell:1243} kullan: önce Fortitude kullanırsan sayılmaz, {spell:613} Rank 1 de sayılmaz. Bir eklenti engel olursa ikisini de Spellbook'tan kullan.",
	-- {npc:12428} Deathguard Kel
	["Heal and fortify {npc:12428}"] = "{npc:12428}'i iyileştir ve güçlendir",

	-- Step 8: Dark Cleric Beryl
	-- {area:159} Brill · {item:16607} Acolyte's Sacrificial Robes
	["Back upstairs in the {area:159} inn: Beryl gives you the {item:16607}."] = "Yeniden {area:159} hanının üst katında: Beryl sana {item:16607} verir.",
}
