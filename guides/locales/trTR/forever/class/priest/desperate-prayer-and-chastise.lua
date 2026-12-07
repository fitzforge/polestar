-- Turkish (trTR): the guide forever/class/priest/desperate-prayer-and-chastise (forever/class/priest/desperate-prayer-and-chastise.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:5634} Desperate Prayer · {quest:5641} Chastise
	["{quest:5634} and {quest:5641}"] = "{quest:5634} ve {quest:5641}",
	-- {quest:5634} Desperate Prayer · {quest:5641} Chastise
	["The Dwarf priest spells: {quest:5634} at 10, {quest:5641} (new in Forever) at 20. Free, no objectives."] = "Dwarf Priest büyüleri: 10. seviyede {quest:5634}, 20. seviyede {quest:5641} (Forever'da yeni). Ücretsiz, hedef yok.",

	-- Step 1: Desperate Prayer: Maxan Anvol
	-- {npc:1226} Maxan Anvol · {area:2102} Thunderbrew Distillery · {area:131} Kharanos · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 10, {npc:1226}, the priest trainer inside the {area:2102} in {area:131}, hands you a {quest:5634} letter for {npc:11406}. {area:131} is on the road up to {zone:1455}."] = "10. seviyede, {area:131} köyündeki {area:2102} içinde bulunan Priest eğitmeni {npc:1226} sana {npc:11406} için bir {quest:5634} mektubu verir. {area:131}, {zone:1455} şehrine çıkan yolun üzerindedir.",
	-- {npc:1226} Maxan Anvol · {quest:5634} Desperate Prayer
	["{npc:1226}: take his {quest:5634} letter"] = "{npc:1226}: {quest:5634} mektubunu al",

	-- Step 2: Desperate Prayer: Priestess Josetta
	-- {zone:1429} Elwynn Forest · {npc:377} Priestess Josetta · {area:87} Goldshire · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District
	["At 10 in {zone:1429}, {npc:377}, upstairs in the Lion's Pride Inn in {area:87}, hands you a {quest:5634} letter for {npc:11406} in {zone:1455} (the {area:2257} from {zone:1453}'s {object:28027})."] = "10. seviyede {zone:1429} bölgesinde, {area:87} kasabasındaki Lion's Pride Inn'in üst katında duran {npc:377} sana {zone:1455} şehrindeki {npc:11406} için bir {quest:5634} mektubu verir ({zone:1453} şehrinin {object:28027} semtinden {area:2257} ile).",
	-- {npc:377} Priestess Josetta · {quest:5634} Desperate Prayer
	["{npc:377}: take her {quest:5634} letter"] = "{npc:377}: {quest:5634} mektubunu al",

	-- Step 3: Desperate Prayer: Nara Meideros
	-- {zone:1453} Stormwind · {npc:11397} Nara Meideros · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {npc:376} High Priestess Laurena
	["At 10 in {zone:1453}, {npc:11397}, the priest trainer in the Park (the night elf quarter on the city's west side), hands you a {quest:5634} letter for {npc:11406} in {zone:1455}. {npc:376} in the Cathedral has none for Dwarves."] = "10. seviyede {zone:1453} şehrinde, Park'taki (şehrin batı tarafındaki Night Elf mahallesi) Priest eğitmeni {npc:11397} sana {zone:1455} şehrindeki {npc:11406} için bir {quest:5634} mektubu verir. Katedraldeki {npc:376} adlı eğitmenin Dwarf'lar için mektubu yok.",
	-- {npc:11397} Nara Meideros · {quest:5634} Desperate Prayer
	["{npc:11397}: take her {quest:5634} letter"] = "{npc:11397}: {quest:5634} mektubunu al",

	-- Step 4: Desperate Prayer: Laurna Morninglight
	-- {zone:1438} Teldrassil · {npc:3600} Laurna Morninglight · {area:186} Dolanaar · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 10 in {zone:1438}, {npc:3600}, in the building at the north edge of {area:186}, hands you a {quest:5634} letter for {npc:11406} in {zone:1455}."] = "10. seviyede {zone:1438} bölgesinde, {area:186} köyünün kuzey kenarındaki binada duran {npc:3600} sana {zone:1455} şehrindeki {npc:11406} için bir {quest:5634} mektubu verir.",
	-- {npc:3600} Laurna Morninglight · {quest:5634} Desperate Prayer
	["{npc:3600}: take her {quest:5634} letter"] = "{npc:3600}: {quest:5634} mektubunu al",

	-- Step 5: Desperate Prayer: Priestess Alathea
	-- {zone:1457} Darnassus · {npc:11401} Priestess Alathea · {npc:7999} Tyrande Whisperwind · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 10 in {zone:1457}, {npc:11401}, on the upper balcony of the Temple of the Moon beside {npc:7999}, hands you a {quest:5634} letter for {npc:11406} in {zone:1455}."] = "10. seviyede {zone:1457} şehrinde, Temple of the Moon'un üst balkonunda {npc:7999} yanında duran {npc:11401} sana {zone:1455} şehrindeki {npc:11406} için bir {quest:5634} mektubu verir.",
	-- {npc:11401} Priestess Alathea · {quest:5634} Desperate Prayer
	["{npc:11401}: take her {quest:5634} letter"] = "{npc:11401}: {quest:5634} mektubunu al",

	-- Step 6: Desperate Prayer: High Priest Rohan
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {quest:5639} Desperate Prayer
	["At 10, go to {npc:11406} in the {object:32386}, in {zone:1455}'s {object:32362} (north-west of the city): he gives {quest:5639} and takes it back at once. No letter needed. {quest:5639} heals you instantly, costs no mana and has a long cooldown: keep it for emergencies."] = "10. seviyede, {zone:1455} şehrinin {object:32362} bölümündeki (şehrin kuzeybatısı) {object:32386} salonunda bulunan {npc:11406} yanına git: {quest:5639} görevini verir ve hemen geri alır. Mektup gerekmez. {quest:5639} seni anında iyileştirir, mana harcamaz ve bekleme süresi uzundur: acil durumlar için sakla.",

	-- Step 7: Desperate Prayer: Maxan Anvol's letter
	-- {quest:5637} Desperate Prayer · {npc:1226} Maxan Anvol
	["{quest:5637}: {npc:1226}'s letter"] = "{quest:5637}: {npc:1226} adlı eğitmenin mektubu",
	-- {area:131} Kharanos · {zone:1455} Ironforge · {object:32362} Mystic Ward · {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {quest:5637} Desperate Prayer · {zone:1453} Stormwind
	["Follow the road up from {area:131} into {zone:1455} and west to the {object:32362}: {npc:11406} in the {object:32386} takes the letter and teaches {quest:5637}. The letter tells you to head to {zone:1453}, but the one who wants you is Rohan in {zone:1455}."] = "{area:131} köyünden yukarı çıkan yolu izleyerek {zone:1455} şehrine, oradan batıya, {object:32362} bölümüne git: {object:32386} salonundaki {npc:11406} mektubu alır ve {quest:5637} öğretir. Mektup sana {zone:1453} şehrine gitmeni söyler, ama seni isteyen {zone:1455} şehrindeki Rohan'dır.",

	-- Step 8: Desperate Prayer: Josetta's letter
	-- {quest:5635} Desperate Prayer
	["{quest:5635}: Josetta's letter"] = "{quest:5635}: Josetta'nın mektubu",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District
	["Hand the letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: the {area:2257} from {zone:1453}'s {object:28027}."] = "Mektubu {zone:1455} şehrinin {object:32362} bölümündeki {object:32386} salonunda {npc:11406} adlı eğitmene teslim et: {zone:1453} şehrinin {object:28027} semtinden {area:2257} ile git.",

	-- Step 9: Desperate Prayer: Nara's letter
	-- {quest:5638} Desperate Prayer
	["{quest:5638}: Nara's letter"] = "{quest:5638}: Nara'nın mektubu",

	-- Step 10: Desperate Prayer: Laurna Morninglight's letter
	-- {quest:5636} Desperate Prayer · {npc:3600} Laurna Morninglight
	["{quest:5636}: {npc:3600}'s letter"] = "{quest:5636}: {npc:3600} adlı eğitmenin mektubu",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {zone:1438} Teldrassil · {area:702} Rut'theran Village · {area:442} Auberdine · {area:150} Menethil Harbor · {zone:1437} Wetlands · {zone:1432} Loch Modan · {area:17203} Stormwind Harbor · {area:2257} Deeprun Tram
	["Hand the letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: from {zone:1438}, the boat from {area:702} to {area:442}, the boat to {area:150} and the road north through the {zone:1437} and {zone:1432} (or the boat to {area:17203} and the {area:2257})."] = "Mektubu {zone:1455} şehrinin {object:32362} bölümündeki {object:32386} salonunda {npc:11406} adlı eğitmene teslim et: {zone:1438}'den yola çıkarsan {area:702} köyünden gemiyle {area:442}'e, oradan gemiyle {area:150} limanına geç, sonra {zone:1437} ve {zone:1432} bölgelerinden geçen yolu izleyerek kuzeye git (ya da gemiyle {area:17203} limanına geçip {area:2257} kullan).",

	-- Step 11: Desperate Prayer: Alathea's letter
	-- {quest:5640} Desperate Prayer
	["{quest:5640}: Alathea's letter"] = "{quest:5640}: Alathea'nın mektubu",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {zone:1453} Stormwind · {zone:1457} Darnassus · {area:702} Rut'theran Village · {area:442} Auberdine · {area:150} Menethil Harbor · {area:17203} Stormwind Harbor · {area:2257} Deeprun Tram
	["Hand the letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: its text says {zone:1453}, but Rohan is in {zone:1455}. From {zone:1457}, the portal down to {area:702}, the boat to {area:442}, then {area:150} and the road north (or {area:17203} and the {area:2257})."] = "Mektubu {zone:1455} şehrinin {object:32362} bölümündeki {object:32386} salonunda {npc:11406} adlı eğitmene teslim et: mektupta {zone:1453} yazar, ama Rohan {zone:1455} şehrindedir. {zone:1457} şehrinden portalla aşağı, {area:702} köyüne in, gemiyle {area:442}'e geç, sonra {area:150} limanına git ve yolu izleyerek kuzeye çık (ya da {area:17203} limanına geçip {area:2257} kullan).",

	-- Step 12: Desperate Prayer: an old letter
	-- {quest:5634} Desperate Prayer
	["{quest:5634}: an old letter"] = "{quest:5634}: eski bir mektup",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["This letter also goes to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}."] = "Bu mektup da {zone:1455} şehrinin {object:32362} bölümündeki {object:32386} salonunda bulunan {npc:11406} adlı eğitmene gider.",

	-- Step 13: Chastise: High Priestess Laurena
	-- {zone:1453} Stormwind · {npc:376} High Priestess Laurena · {quest:5641} Chastise · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {object:28027} Dwarven District
	["At 20 in {zone:1453}, {npc:376} at the altar of the Cathedral of Light hands you a {quest:5641} letter for {npc:11406} in {zone:1455} (the {area:2257} from the {object:28027})."] = "20. seviyede {zone:1453} şehrinde, Cathedral of Light'ın sunağındaki {npc:376} sana {zone:1455} şehrindeki {npc:11406} için bir {quest:5641} mektubu verir ({object:28027} semtinden {area:2257} ile).",
	-- {npc:376} High Priestess Laurena · {quest:5641} Chastise
	["{npc:376}: take her {quest:5641} letter"] = "{npc:376}: {quest:5641} mektubunu al",

	-- Step 14: Chastise: Priestess Alathea
	-- {zone:1457} Darnassus · {npc:11401} Priestess Alathea · {npc:7999} Tyrande Whisperwind · {quest:5641} Chastise · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 20 in {zone:1457}, {npc:11401}, on the upper balcony of the Temple of the Moon beside {npc:7999}, hands you a {quest:5641} letter for {npc:11406} in {zone:1455}."] = "20. seviyede {zone:1457} şehrinde, Temple of the Moon'un üst balkonunda {npc:7999} yanında duran {npc:11401} sana {zone:1455} şehrindeki {npc:11406} için bir {quest:5641} mektubu verir.",
	-- {npc:11401} Priestess Alathea · {quest:5641} Chastise
	["{npc:11401}: take her {quest:5641} letter"] = "{npc:11401}: {quest:5641} mektubunu al",

	-- Step 15: Chastise: High Priest Rohan
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {quest:5641} Chastise · {spell:6346} Fear Ward
	["At 20, {npc:11406} in the {object:32386} teaches {quest:5641} with a quest he gives and takes back at once. Forever renamed it from A Lack of Fear: {quest:5641} damages a humanoid and roots it for 2 seconds (instant, 2-minute cooldown), and every priest now trains {spell:6346}."] = "20. seviyede {object:32386} salonundaki {npc:11406}, verip hemen geri aldığı bir görevle {quest:5641} öğretir. Bu görevin eski adı A Lack of Fear'dı, Forever'da değiştirildi: {quest:5641} bir insansı yaratığa hasar verir ve onu 2 saniye yerinde sabitler (anında, bekleme süresi 2 dakika); artık her Priest {spell:6346} öğrenir.",

	-- Step 16: Chastise: Laurena's letter
	-- {quest:5645} Chastise
	["{quest:5645}: Laurena's letter"] = "{quest:5645}: Laurena'nın mektubu",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {quest:5645} Chastise
	["Hand Laurena's letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: he teaches {quest:5645}."] = "Laurena'nın mektubunu {zone:1455} şehrinin {object:32362} bölümündeki {object:32386} salonunda {npc:11406} adlı eğitmene teslim et: sana {quest:5645} öğretir.",

	-- Step 17: Chastise: Alathea's letter
	-- {quest:5647} Chastise
	["{quest:5647}: Alathea's letter"] = "{quest:5647}: Alathea'nın mektubu",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {zone:1457} Darnassus · {area:702} Rut'theran Village · {area:442} Auberdine · {area:150} Menethil Harbor · {zone:1437} Wetlands · {zone:1432} Loch Modan · {area:17203} Stormwind Harbor · {area:2257} Deeprun Tram
	["Hand Alathea's letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: from {zone:1457}, the boats via {area:702} and {area:442} to {area:150}, then the road north through the {zone:1437} and {zone:1432} (or the boat to {area:17203} and the {area:2257})."] = "Alathea'nın mektubunu {zone:1455} şehrinin {object:32362} bölümündeki {object:32386} salonunda {npc:11406} adlı eğitmene teslim et: {zone:1457} şehrinden {area:702} ve {area:442} üzerinden gemilerle {area:150} limanına git, sonra {zone:1437} ile {zone:1432} bölgelerinden geçen yolu izleyerek kuzeye çık (ya da gemiyle {area:17203} limanına geçip {area:2257} kullan).",
}
