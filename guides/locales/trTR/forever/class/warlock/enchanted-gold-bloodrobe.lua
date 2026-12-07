-- Turkish (trTR): the guide forever/class/warlock/enchanted-gold-bloodrobe (forever/class/warlock/enchanted-gold-bloodrobe.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:6266} Menara Voidrender
	["A rare cloth robe for your 30s from {npc:6266}; its last parts wait for levels 37 and 39."] = "30'lu seviyeler için {npc:6266}'dan Rare bir kumaş cüppe; son parçaları 37. ve 39. seviyeleri bekler.",

	-- Step 1: In Search of Menara Voidrender (Stormwind)
	-- {npc:461} Demisette Cloyce · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6266} Menara Voidrender · {area:392} Ratchet · {item:5770} Robes of Arcana · {item:3577} Gold Bar
	["At 31 {npc:461} in the {object:2164}, in the {object:2101}, sends you to {npc:6266} in {area:392}. Buy a {item:5770} and a {item:3577} first (next steps) to save a trip."] = "31. seviyede {object:2101} semtindeki {object:2164} meyhanesinde bulunan {npc:461} seni {area:392}'teki {npc:6266}'a gönderir. Fazladan bir yolculuk yapmamak için önce bir {item:5770} ve bir {item:3577} satın al (sonraki adımlar).",

	-- Step 2: In Search of Menara Voidrender (Ironforge)
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {npc:6266} Menara Voidrender · {area:392} Ratchet · {item:5770} Robes of Arcana · {item:3577} Gold Bar
	["At 31 {npc:5172} in {zone:1455} sends you to {npc:6266} in {area:392}. Buy a {item:5770} and a {item:3577} first (next steps) to save a trip."] = "31. seviyede {zone:1455}'daki {npc:5172} seni {area:392}'teki {npc:6266}'a gönderir. Fazladan bir yolculuk yapmamak için önce bir {item:5770} ve bir {item:3577} satın al (sonraki adımlar).",

	-- Step 3: In Search of Menara Voidrender (Orgrimmar)
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:6266} Menara Voidrender · {area:392} Ratchet · {item:5770} Robes of Arcana · {item:3577} Gold Bar
	["At 31 {npc:3326} in the {object:172960} sends you to {npc:6266} in {area:392}. Buy a {item:5770} and a {item:3577} first (next steps) to save a trip."] = "31. seviyede {object:172960} içindeki {npc:3326} seni {area:392}'teki {npc:6266}'a gönderir. Fazladan bir yolculuk yapmamak için önce bir {item:5770} ve bir {item:3577} satın al (sonraki adımlar).",

	-- Step 4: In Search of Menara Voidrender (Undercity)
	-- {npc:4563} Kaal Soulreaper · {object:36082} Magic Quarter · {npc:6266} Menara Voidrender · {area:392} Ratchet · {zone:1420} Tirisfal Glades · {zone:1411} Durotar · {item:5770} Robes of Arcana · {item:3577} Gold Bar
	["At 31 {npc:4563} in the {object:36082} sends you to {npc:6266} in {area:392}; the zeppelin from {zone:1420} flies to {zone:1411}. Buy a {item:5770} and a {item:3577} first (next steps) to save a trip."] = "31. seviyede {object:36082} semtindeki {npc:4563} seni {area:392}'teki {npc:6266}'a gönderir; {zone:1420} bölgesinden kalkan zeplin {zone:1411}'a uçar. Fazladan bir yolculuk yapmamak için önce bir {item:5770} ve bir {item:3577} satın al (sonraki adımlar).",

	-- Step 5: Robes of Arcana and a Gold Bar
	-- {item:5770} Robes of Arcana · {item:3577} Gold Bar
	["{item:5770} and a {item:3577}"] = "{item:5770} ve bir {item:3577}",
	-- {item:5770} Robes of Arcana · {item:2776} Gold Ore · {npc:6266} Menara Voidrender
	-- plural, as words: Gold Bars = {item:3577} Gold Bar
	["Tailors sew the {item:5770} from a rare pattern; miners smelt Gold Bars from {item:2776}. Everyone else buys both at the Auction House. If you wear the robe, take it off: {npc:6266} keeps it."] = "Tailoring bilenler {item:5770}'yı nadir bir tariften diker; Mining bilenler {item:2776}'dan Gold Bar eritir. Diğer herkes ikisini de Auction House'tan satın alır. Cüppeyi giyiyorsan çıkar: {npc:6266} onu geri vermez.",
	-- {item:5770} Robes of Arcana
	["{item:5770}: the Auction House"] = "{item:5770}: Auction House",
	-- {item:3577} Gold Bar
	["{item:3577}: the Auction House"] = "{item:3577}: Auction House",

	-- Step 6: Menara Voidrender
	-- {npc:6266} Menara Voidrender · {npc:6251} Strahad Farsan · {area:392} Ratchet · {npc:2670} Xizk Goodstitch · {area:35} Booty Bay
	["{npc:6266} stands by {npc:6251}'s tower on the hill above {area:392}, behind the engineers' hut. She takes the robe, then sends the gold bar to {npc:2670} in {area:35}."] = "{npc:6266}, {area:392}'in üstündeki tepede, mühendislerin kulübesinin arkasında, {npc:6251}'ın kulesinin yanında durur. Cüppeyi alır, sonra seni Gold Bar ile {area:35}'deki {npc:2670}'e gönderir.",

	-- Step 7: Xizk Goodstitch
	-- {area:392} Ratchet · {area:35} Booty Bay · {npc:2670} Xizk Goodstitch · {object:59851} A Tailor to Cities · {item:3577} Gold Bar
	["The boat from {area:392} sails to {area:35}. {npc:2670} runs {object:59851} on an upper level of the town. Give him the {item:3577}; he will spin the thread later."] = "{area:392}'ten kalkan gemi {area:35}'e gider. {npc:2670}, kasabanın üst katlarından birinde {object:59851} dükkânını işletir. {item:3577}'ı ona ver; ipliği daha sonra eğirecek.",

	-- Step 8: Back to Menara Voidrender
	-- {npc:6266} Menara Voidrender
	["Back to {npc:6266}"] = "{npc:6266}'a dön",
	-- {npc:6266} Menara Voidrender · {zone:1443} Desolace
	["You need no thread yet: {npc:6266} wants demon parts from {zone:1443} next."] = "Henüz iplik gerekmiyor: {npc:6266} sırada {zone:1443} bölgesinden iblis parçaları istiyor.",

	-- Step 9: Hatefury satyrs
	["Hatefury satyrs"] = "Hatefury satirleri",
	-- {area:603} Sargeron · {zone:1443} Desolace · {area:608} Nijel's Point
	["The Hatefury satyrs (level 31-32) hold {area:603} in the far north-east of {zone:1443}, past {area:608}: two kills in five give a vial, so plan on about 25."] = "Hatefury satirleri (31-32. seviye) {zone:1443} bölgesinin en kuzeydoğusunda, {area:608} karakolunun ötesindeki {area:603} bölgesini tutar: beş öldürmenin ikisinde şişe düşer, yani yaklaşık 25 tane öldürmeyi hesaba kat.",
	["Vials of Hatefury Blood"] = "Vials of Hatefury Blood",

	-- Step 10: Mannoroc Coven
	-- {area:602} Mannoroc Coven · {zone:1443} Desolace · {spell:686} Shadow Bolt
	-- plural, as words: Lesser Infernals = {npc:4676} Lesser Infernal · Demon Portal Guardians = {npc:11937} Demon Portal Guardian
	["The Lesser Infernals (36-37) and Demon Portal Guardians (38) of {area:602}, in the south of {zone:1443}, drop the stone half the time. The guide waits for level 39 first: at 31 they are too strong to solo. They resist fire, so use {spell:686} and Corruption."] = "{zone:1443} bölgesinin güneyindeki {area:602} çevresinde bulunan Lesser Infernals (36-37) ve Demon Portal Guardians (38) taşı iki öldürmede bir düşürür. Rehber önce 39. seviyeyi bekler: 31. seviyede tek başına yenilemeyecek kadar güçlüdürler. Ateşe dirençlidirler, bu yüzden {spell:686} ve Corruption kullan.",

	-- Step 11: Menara Voidrender again
	-- {npc:6266} Menara Voidrender
	["{npc:6266} again"] = "Yine {npc:6266}",

	-- Step 12: Fine Gold Thread
	-- {npc:2670} Xizk Goodstitch · {area:35} Booty Bay · {quest:4785} Fine Gold Thread
	["Back to {npc:2670} in {area:35}: he offers {quest:4785} as a quest you hand straight back to him. He may show no quest marker; talk to him anyway."] = "{area:35}'deki {npc:2670}'e dön: sana {quest:4785} görevini verir, sen de onu hemen kendisine geri teslim edersin. Üzerinde görev işareti görünmeyebilir; yine de onunla konuş.",
	-- {npc:2670} Xizk Goodstitch · {quest:4785} Fine Gold Thread
	["{npc:2670}: {quest:4785}, handed straight back"] = "{npc:2670}: {quest:4785}, hemen geri teslim edilir",

	-- Step 13: Smoldering Coal
	-- {area:334} Circle of West Binding · {zone:1417} Arathi Highlands · {spell:686} Shadow Bolt · {area:321} Hammerfall · {item:6265} Soul Shard · {spell:1120} Drain Soul
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile · Cresting Charms = {item:4481} Cresting Charm · Cresting Exiles = {npc:2761} Cresting Exile
	["The Burning Exiles (level 38-39), fire elementals at the {area:334} in western {zone:1417}, drop the coal about one time in three. The guide waits for level 39 first: below it they hit too hard to solo. They resist fire: {spell:686} and Corruption. The Cresting Charms from the Cresting Exiles near {area:321} finish one off once you have hurt it. Make a {item:6265} with {spell:1120} on the way."] = "{zone:1417} bölgesinin batısındaki {area:334} çemberinde bulunan ateş elementalleri Burning Exiles (38-39. seviye), yaklaşık üçte bir ihtimalle kömürü düşürür. Rehber önce 39. seviyeyi bekler: bunun altında tek başına yenilemeyecek kadar sert vururlar. Ateşe dirençlidirler: {spell:686} ve Corruption. {area:321} yakınındaki Cresting Exiles'tan çıkan Cresting Charm'lar, yaraladığın bir Exile'ın işini bitirir. Yolda {spell:1120} ile bir {item:6265} yap.",
	-- {item:6265} Soul Shard · {spell:1120} Drain Soul
	["{item:6265}: {spell:1120} on an Exile as it dies"] = "{item:6265}: bir Exile ölürken ona {spell:1120} kullan",

	-- Step 14: The Completed Robe
	-- {npc:6266} Menara Voidrender · {item:6265} Soul Shard
	["Back to {npc:6266} with the thread, the coals and a {item:6265}. Then wait beside her while she works the robe (do not attack her: the quest log calls it a kill), and speak to her again."] = "İplik, kömürler ve bir {item:6265} ile {npc:6266}'a dön. Sonra o cüppe üzerinde çalışırken yanında bekle (ona saldırma: görev günlüğü bunu öldürme olarak gösterir) ve onunla yeniden konuş.",
	-- {npc:6266} Menara Voidrender
	["Wait beside {npc:6266} while she finishes the robe"] = "{npc:6266} cüppeyi bitirirken yanında bekle",
}
