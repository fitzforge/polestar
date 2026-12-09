-- Turkish (trTR): the guide forever/miscellaneous/stalk-with-the-earthmother (forever/miscellaneous/stalk-with-the-earthmother.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:205729} Boarton Shadetotem · {zone:1456} Thunder Bluff
	["A one-hand blade or mace at 11 from {npc:205729}'s three tests in and around {zone:1456}, for a Tauren of any class."] = "Her sınıftan Tauren için: {npc:205729}'in {zone:1456} içinde ve çevresindeki üç sınavından, 11. seviyede tek elli bir kılıç ya da topuz.",

	-- Step 1: Boarton Shadetotem
	-- {npc:205729} Boarton Shadetotem · {zone:1456} Thunder Bluff · {item:206159} Venture Co Disguise · {npc:3051} Supervisor Fizsprocket
	-- plural, as words: Venture Co. Workers = {npc:2978} Venture Co. Worker
	["{npc:205729} hides in stealth on the main mesa of {zone:1456}, south of its pool: walk to where the arrow points until his outline shows. He hands you the {item:206159}. The quest opens at level 4, but the mine holds Venture Co. Workers (level 8-9), Supervisors (9-10) and {npc:3051} (12): go at 9 or 10."] = "{npc:205729}, {zone:1456}'ın ana mesasında, havuzun güneyinde gizlenmiş (stealth) bekliyor: silueti görünene kadar okun gösterdiği yere yürü. Sana {item:206159}'ı verir. Görev 4. seviyede açılır, ama madende Venture Co. Workers (8-9. seviye), Supervisors (9-10) ve {npc:3051} (12) var: 9 ya da 10. seviyede git.",

	-- Step 2: The Venture Co. Mine
	-- {zone:1412} Mulgore · {area:360} The Venture Co. Mine · {object:403041} Blasting Supplies
	["Ride down the lift and south-east across {zone:1412} to the {area:360}. Put on the disguise, then open the carts of {object:403041} inside the mine and on the slope outside it; stay on the upper levels where you can, the lower tunnels are packed. Five charges."] = "Asansörle aşağı in ve {zone:1412} boyunca güneydoğuya, {area:360}'a git. Kılığı kuşan, sonra madenin içinde ve dışarıdaki yamaçta duran {object:403041} arabalarını aç; mümkün olduğunca üst katlarda kal, alt tüneller kalabalık. Beş şarj lazım.",
	-- {item:206157} Seaforium Mining Charge · {object:403041} Blasting Supplies
	["{item:206157}, from the {object:403041}"] = "{item:206157}, {object:403041}'dan",

	-- Step 3: Boarton Shadetotem
	-- {npc:205729} Boarton Shadetotem · {zone:1456} Thunder Bluff · {item:206176} Mortar and Pestle
	["Back to {npc:205729} in {zone:1456}. He gives you the {item:206176} for his next test."] = "{zone:1456}'a, {npc:205729}'in yanına dön. Bir sonraki sınavı için sana {item:206176}'ı verir.",

	-- Step 4: Windfury Cones
	-- plural, as words: Windfury Cones = {item:206170} Windfury Cone
	["Windfury Cones"] = "Windfury Cones",
	-- {area:819} Windfury Ridge · {zone:1456} Thunder Bluff · {item:206176} Mortar and Pestle
	-- plural, as words: Windfury Cones = {item:206170} Windfury Cone
	["Windfury Cones lie on the ground under the harpies' nest trees on {area:819}, north-west of {zone:1456}; the harpies do not drop them. The Windfury Sorceresses (level 9-10) and Matriarchs (10-11) there stand close together: pick the cones from the edges. Once you have eight, use the {item:206176} to grind them."] = "Windfury Cones, {zone:1456}'ın kuzeybatısındaki {area:819}'de, harpy yuvası olan ağaçların altında yerde duruyor; harpy'ler bunları düşürmez. Oradaki Windfury Sorceresses (9-10. seviye) ve Matriarchs (10-11) birbirine yakın duruyor: kozalakları kenarlardan topla. Sekiz tane olunca öğütmek için {item:206176}'ı kullan.",
	["the mortar takes all eight"] = "havan sekizini birden alır",
	-- {item:206175} Pine Salve
	["grind the eight cones into the {item:206175}"] = "sekiz kozalağı öğütüp {item:206175} yap",

	-- Step 5: Boarton Shadetotem
	-- {npc:205729} Boarton Shadetotem · {item:206344} Knife Set
	["Back to {npc:205729}. He hands you the {item:206344} for the last test."] = "{npc:205729}'e dön. Son sınav için sana {item:206344}'i verir.",

	-- Step 6: Raw Brilliant Smallfish
	-- {item:6291} Raw Brilliant Smallfish · {npc:8674} Auctioneer Stampi · {npc:3028} Kah Mistrunner · {skill:356} Fishing · {npc:3029} Sewa Mistrunner · {item:6256} Fishing Pole · {item:6529} Shiny Bauble · {item:206344} Knife Set
	["Buy a {item:6291} at the Auction House ({npc:8674}, north of the pool), or fish one yourself: {npc:3028} trains {skill:356} and {npc:3029} beside him sells the {item:6256} and a {item:6529}; the pool on the main mesa gives smallfish at any skill. Then use the {item:206344} on it, wherever you are."] = "Auction House'tan ({npc:8674}, havuzun kuzeyinde) bir {item:6291} satın al ya da kendin balık tut: {npc:3028} {skill:356} öğretir, yanındaki {npc:3029} {item:6256} ve bir {item:6529} satar; ana mesadaki havuzdan her beceri seviyesinde smallfish çıkar. Sonra nerede olursan ol, {item:206344}'i onun üzerinde kullan.",
	-- {item:6291} Raw Brilliant Smallfish
	["{item:6291}: the Auction House, or the pool; the knife takes it"] = "{item:6291}: Auction House ya da havuz; bıçak seti bunu alır",
	-- {item:206345} Fish Chunks · {npc:205729} Boarton Shadetotem
	["fillet the smallfish into {item:206345} (where players did it, on the way back to {npc:205729})"] = "smallfish'i fileto yapıp {item:206345} elde et (oyuncuların bunu yaptığı yer: {npc:205729}'e dönüş yolu)",

	-- Step 7: Boarton Shadetotem
	-- {npc:205729} Boarton Shadetotem · {item:277988} Hoof-Holstered Blade · {item:278002} Valley Cosh
	["Take your weapon from {npc:205729}: the {item:277988} or the {item:278002}."] = "Silahını {npc:205729}'den al: {item:277988} ya da {item:278002}.",
}
