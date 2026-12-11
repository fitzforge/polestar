-- Turkish (trTR): the guide forever/alliance/dwarf/01-dun-morogh (forever/alliance/dwarf/01-dun-morogh.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Sten Stoutarm
	-- {area:77} Anvilmar · {npc:658} Sten Stoutarm
	["You start in front of {area:77}, the stone hall at the north end of the valley. {npc:658} waits outside the door."] = "Vadinin kuzey ucundaki taş salon {area:77}'ın önünde başlarsın. {npc:658} kapının dışında bekler.",

	-- Step 2: Young wolves
	["Young wolves"] = "Genç kurtlar",
	-- {area:77} Anvilmar
	["Ragged Young Wolves roam the snow just south of {area:77}."] = "Ragged Young Wolves, {area:77}'ın hemen güneyindeki karlarda dolaşır.",

	-- Step 3: Anvilmar
	-- {npc:658} Sten Stoutarm · {npc:895} Thorgas Grimson
	["{npc:658}: a rune for {npc:895}"] = "{npc:658}: {npc:895} için bir rün",
	-- {npc:658} Sten Stoutarm · {quest:98581} Archaic Rune
	["{npc:658}: read the {quest:98581}"] = "{npc:658}: {quest:98581}'u oku",
	-- {npc:713} Balir Frosthammer · {npc:658} Sten Stoutarm
	["{npc:713}, next to {npc:658}"] = "{npc:713}, {npc:658}'ın yanında",
	-- {npc:912} Thran Khorman
	["{npc:912}, the warrior trainer; inside"] = "{npc:912}, Warrior eğitmeni; içeride",
	-- {npc:926} Bromos Grummner
	["{npc:926}, the paladin trainer"] = "{npc:926}, Paladin eğitmeni",
	-- {npc:895} Thorgas Grimson
	["{npc:895}, the hunter trainer"] = "{npc:895}, Hunter eğitmeni",
	-- {npc:916} Solm Hargrin
	["{npc:916}, the rogue trainer"] = "{npc:916}, Rogue eğitmeni",
	-- {npc:837} Branstock Khalder
	["{npc:837}, the priest trainer"] = "{npc:837}, Priest eğitmeni",
	-- {npc:257446} Teo Hammerstorm · {area:77} Anvilmar
	["{npc:257446}, inside {area:77}"] = "{npc:257446}, {area:77} içinde",
	-- {area:77} Anvilmar
	["Inside {area:77}"] = "{area:77} içinde",
	-- {npc:460} Alamar Grimm · {area:77} Anvilmar
	["{npc:460}, inside {area:77}"] = "{npc:460}, {area:77} içinde",

	-- Step 4: The troggs
	["The troggs"] = "Trogg'lar",
	-- {area:77} Anvilmar
	-- plural, as words: Rockjaw Troggs = {npc:707} Rockjaw Trogg · Burly Rockjaw Troggs = {npc:724} Burly Rockjaw Trogg
	["Rockjaw Troggs and Burly Rockjaw Troggs dig all over the valley floor south of {area:77}."] = "Rockjaw Troggs ve Burly Rockjaw Troggs, {area:77}'ın güneyindeki vadi tabanının her yerinde kazı yapar.",

	-- Step 5: Back to Anvilmar
	-- {area:77} Anvilmar
	["Back to {area:77}"] = "{area:77}'a dön",
	-- {npc:8416} Felix Whindlebolt · {area:77} Anvilmar
	["{npc:8416}, by the door of {area:77}; inside"] = "{npc:8416}, {area:77} kapısının yanında; içeride",

	-- Step 6: Talin Keeneye
	-- {npc:714} Talin Keeneye · {item:10438} Felix's Box
	["{npc:714}'s camp is at the west end of the valley. {item:10438} lies in the snow south of it, his Chest by the troll cave and his Bucket of Bolts east of the cave: grab them as you pass."] = "{npc:714}'ın kampı vadinin batı ucundadır. {item:10438} kampın güneyindeki karların içinde, Chest'i trol mağarasının yanında, Bucket of Bolts'u da mağaranın doğusunda durur: geçerken topla.",

	-- Step 7: The boars
	["The boars"] = "Yaban domuzları",
	-- {npc:714} Talin Keeneye
	-- plural, as words: Small Crag Boars = {npc:708} Small Crag Boar
	["Small Crag Boars graze around {npc:714}'s camp and along the west side of the valley."] = "Small Crag Boars, {npc:714}'ın kampının çevresinde ve vadinin batı tarafı boyunca otlar.",

	-- Step 9: Grelin Whitebeard
	-- {npc:786} Grelin Whitebeard · {npc:12738} Nori Pridedrift
	["{npc:786} and {npc:12738} camp at the south-west edge of the valley, below the troll cave."] = "{npc:786} ve {npc:12738}, vadinin güneybatı kenarında, trol mağarasının aşağısında kamp kurmuştur.",

	-- Step 10: Coldridge Valley: kill these as you meet them
	-- {area:132} Coldridge Valley
	["{area:132}: kill these as you meet them"] = "{area:132}: karşına çıktıkça bunları öldür",
	-- {npc:786} Grelin Whitebeard
	-- plural, as words: Frostmane Troll Whelps = {npc:706} Frostmane Troll Whelp
	["Frostmane Troll Whelps fill the slopes south and east of {npc:786}'s camp."] = "Frostmane Troll Whelps, {npc:786} kampının güneyindeki ve doğusundaki yamaçları doldurur.",
	-- plural, as words: Feather Charms = {item:6753} Feather Charm · Frostmane Novices = {npc:946} Frostmane Novice
	["Feather Charms, from the Frostmane Novices"] = "Feather Charms, Frostmane Novices yaratıklarından",

	-- Step 11: Grelin Whitebeard
	-- {npc:12738} Nori Pridedrift · {npc:836} Durnan Furcutter · {area:77} Anvilmar
	["{npc:12738}: timed, five minutes to reach {npc:836} in {area:77}"] = "{npc:12738}: süreli; {area:77} içindeki {npc:836}'a ulaşmak için beş dakikan var",

	-- Step 12: Anvilmar
	-- {npc:836} Durnan Furcutter · {area:77} Anvilmar
	["The Scalding Mornbrew lasts five minutes: go straight north to {npc:836} inside {area:77}."] = "Scalding Mornbrew beş dakika sürer: doğruca kuzeye, {area:77} içindeki {npc:836}'a git.",
	-- {npc:836} Durnan Furcutter · {area:77} Anvilmar
	["{npc:836}, inside {area:77}; below ground"] = "{npc:836}, {area:77} içinde; yer altında",
	["Level 4 spells"] = "4. seviye büyüleri",
	-- {npc:8416} Felix Whindlebolt
	["{npc:8416}, at the door on the way out; inside"] = "{npc:8416}, çıkarken kapıda; içeride",
	["The troll cave"] = "Trol mağarası",

	-- Step 13: Grik'nir the Cold
	-- {npc:808} Grik'nir the Cold · {npc:786} Grelin Whitebeard
	["{npc:808} is inside the troll cave east of {npc:786}'s camp, not on the hill above it: go in at the mouth and follow the tunnel to the back."] = "{npc:808}, {npc:786} kampının doğusundaki trol mağarasının içindedir, üstündeki tepede değil: ağzından gir ve tüneli en arkaya kadar takip et.",
	-- {item:2004} Grelin Whitebeard's Journal
	["{item:2004}; below ground"] = "{item:2004}; yer altında",

	-- Step 14: Grelin Whitebeard
	-- {npc:12738} Nori Pridedrift
	["{npc:12738}, next to him"] = "{npc:12738}, onun yanında",
	-- plural, as words: Iceclaw Bear Pendants = {item:264356} Iceclaw Bear Pendant · Frostmane Troll Whelps = {npc:706} Frostmane Troll Whelp
	["Iceclaw Bear Pendants, from the Frostmane Troll Whelps on the slopes above the camp"] = "Iceclaw Bear Pendants, kampın yukarısındaki yamaçlarda bulunan Frostmane Troll Whelps yaratıklarından",

	-- Step 15: Grund and Gozwin
	-- {area:77} Anvilmar · {npc:2756} Grund Drokda · {npc:8416} Felix Whindlebolt · {npc:269075} Snow Leopard Prowler
	["Back north to {area:77} on the way to the tunnel: {npc:2756} stands by {npc:8416} at its door. Gozwin's camp is in the hills just north-west; the {npc:269075} (level 6) prowls around it."] = "Tünele giderken kuzeye, {area:77}'a dön: {npc:2756}, kapısında {npc:8416}'un yanında durur. Gozwin'in kampı hemen kuzeybatıdaki tepelerdedir; {npc:269075} (6. seviye) kampın etrafında sinsice dolaşır.",
	-- {npc:2756} Grund Drokda
	["{npc:2756}, inside"] = "{npc:2756}, içeride",
	-- {item:277976} Gozwin's Mechanic's Log
	["{item:277976}, in the camp"] = "{item:277976}, kampta",

	-- Step 16: Branstock Khalder
	-- {area:77} Anvilmar · {npc:786} Grelin Whitebeard · {npc:837} Branstock Khalder · {npc:1226} Maxan Anvol · {area:131} Kharanos
	["{area:77} is on the way north from {npc:786}'s camp to the tunnel: {npc:837}, the priest trainer inside, sends priests of level 5 to {npc:1226} in {area:131}."] = "{area:77}, {npc:786} kampından tünele giden kuzey yolunun üzerindedir: içerideki Priest eğitmeni {npc:837}, 5. seviyedeki Priest'leri {area:131}'taki {npc:1226}'a gönderir.",
	-- {npc:837} Branstock Khalder · {area:77} Anvilmar
	["{npc:837}, inside {area:77}"] = "{npc:837}, {area:77} içinde",

	-- Step 17: Call of Earth
	-- {npc:257446} Teo Hammerstorm · {area:77} Anvilmar · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth · {item:6656} Rough Quartz
	["Back to {npc:257446} in {area:77}. He gives you the {item:6635}: take the rubble-marked path that climbs west from the south of the valley to the Spirit Stone on the ridge, drink the Sapta beside it and speak to the {npc:5891}, then bring its {item:6656} back to Teo."] = "{area:77} içindeki {npc:257446} yanına dön. Sana {item:6635} verir: vadinin güneyinden batıya tırmanan, molozla işaretli patikayı izleyerek sırttaki Spirit Stone'a git, yanında Sapta'yı iç ve {npc:5891} ile konuş, sonra verdiği {item:6656} ile Teo'ya dön.",
	-- {item:6635} Earth Sapta
	["{item:6635}, beside the Spirit Stone"] = "{item:6635}, Spirit Stone'un yanında",
	-- {npc:257446} Teo Hammerstorm · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:257446}: {npc:5873} and your {item:5175}"] = "{npc:257446}: {npc:5873} ve sana ait {item:5175}",

	-- Step 18: The tunnel
	["The tunnel"] = "Tünel",
	-- {npc:1965} Mountaineer Thalos · {area:77} Anvilmar · {npc:6782} Hands Springsprocket
	["{npc:1965} guards the tunnel out of the valley, east of {area:77}; {npc:6782} stands beside him at its mouth."] = "{npc:1965}, {area:77}'ın doğusunda, vadiden çıkan tüneli korur; {npc:6782} tünelin ağzında, onun yanında durur.",

	-- Step 19: Kharanos
	-- {area:131} Kharanos · {npc:1252} Senir Whitebeard · {area:2102} Thunderbrew Distillery
	["Follow the road through the tunnel and north-east to {area:131}. Start outside: {npc:1252} and Eric's campfire are in front of the {area:2102}."] = "Yolu tünelin içinden geçip kuzeydoğuya, {area:131}'a kadar takip et. Dışarıdan başla: {npc:1252} ve Eric'in kamp ateşi {area:2102} önündedir.",

	-- Step 20: The Great Outdoors
	-- {npc:1241} Tognus Flintfire · {skill:129} First Aid · {npc:2326} Thamner Pol · {area:131} Kharanos · {area:189} Steelgrill's Depot · {npc:1700} Paxton Ganter · {area:137} Brewnall Village · {zone:1455} Ironforge
	["Sit by Eric's campfire (type /sit) and wait for the buff. With a profession learned, Eric also offers its Camping 101, which its trainer takes: blacksmithing with {npc:1241} and {skill:129} with {npc:2326} in {area:131}, mining and engineering at {area:189}, fishing with {npc:1700} by {area:137}, herbalism, skinning, leatherworking and tailoring in {zone:1455}. In {zone:1455} the alchemy and enchanting trainers give their own."] = "Eric'in kamp ateşinin yanına otur (/sit yaz) ve buff'ı bekle. Bir meslek öğrendiysen Eric o mesleğin Camping 101 görevini de verir; görevi o mesleğin eğitmeni alır: Blacksmithing için {npc:1241} ve {skill:129} için {npc:2326} {area:131}'ta; Mining ve Engineering {area:189}'da; Fishing için {npc:1700} {area:137} köyünün yanında; Herbalism, Skinning, Leatherworking ve Tailoring {zone:1455}'da. {zone:1455}'da Alchemy ve Enchanting eğitmenleri kendi görevlerini verir.",

	-- Step 21: Camping 101: First Aid
	-- {npc:2326} Thamner Pol · {skill:129} First Aid
	["{npc:2326} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} beceri seviyen 20 olunca {npc:2326} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:2326} Thamner Pol · {area:2102} Thunderbrew Distillery
	["{npc:265813}: for {npc:2326} in the {area:2102}"] = "{npc:265813}: {area:2102} içindeki {npc:2326} için",

	-- Step 22: Camping 101: Mining
	-- {npc:5392} Yarr Hammerstone · {skill:186} Mining
	["{npc:5392} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} beceri seviyen 20 olunca {npc:5392} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:5392} Yarr Hammerstone · {area:189} Steelgrill's Depot
	["{npc:265813}: for {npc:5392} at {area:189}"] = "{npc:265813}: {area:189}'daki {npc:5392} için",

	-- Step 23: Camping 101: Engineering
	-- {npc:1702} Bronk Guzzlegear · {skill:202} Engineering
	["{npc:1702} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} beceri seviyen 20 olunca {npc:1702} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:1702} Bronk Guzzlegear · {area:189} Steelgrill's Depot
	["{npc:265813}: for {npc:1702} at {area:189}"] = "{npc:265813}: {area:189}'daki {npc:1702} için",

	-- Step 24: Camping 101: Herbalism
	-- {npc:5137} Reyna Stonebranch · {skill:182} Herbalism
	["{npc:5137} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} beceri seviyen 20 olunca {npc:5137} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:5137} Reyna Stonebranch · {zone:1455} Ironforge
	["{npc:265813}: for {npc:5137} in {zone:1455}"] = "{npc:265813}: {zone:1455}'daki {npc:5137} için",

	-- Step 25: Camping 101: Skinning
	-- {npc:6291} Balthus Stoneflayer · {skill:393} Skinning
	["{npc:6291} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} beceri seviyen 20 olunca {npc:6291} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:6291} Balthus Stoneflayer · {zone:1455} Ironforge
	["{npc:265813}: for {npc:6291} in {zone:1455}"] = "{npc:265813}: {zone:1455}'daki {npc:6291} için",

	-- Step 26: Camping 101: Leatherworking
	-- {npc:1466} Gretta Finespindle · {skill:165} Leatherworking
	["{npc:1466} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} beceri seviyen 20 olunca {npc:1466} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:1466} Gretta Finespindle · {zone:1455} Ironforge
	["{npc:265813}: for {npc:1466} in {zone:1455}"] = "{npc:265813}: {zone:1455}'daki {npc:1466} için",

	-- Step 27: Camping 101: Tailoring
	-- {npc:1703} Uthrar Threx · {skill:197} Tailoring
	["{npc:1703} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} beceri seviyen 20 olunca {npc:1703} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:1703} Uthrar Threx · {zone:1455} Ironforge
	["{npc:265813}: for {npc:1703} in {zone:1455}"] = "{npc:265813}: {zone:1455}'daki {npc:1703} için",

	-- Step 28: Camping 101: Fishing
	-- {npc:1700} Paxton Ganter · {skill:356} Fishing
	["{npc:1700} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} beceri seviyen 20 olunca {npc:1700} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:1700} Paxton Ganter · {area:137} Brewnall Village
	["{npc:265813}: for {npc:1700} by {area:137}"] = "{npc:265813}: {area:137} köyünün yanındaki {npc:1700} için",

	-- Step 29: Kharanos
	-- {npc:1872} Tharek Blackstone · {npc:6806} Tannok Frosthammer · {npc:1226} Maxan Anvol · {npc:1267} Ragnar Thunderbrew · {npc:1699} Gremlock Pilsnor · {skill:185} Cooking
	["{npc:1872} works the forge west of the distillery.\nThen go in: {npc:6806}, the innkeeper, {npc:1226} and {npc:1267}. {npc:1699}'s {skill:185} lesson waits for the return with the ribs, when the copper is there for it."] = "{npc:1872} imalathanenin batısındaki demir ocağında çalışır.\nSonra içeri gir: hancı {npc:6806}, {npc:1226} ve {npc:1267}. {npc:1699}'un {skill:185} dersini kaburgalarla döndüğünde, bakır paran da yetiyorsa alırsın.",
	-- {npc:1241} Tognus Flintfire
	["{npc:1241}, below ground"] = "{npc:1241}, yer altında",
	-- {npc:6806} Tannok Frosthammer
	["{npc:6806}, inside"] = "{npc:6806}, içeride",
	-- {npc:1247} Innkeeper Belm
	["{npc:1247}, upstairs"] = "",
	-- {npc:1226} Maxan Anvol
	["{npc:1226}, upstairs"] = "{npc:1226}, üst katta",
	-- {npc:1226} Maxan Anvol · {npc:12427} Mountaineer Dolf · {area:131} Kharanos
	["{npc:1226}: heal {npc:12427} south of {area:131}"] = "{npc:1226}: {area:131}'un güneyindeki {npc:12427}'u iyileştir",
	["Last: some classes' trainers stand outside"] = "Son olarak: bazı sınıfların eğitmenleri dışarıda durur",

	-- Step 30: Camping 101: Blacksmithing
	-- {npc:1241} Tognus Flintfire · {skill:164} Blacksmithing
	["{npc:1241} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} beceri seviyen 20 olunca {npc:1241} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265813} Eric Brighthammer · {npc:1241} Tognus Flintfire
	["{npc:265813}: for {npc:1241}, in the cellar west of the distillery"] = "{npc:265813}: imalathanenin batısındaki mahzende bulunan {npc:1241} için",

	-- Step 31: Tognus Flintfire
	["talk to the trainer"] = "eğitmenle konuş",

	-- Step 32: Thamner Pol
	-- {npc:2326} Thamner Pol
	["{npc:2326}, inside the distillery"] = "{npc:2326}, imalathanenin içinde",

	-- Step 33: Steelgrill's Depot
	-- {area:131} Kharanos · {zone:1455} Ironforge
	["Follow the road north-east from {area:131} to the depot below the {zone:1455} road."] = "Yolu {area:131}'tan kuzeydoğuya, {zone:1455} yolunun aşağısındaki depoya kadar takip et.",
	-- {npc:1694} Loslor Rudge
	["{npc:1694}, beside him"] = "{npc:1694}, onun yanında",

	-- Step 34: Yarr Hammerstone
	-- {npc:5392} Yarr Hammerstone
	["{npc:5392}, at the depot"] = "{npc:5392}, depoda",

	-- Step 35: Bronk Guzzlegear
	-- {npc:1702} Bronk Guzzlegear · {npc:5392} Yarr Hammerstone
	["{npc:1702}, beside {npc:5392}"] = "{npc:1702}, {npc:5392}'un yanında",

	-- Step 36: Mountaineer Gretchen
	-- {area:136} Grizzled Den · {area:131} Kharanos · {area:137} Brewnall Village
	-- plural, as words: Elder Wendigos = {npc:271530} Elder Wendigo
	["Gretchen camps just outside the {area:136}, the wendigo cave south-west of {area:131}. The den comes after {area:137}, once its level 8 Elder Wendigos and Shamans are no longer above you."] = "Gretchen, {area:131}'un güneybatısındaki wendigo mağarası {area:136}'in hemen dışında kamp kurmuştur. Mağaraya {area:137} köyünden sonra, içindeki 8. seviye Elder Wendigos ve Shamans artık senden yüksek seviyede olmadığında gir.",

	-- Step 37: Rumbleshot's Ammo
	-- {object:176785} Ammo Crate · {npc:271546} Mountaineer Gretchen · {area:136} Grizzled Den
	["The {object:176785} sits next to {npc:271546}, south of the {area:136}."] = "{object:176785}, {area:136}'in güneyinde, {npc:271546}'ın yanında durur.",
	-- {item:13850} Rumbleshot's Ammo · {object:176785} Ammo Crate
	["{item:13850}: the {object:176785}"] = "{item:13850}: {object:176785}",

	-- Step 38: Rumbleshot's Ammo
	-- {npc:1243} Hegnar Rumbleshot
	["{npc:1243} camps south-west of it, by the road to Coldridge."] = "{npc:1243}, onun güneybatısında, Coldridge yolunun kenarında kamp kurmuştur.",

	-- Step 39: Dun Morogh: kill these as you meet them
	-- {area:1} Dun Morogh
	["{area:1}: kill these as you meet them"] = "{area:1}: karşına çıktıkça bunları öldür",
	-- {area:131} Kharanos
	-- plural, as words: Crag Boars = {npc:1125} Crag Boar · Young Black Bears = {npc:1128} Young Black Bear
	["Crag Boars and Young Black Bears roam the fields from Rumbleshot's camp north-east to {area:131} and the depot: kill them on the walk back."] = "Crag Boars ve Young Black Bears, Rumbleshot'ın kampından kuzeydoğuya, {area:131}'a ve depoya kadar uzanan tarlalarda dolaşır: dönüş yolunda öldür.",
	-- {item:2886} Crag Boar Rib · {area:131} Kharanos
	-- plural, as words: Crag Boars = {npc:1125} Crag Boar · Large Crag Boars = {npc:1126} Large Crag Boar
	["{item:2886}: Crag Boars and Large Crag Boars north-west of {area:131}"] = "",

	-- Step 40: Mountaineer Dolf
	-- {npc:12427} Mountaineer Dolf · {area:131} Kharanos · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12427} kneels wounded on the ridge between two low walls just south of {area:131}, across the road from the hunter pet trainer, on the walk back from Rumbleshot's camp. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Rank 1 of {spell:613} does not count."] = "{npc:12427}, {area:131}'un hemen güneyinde, iki alçak duvarın arasındaki sırtta yaralı halde diz çökmüş durumda; yolun karşısında Hunter pet eğitmeni var, Rumbleshot'ın kampından dönerken yolunun üstünde. Ona önce {spell:613} (Rank 2), ardından {spell:1243} kullan: {spell:613}'in Rank 1'i sayılmaz.",
	-- {npc:12427} Mountaineer Dolf
	["Heal and fortify {npc:12427}"] = "{npc:12427}: iyileştir ve güçlendir",

	-- Step 41: Thunderbrew Distillery
	-- {npc:1267} Ragnar Thunderbrew · {npc:1699} Gremlock Pilsnor · {skill:185} Cooking
	-- plural, as words: Crag Boars = {npc:1125} Crag Boar
	["Kill the Crag Boars on the way: their ribs drop before you have {npc:1267}'s quest and count toward it. Back in the distillery: {npc:1699} teaches {skill:185}, then the ribs go to {npc:1267}."] = "Yolda Crag Boar'ları öldür: {npc:1267}'nun görevini almadan önce düşen kaburgalar da göreve sayılır. İmalathaneye dönünce önce {npc:1699}'dan {skill:185} öğren, sonra kaburgaları {npc:1267}'ya ver.",
	-- {item:2894} Rhapsody Malt · {npc:1247} Innkeeper Belm
	["{item:2894}, from {npc:1247}; upstairs"] = "{item:2894}, {npc:1247}'den; üst katta",
	-- {npc:1699} Gremlock Pilsnor
	["{npc:1699}: Camping 101 asks you to learn it; below ground"] = "{npc:1699}: Camping 101 bunu öğrenmeni ister; yer altında",
	-- {npc:1226} Maxan Anvol · {item:16605} Friar's Robes of the Light
	["{npc:1226}, upstairs: {item:16605}"] = "{npc:1226}, üst katta: {item:16605}",

	-- Step 42: Kharanos and the depot
	-- {area:131} Kharanos
	["{area:131} and the depot"] = "{area:131} ve depo",
	-- {npc:1269} Razzle Sprysprocket · {area:131} Kharanos
	["The pilots stand at the depot; {npc:1269} is on the road back west, north of {area:131}."] = "Pilotlar depoda durur; {npc:1269} batıya dönüş yolunda, {area:131}'un kuzeyindedir.",
	-- {npc:1269} Razzle Sprysprocket
	["{npc:1269}, on the way back; below ground"] = "{npc:1269}, dönüş yolunda; yer altında",

	-- Step 43: Brewnall Village
	-- {area:137} Brewnall Village · {area:131} Kharanos · {npc:8508} Gretta Ganter · {npc:1374} Rejold Barleybrew · {npc:1375} Marleth Barleybrew
	["{area:137} sits on the lake west of {area:131}. {npc:8508}'s dock is the first stop; {npc:1374} and {npc:1375} are in the village beyond it."] = "{area:137} köyü, {area:131}'un batısındaki gölün kıyısındadır. İlk durak {npc:8508}'ın iskelesi; {npc:1374} ve {npc:1375} onun ötesindeki köydedir.",
	-- {npc:8508} Gretta Ganter
	["{npc:8508}, on the dock"] = "{npc:8508}, iskelede",

	-- Step 44: Brewnall: kill these as you meet them
	["Brewnall: kill these as you meet them"] = "Brewnall: karşına çıktıkça bunları öldür",
	-- {area:137} Brewnall Village
	-- plural, as words: Ice Claw Bears = {npc:1196} Ice Claw Bear · Elder Crag Boars = {npc:1127} Elder Crag Boar · Snow Leopards = {npc:1201} Snow Leopard
	["Ice Claw Bears, Elder Crag Boars and Snow Leopards roam the hills around the lake and {area:137}."] = "Ice Claw Bears, Elder Crag Boars ve Snow Leopards, gölün ve {area:137} köyünün çevresindeki tepelerde dolaşır.",

	-- Step 46: Grizzled Den
	-- {area:136} Grizzled Den · {area:131} Kharanos · {npc:271546} Mountaineer Gretchen · {npc:278166} Mountaineer Cornelius · {quest:98326} Frosthowl · {item:280426} Sack of Fish
	-- plural, as words: Elder Wendigos = {npc:271530} Elder Wendigo · Wendigo Shamans = {npc:271486} Wendigo Shaman
	["Back to the {area:136}, the wendigo cave south-west of {area:131} where {npc:271546} camps. Flintfire's shipments lie on the cave floor, {npc:278166} is missing deep inside, and {quest:98326} (level 9) keeps the {item:280426} at the back.\nCareful: Wendigos, Elder Wendigos and Wendigo Shamans (up to level 8) stand close together inside the cave, so fights easily pull several at once; drawing them out one at a time with ranged attacks avoids this."] = "{npc:271546}'ın kamp kurduğu, {area:131}'un güneybatısındaki wendigo mağarası {area:136}'e dön. Flintfire'ın sevkiyatları mağaranın zemininde durur, {npc:278166} mağaranın derinliklerinde kaybolmuş, {item:280426} ise en arkadaki {quest:98326}'da (9. seviye).\nDikkat: Wendigos, Elder Wendigos ve Wendigo Shamans (8. seviyeye kadar) mağarada birbirine yakın durur, bu yüzden kolayca birkaçını birden çekersin; menzilli saldırıyla teker teker dışarı çekersen bunu önlersin.",
	-- {item:280426} Sack of Fish · {quest:98326} Frosthowl
	["{item:280426}: {quest:98326}, at the back"] = "{item:280426}: {quest:98326}, en arkada",

	-- Step 48: Kharanos
	-- {npc:1252} Senir Whitebeard · {area:2102} Thunderbrew Distillery · {npc:1241} Tognus Flintfire · {npc:1373} Jarven Thunderbrew · {item:2686} Thunder Ale · {npc:1247} Innkeeper Belm · {spell:8553} Barleybrew Scalder
	["{npc:1252} stands by Eric's campfire in front of the {area:2102}; {npc:1241} is in the cellar west of it. {npc:1373} guards the {item:2686} barrels in the distillery basement. Buy a {item:2686} from {npc:1247}, click the guarded barrel, then hand the ale to {npc:1373} from his quest window (there is no quest to accept); after that, the unguarded barrel takes the {spell:8553}."] = "{npc:1252}, {area:2102} önündeki Eric'in kamp ateşinin yanında durur; {npc:1241} onun batısındaki mahzendedir. {npc:1373}, imalathanenin bodrumunda {item:2686} fıçılarını korur. {npc:1247}'den bir {item:2686} satın al, korunan fıçıya tıkla, sonra birayı {npc:1373} ile konuşup görev penceresinden ver (kabul edilecek bir görev yoktur); ardından {spell:8553}'ı korunmasız fıçıya koyabilirsin.",
	-- {item:2686} Thunder Ale · {npc:1247} Innkeeper Belm
	["{item:2686}, from {npc:1247} in the distillery; upstairs"] = "{item:2686}, imalathanedeki {npc:1247}'den; üst katta",
	-- {object:269} Guarded Thunder Ale Barrel
	["The {object:269} in the basement"] = "Bodrumdaki {object:269}",
	-- {npc:1373} Jarven Thunderbrew
	["{npc:1373}, beside the barrel; below ground"] = "{npc:1373}, fıçının yanında; yer altında",
	-- {object:270} Unguarded Thunder Ale Barrel
	["The {object:270} in the distillery; below ground"] = "İmalathanedeki {object:270}; yer altında",

	-- Step 49: Shimmerweed
	-- {item:2676} Shimmerweed · {area:802} Shimmer Ridge · {area:131} Kharanos
	-- plural, as words: Frostmane Seers = {npc:1397} Frostmane Seer
	["The {item:2676} grows in baskets up on {area:802}, the snowy slope north of the road between {area:131} and Brewnall: climb from the road west of {area:131}. The Frostmane Seers camped on the ridge drop it too."] = "{item:2676}, {area:131} ile Brewnall arasındaki yolun kuzeyinde kalan karlı yamaç {area:802} üzerinde sepetlerde yetişir: {area:131}'un batısındaki yoldan yukarı tırman. Sırtta kamp kurmuş Frostmane Seers de onu düşürür.",

	-- Step 52: The Gnomeregan road
	-- {area:133} Gnomeregan
	["The {area:133} road"] = "{area:133} yolu",
	-- {area:133} Gnomeregan · {area:137} Brewnall Village · {area:135} Frostmane Hold
	-- plural, as words: Leper Gnomes = {npc:1211} Leper Gnome
	["Leper Gnomes wander the {area:133} road north of {area:137} and carry the cogs and gears. {area:135} comes next, in the hills south-west of the village.\nCareful: the Leper Gnomes (8-10) walk the road in twos and threes, and many players died here: pull them one at a time."] = "Leper Gnomes, {area:137} köyünün kuzeyindeki {area:133} yolunda dolaşır ve çarklarla dişlileri taşır. Sırada köyün güneybatısındaki tepelerde bulunan {area:135} var.\nDikkat: Leper Gnomes (8-10) yolda ikişer üçer yürür ve burada birçok oyuncu öldü: onları teker teker çek.",
	-- {item:3083} Restabilization Cog
	-- plural, as words: Leper Gnomes = {npc:1211} Leper Gnome
	["{item:3083}: Leper Gnomes"] = "{item:3083}: Leper Gnomes",
	-- {item:3084} Gyromechanic Gear
	-- plural, as words: Leper Gnomes = {npc:1211} Leper Gnome
	["{item:3084}: Leper Gnomes"] = "{item:3084}: Leper Gnomes",

	-- Step 53: Frostmane Hold
	-- {area:135} Frostmane Hold · {area:137} Brewnall Village
	-- plural, as words: Frostmane Hideskinners = {npc:1122} Frostmane Hideskinner
	["{area:135} is the troll cave in the hills south-west of {area:137}. Kill Headhunters at its mouth, then walk through the cave to its far end: Fully explore {area:135} ticks only in there, not on the hill above it.\nCareful: the Frostmane Hideskinners inside the Hold are level 9-10 and stand in pairs: pull them one at a time back to the mouth."] = "{area:135}, {area:137} köyünün güneybatısındaki tepelerde bulunan trol mağarasıdır. Ağzında Headhunters öldür, sonra mağaranın içinden en uç noktasına kadar yürü: Fully explore {area:135} hedefi yalnızca orada tamamlanır, üstündeki tepede değil.\nDikkat: mağaradaki Frostmane Hideskinners 9-10. seviyededir ve ikişer durur: onları teker teker mağara ağzına doğru çek.",
	-- {npc:1123} Frostmane Headhunter
	["{npc:1123}, below ground"] = "{npc:1123}, yer altında",

	-- Step 54: Tundra MacGrann
	-- {npc:1266} Tundra MacGrann · {area:801} Chill Breeze Valley · {area:131} Kharanos · {npc:1271} Old Icebeard
	["{npc:1266} camps in {area:801}, south of the road back east from Brewnall to {area:131}. His meats are in the locker in {npc:1271}'s cave, east of his camp. {npc:1271} is an elite yeti: wait out of sight until he wanders off on his patrol, then take the meats and leave before he comes back. You don't need to fight him."] = "{npc:1266}, Brewnall'dan doğuya, {area:131}'a dönen yolun güneyinde, {area:801} vadisinde kamp kurmuştur. Etleri, kampının doğusundaki {npc:1271} mağarasında bulunan dolaptadır. {npc:1271} elit bir yetidir: devriyesine çıkana kadar görünmeden bekle, sonra etleri al ve o geri gelmeden ayrıl. Onunla dövüşmen gerekmez.",
	-- {item:2667} MacGrann's Dried Meats
	["{item:2667}: the meat locker; below ground"] = "{item:2667}: et dolabı; yer altında",

	-- Step 55: Kharanos
	-- {area:131} Kharanos · {npc:1252} Senir Whitebeard · {quest:287} Frostmane Hold · {npc:1269} Razzle Sprysprocket
	-- plural, as words: Ice Claw Bears = {npc:1196} Ice Claw Bear · Snow Leopards = {npc:1201} Snow Leopard · Large Crag Boars = {npc:1126} Large Crag Boar
	["Back east through {area:131}: {npc:1252} by Eric's campfire takes the {quest:287} report, and {npc:1269} the cogs and gears. The Shaman quest here waits for level 10: a Shaman still short of it finishes on the Ice Claw Bears (7-8), Snow Leopards and Large Crag Boars in the fields just south of {area:131}."] = "{area:131} üzerinden doğuya dön: Eric'in kamp ateşinin yanındaki {npc:1252} {quest:287} raporunu, {npc:1269} ise çarkları ve dişlileri alır. Buradaki Shaman görevi 10. seviyede açılır: Shaman'san ve henüz 10 olmadıysan, eksiğini {area:131}'un hemen güneyindeki tarlalarda Ice Claw Bears (7-8), Snow Leopards ve Large Crag Boars keserek tamamla.",
	-- {npc:1252} Senir Whitebeard · {npc:1274} Senator Barin Redstone · {zone:1455} Ironforge
	["{npc:1252}: {npc:1274} in {zone:1455} takes it"] = "{npc:1252}: {zone:1455}'daki {npc:1274} teslim alır",
	-- {npc:1269} Razzle Sprysprocket
	["{npc:1269}, below ground"] = "{npc:1269}, yer altında",
	-- {npc:258113} Ingrid Dunwald · {npc:257597} Bruegs Kindleborn
	["{npc:258113}: {npc:257597} by the South Gate takes it"] = "{npc:258113}: South Gate'in yanındaki {npc:257597} teslim alır",

	-- Step 56: Steelgrill's Depot
	-- {area:131} Kharanos · {area:1} Dun Morogh
	["Follow the road north-east from {area:131} to the depot: the whole east of {area:1} is one sweep from here."] = "Yolu {area:131}'tan kuzeydoğuya, depoya kadar takip et: {area:1}'un bütün doğusu buradan tek bir turda gezilir.",
	-- {npc:1377} Pilot Stonegear
	["{npc:1377}, beside him"] = "{npc:1377}, onun yanında",

	-- Step 57: Misty Pine Refuge
	-- {area:138} Misty Pine Refuge
	["Follow the road east past the depot to {area:138}."] = "Yolu depoyu geçerek doğuya, {area:138}'e kadar takip et.",

	-- Step 58: Firewood
	["Firewood"] = "Yakacak odun",
	["The firewood lies in the snow around the frozen lake by the refuge."] = "Yakacak odunlar sığınağın yanındaki donmuş gölün çevresinde, karların içinde durur.",

	-- Step 60: Minor Ice Elemental on the way
	-- {npc:276003} Minor Ice Elemental
	["{npc:276003} on the way"] = "Yolda {npc:276003}",
	-- {npc:276003} Minor Ice Elemental · {npc:1253} Father Gavin
	["{npc:276003} along the way to {npc:1253}"] = "{npc:1253}'e giderken yol boyunca {npc:276003}",

	-- Step 61: Misty Pine Refuge: kill these as you meet them
	-- {area:138} Misty Pine Refuge
	["{area:138}: kill these as you meet them"] = "{area:138}: karşına çıktıkça bunları öldür",
	-- {quest:99160} Rime's Wrath
	-- plural, as words: Minor Ice Elementals = {npc:276003} Minor Ice Elemental
	["The three rifles lie in the snow around the frozen lake by the refuge. Minor Ice Elementals drift around the lake and along the way: kill them as you go for {quest:99160}.\nFinish off the Minor Ice Elementals around the small lake just west of the refuge if you are still short."] = "Üç tüfek sığınağın yanındaki donmuş gölün çevresinde, karların içinde durur. Minor Ice Elementals gölün çevresinde ve yol boyunca dolaşır: {quest:99160} için ilerlerken onları öldür.\nHâlâ eksiğin varsa sığınağın hemen batısındaki küçük gölün çevresinde dolaşan Minor Ice Elementals ile bitir.",
	-- {npc:276003} Minor Ice Elemental
	["{npc:276003}, around the small lake"] = "{npc:276003}, küçük gölün çevresinde",

	-- Step 63: Avala's Core
	-- {item:286325} Avala's Core
	["{item:286325} is by the frozen lake, among the ice elementals."] = "{item:286325}, donmuş gölün yanında, buz elementallerinin arasındadır.",

	-- Step 66: Taming the Beast
	-- {item:15908} Taming Rod · {area:131} Kharanos
	-- plural, as words: Large Crag Boars = {npc:1126} Large Crag Boar · Snow Leopards = {npc:1201} Snow Leopard · Ice Claw Bears = {npc:1196} Ice Claw Bear
	["Each of Grif Wildheart's quests comes with a {item:15908} for the beast he names, and the rod goes back to him at the {area:131} smithy. Large Crag Boars, Snow Leopards and Ice Claw Bears all roam the fields just south and east of {area:131}."] = "Grif Wildheart'ın her görevi, adını verdiği hayvan için bir {item:15908} ile gelir; çubuk da {area:131} demirhanesinde ona geri götürülür. Large Crag Boar, Snow Leopard ve Ice Claw Bear'lar {area:131}'un hemen güneyindeki ve doğusundaki tarlalarda dolaşır.",
	-- {npc:1231} Grif Wildheart
	["{npc:1231}, at the smithy"] = "{npc:1231}, demirhanede",
	-- {npc:1126} Large Crag Boar · {item:15908} Taming Rod
	["{npc:1126}: tame it with the {item:15908}"] = "{npc:1126}: {item:15908} ile evcilleştir",
	-- {npc:1201} Snow Leopard · {item:15908} Taming Rod
	["{npc:1201}: tame it with the {item:15908}"] = "{npc:1201}: {item:15908} ile evcilleştir",
	-- {npc:1196} Ice Claw Bear · {item:15908} Taming Rod
	["{npc:1196}: tame it with the {item:15908}"] = "{npc:1196}: {item:15908} ile evcilleştir",
	-- {npc:10090} Belia Thundergranite · {zone:1455} Ironforge
	["{npc:10090} in {zone:1455} takes it"] = "{zone:1455}'daki {npc:10090} teslim alır",

	-- Step 69: Earthseer Farsen
	-- {area:134} Gol'Bolar Quarry
	["Farsen camps on the ridge overlooking the {area:134} from the west. Talk to him for his farsight."] = "Farsen, {area:134}'ye batıdan bakan sırtta kamp kurmuştur. Uzak görüşü için onunla konuş.",

	-- Step 72: Gol'Bolar Quarry
	["The quarry lies just east of Farsen's ridge."] = "Taş ocağı, Farsen'in sırtının hemen doğusundadır.",
	-- {npc:1977} Senator Mehr Stonehallow
	["{npc:1977}, in the quarry"] = "{npc:1977}, taş ocağında",
	-- {npc:1698} Frast Dokner
	["{npc:1698}: blacksmiths only"] = "{npc:1698}: yalnızca Blacksmithing yapanlar",

	-- Step 73: The quarry troggs
	["The quarry troggs"] = "Taş ocağı trogg'ları",
	-- {item:268548} Empty Powder Keg
	-- plural, as words: Rockjaw Skullthumpers = {npc:1115} Rockjaw Skullthumper
	["Rockjaw Skullthumpers, Bonesnappers and Ambushers share the quarry and the slopes north of it; the Ambushers drop the {item:268548}."] = "Rockjaw Skullthumpers, Bonesnappers ve Ambushers taş ocağını ve kuzeyindeki yamaçları paylaşır; {item:268548} Ambushers yaratıklarından düşer.",

	-- Step 76: Helm's Bed Lake
	-- {area:212} Helm's Bed Lake · {quest:95214} Stolen Blasting Powder · {item:274268} Dark Iron Map
	-- plural, as words: Rockjaw Ambushers = {npc:1116} Rockjaw Ambusher · Rockjaw Backbreakers = {npc:1118} Rockjaw Backbreaker
	["Rockjaw Ambushers by {area:212}, north of the quarry, and Rockjaw Backbreakers further east drop the {quest:95214}. Dark Iron Spies sneak around the lake shore east of the quarry; one of them drops the {item:274268}."] = "Taş ocağının kuzeyindeki {area:212} yanında bulunan Rockjaw Ambushers ve daha doğudaki Rockjaw Backbreakers {quest:95214} düşürür. Dark Iron Spies, taş ocağının doğusundaki göl kıyısında sinsice dolaşır; içlerinden biri {item:274268} düşürür.",

	-- Step 77: Dun Morogh: kill these as you meet them
	-- {item:2770} Copper Ore
	-- plural, as words: Snow Leopards = {npc:1201} Snow Leopard · Copper Bars = {item:2840} Copper Bar
	["Snow Leopards and boars roam the snow between the ranch and the quarry. Blacksmiths: Copper Bars come from smelting {item:2770} or the trade vendors."] = "Snow Leopards ve yaban domuzları çiftlik ile taş ocağı arasındaki karlarda dolaşır. Blacksmithing yapanlar: Copper Bar, {item:2770} eritilerek ya da meslek malzemesi satıcılarından elde edilir.",

	-- Step 81: Protecting the Herd
	-- {npc:1388} Vagash · {area:38} Loch Modan
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:1388} is a level 12 elite: take him on with a group. Alone, skip it: the {area:38} quests ahead make up the experience."] = "Bunlar elit yaratıklardır: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:1388} 12. seviye bir elittir: onunla grupla dövüş. Yalnızsan atla: ilerideki {area:38} görevleri aradaki XP'yi telafi eder.",
	["Below ground"] = "Yer altında",

	-- Step 82: Amberstill Ranch
	-- {zone:1455} Ironforge
	["On the road back west to {zone:1455}."] = "Batıya, {zone:1455}'a dönüş yolunda.",

	-- Step 84: North Gate Outpost
	-- {area:808} North Gate Outpost · {npc:1960} Pilot Hammerfoot · {area:38} Loch Modan
	["Follow the road east and take its northern fork to the {area:808}: {npc:1960} waits there, and the dwarven corpse lies up the pass to the west of him. The South Gate and its tunnel into {area:38} come next, down the road to the south."] = "Yolu doğuya takip et ve kuzey çatalından {area:808}'a git: {npc:1960} orada bekler, cüce cesedi de onun batısındaki geçidin yukarısındadır. Sırada, güneye inen yolun üzerinde South Gate ve {area:38}'a giden tüneli var.",

	-- Step 85: South Gate Outpost
	-- {area:806} South Gate Outpost · {area:38} Loch Modan
	["Back south down the road to the {area:806} at the {area:38} tunnel."] = "Yoldan güneye, {area:38} tünelinin yanındaki {area:806}'a geri dön.",

	-- Step 86: Bruegs Kindleborn
	-- {npc:257597} Bruegs Kindleborn · {area:806} South Gate Outpost
	["{npc:257597} waits in a cave above the farm north-west of the {area:806}; the path up starts behind the farm."] = "{npc:257597}, {area:806}'un kuzeybatısındaki çiftliğin yukarısında bir mağarada bekler; yukarı çıkan patika çiftliğin arkasından başlar.",

	-- Step 88: Braldir Ashmantle
	-- {area:38} Loch Modan · {npc:257808} Braldir Ashmantle
	["Go through the tunnel into {area:38}. Just past it, a path marked by stones climbs the hills on the right of the road north to {npc:257808}'s camp."] = "Tünelden geçip {area:38}'a gir. Hemen ötesinde, taşlarla işaretli bir patika yolun sağındaki tepelere tırmanarak kuzeye, {npc:257808} kampına çıkar.",

	-- Step 89: The tunnel post
	["The tunnel post"] = "Tünel karakolu",
	-- {area:38} Loch Modan · {npc:1089} Mountaineer Cobbleflint · {npc:1092} Captain Rugelfuss
	["East through the South Gate tunnel into {area:38}. {npc:1089} and {npc:1092} stand at the dwarven post just past it."] = "South Gate tünelinden doğuya, {area:38}'a geç. {npc:1089} ve {npc:1092} tünelin hemen ötesindeki cüce karakolunda durur.",

	-- Step 90: Stonesplinter troggs
	["Stonesplinter troggs"] = "Stonesplinter trogg'ları",
	-- plural, as words: Stonesplinter Scouts = {npc:1162} Stonesplinter Scout
	["North of the post, west of the road: the Stonesplinter troggs and scouts camp in the hills. Both drop the Trogg Stone Teeth.\nCareful: pull the Stonesplinter Scouts and Troggs one at a time. Stay at the north edge of the valley; Headsplitter patrols the deeper camps."] = "Karakolun kuzeyinde, yolun batısında: Stonesplinter trogg'ları ve izcileri tepelerde kamp kurmuştur. İkisi de Trogg Stone Teeth düşürür.\nDikkat: Stonesplinter Scouts ve Troggs yaratıklarını teker teker çek. Vadinin kuzey kenarında kal; Headsplitter daha derindeki kamplarda devriye gezer.",

	-- Step 91: Linen for John Turner
	-- {npc:6175} John Turner
	["Linen for {npc:6175}"] = "{npc:6175} için Linen",
	-- {item:2589} Linen Cloth · {npc:6175} John Turner · {zone:1455} Ironforge
	-- plural, as words: Stonesplinter Troggs = {npc:1161} Stonesplinter Trogg
	["Keep ten {item:2589} for {npc:6175} in {zone:1455}. Finish your stack here on the same Stonesplinter Troggs and Scouts; stay in the north camps."] = "{zone:1455}'daki {npc:6175} için 10 {item:2589} sakla. Eksiğini burada aynı Stonesplinter Troggs ve Scouts'u keserek tamamla; kuzeydeki kamplarda kal.",

	-- Step 92: Back to the tunnel post
	["Back to the tunnel post"] = "Tünel karakoluna dön",

	-- Step 93: Thelsamar
	-- {area:144} Thelsamar · {npc:1340} Mountaineer Kadrell · {npc:1963} Vidra Hearthstove · {area:2101} Stoutlager Inn · {npc:1681} Brock Stoneseeker · {npc:1572} Thorgrum Borrelson
	["North up the road to {area:144}. {npc:1340} walks the road through town, {npc:1963} stands outside the {area:2101}, {npc:1681} on the east side of town; {npc:1572} keeps the gryphons."] = "Yoldan kuzeye, {area:144}'a git. {npc:1340} kasabadan geçen yolda dolaşır, {npc:1963} {area:2101}'in dışında, {npc:1681} kasabanın doğu tarafında durur; {npc:1572} grifonlarla ilgilenir.",
	-- {npc:1572} Thorgrum Borrelson
	["{npc:1572}, the gryphon master"] = "{npc:1572}, grifon ustası",
	-- {npc:1572} Thorgrum Borrelson · {npc:4256} Golnir Bouldertoe · {zone:1455} Ironforge
	["{npc:1572}: for {npc:4256} in {zone:1455}"] = "{npc:1572}: {zone:1455}'daki {npc:4256} için",

	-- Step 94: The west hills and the Algaz Station
	-- {area:925} Algaz Station
	["The west hills and the {area:925}"] = "Batı tepeleri ve {area:925}",
	-- {npc:1343} Mountaineer Stormpike · {area:925} Algaz Station
	-- plural, as words: Elder Black Bears = {npc:1186} Elder Black Bear · Mountain Boars = {npc:1190} Mountain Boar · Forest Lurkers = {npc:1195} Forest Lurker
	["North through the hills west of the road to {npc:1343} at the {area:925}. The Tunnel Rat kobolds dig in the hills on the way; Elder Black Bears, Mountain Boars and Forest Lurkers roam the same ground."] = "Yolun batısındaki tepelerden kuzeye, {area:925}'daki {npc:1343} yanına git. Yol üzerindeki tepelerde Tunnel Rat kobold'ları kazı yapar; Elder Black Bears, Mountain Boars ve Forest Lurkers da aynı arazide dolaşır.",
	-- {item:3110} Tunnel Rat Ear
	["{item:3110}: Tunnel Rat kobolds"] = "{item:3110}: Tunnel Rat kobold'ları",
	-- {item:3172} Boar Intestines
	-- plural, as words: Mountain Boars = {npc:1190} Mountain Boar
	["{item:3172}: Mountain Boars"] = "{item:3172}: Mountain Boars",
	-- {item:3173} Bear Meat
	-- plural, as words: Elder Black Bears = {npc:1186} Elder Black Bear
	["{item:3173}: Elder Black Bears"] = "{item:3173}: Elder Black Bears",
	-- {item:3174} Spider Ichor · {area:144} Thelsamar
	-- plural, as words: Forest Lurkers = {npc:1195} Forest Lurker
	["{item:3174}: Forest Lurkers west of {area:144}"] = "",
	-- {npc:5413} Furen Longbeard · {zone:1453} Stormwind
	["{npc:5413} in {zone:1453} takes it"] = "{zone:1453}'deki {npc:5413} teslim alır",

	-- Step 95: Silver Stream Mine
	-- {item:5026} Fire Tar
	-- plural, as words: Tunnel Rat Geomancers = {npc:1174} Tunnel Rat Geomancer
	["East along the hills to the mine at the north end of the loch: the Miners' League crates sit in its tunnels, among more Tunnel Rats. Shamans: the Tunnel Rat Geomancers (level 12-13) here carry the {item:5026}.\nCareful: the Tunnel Rat Geomancers (12-13) cast from range in the narrow tunnels: pull them one at a time."] = "Tepeler boyunca doğuya, gölün kuzey ucundaki madene git: Miners' League sandıkları madenin tünellerinde, başka Tunnel Rat'ların arasında durur. Shaman'lar: buradaki Tunnel Rat Geomancers (12-13. seviye) {item:5026} taşır.\nDikkat: Tunnel Rat Geomancers (12-13) dar tünellerde uzaktan büyü yapar: onları teker teker çek.",
	-- {item:2640} Miners' Gear
	["{item:2640}, from the crates"] = "{item:2640}, sandıklardan",
	-- {item:5026} Fire Tar
	-- plural, as words: Tunnel Rat Geomancers = {npc:1174} Tunnel Rat Geomancer
	["{item:5026}: Tunnel Rat Geomancers"] = "{item:5026}: Tunnel Rat Geomancers",

	-- Step 96: Back to the Algaz Station
	-- {area:925} Algaz Station
	["Back to the {area:925}"] = "{area:925}'a dön",

	-- Step 97: Thelsamar
	-- {area:144} Thelsamar · {npc:1340} Mountaineer Kadrell
	["South down the road to {area:144}, finishing the ears, meat and ichor on the way. {npc:1340} walks the road through town."] = "Kulakları, eti ve ichor'u yolda tamamlayarak yoldan güneye, {area:144}'a in. {npc:1340} kasabadan geçen yolda dolaşır.",

	-- Step 98: The Reagent Pouch
	-- {item:6652} Reagent Pouch
	["The {item:6652}"] = "{item:6652}",
	-- {area:923} Stonesplinter Valley
	-- plural, as words: Stonesplinter Seers = {npc:1166} Stonesplinter Seer
	["South down the road past the tunnel post into {area:923}: the Stonesplinter Seers (level 13-14) stand among the troggs in its middle. Stay out of the far south end, where Shamans and Bonesnappers (level 15-16) camp, and keep clear of Headsplitter (15) on his walk. The Seers come with other troggs and cast from range: pull one at a time."] = "Yoldan güneye, tünel karakolunu geçip {area:923}'ye git: Stonesplinter Seers (13-14. seviye) vadinin ortasında trogg'ların arasında durur. Shamans ve Bonesnappers (15-16. seviye) yaratıklarının kamp kurduğu en güney uçtan uzak dur, devriye gezen Headsplitter'a (15) da yaklaşma. Seers diğer trogg'larla birlikte gelir ve uzaktan büyü yapar: teker teker çek.",
	-- {item:6652} Reagent Pouch
	-- plural, as words: Stonesplinter Seers = {npc:1166} Stonesplinter Seer
	["{item:6652}: Stonesplinter Seers"] = "{item:6652}: Stonesplinter Seers",

	-- Step 99: The Fire Spirit Stone
	["The Fire Spirit Stone"] = "Fire Spirit Stone",
	-- {npc:257808} Braldir Ashmantle · {item:6636} Fire Sapta · {npc:5893} Minor Manifestation of Fire · {item:6655} Glowing Ember · {object:61934} Brazier of the Dormant Flame
	["Back north to {npc:257808}'s camp above the tunnel. {npc:257808} gives you the {item:6636}. Climb to the peak above his camp, drink the Sapta beside the Spirit Stone and defeat the {npc:5893}, then place its {item:6655} in the {object:61934}, atop the Shrine of Eternal Flame."] = "Kuzeye, tünelin yukarısındaki {npc:257808} kampına dön. {npc:257808} sana {item:6636} verir. Kampının yukarısındaki zirveye tırman, Spirit Stone'un yanında Sapta'yı iç ve {npc:5893}'ı yen, sonra düşürdüğü {item:6655}'ı Shrine of Eternal Flame'in tepesindeki {object:61934}'e koy.",
	-- {item:6636} Fire Sapta
	["{item:6636}, beside the Spirit Stone"] = "{item:6636}, Spirit Stone'un yanında",

	-- Step 100: Back to Bruegs Kindleborn
	-- {npc:257597} Bruegs Kindleborn
	["Back to {npc:257597}"] = "{npc:257597}'a dön",
	-- {npc:257597} Bruegs Kindleborn · {zone:1455} Ironforge
	["Back through the tunnel to {npc:257597}' cave above the farm, then west along the road to {zone:1455}."] = "Tünelden geçip çiftliğin yukarısındaki {npc:257597}'un mağarasına dön, sonra yol boyunca batıya, {zone:1455}'a git.",
	-- {npc:257597} Bruegs Kindleborn · {npc:2523} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:257597}: {npc:2523}, your {item:5176} and the {item:263412}"] = "{npc:257597}: {npc:2523}, sana ait {item:5176} ve {item:263412}",

	-- Step 101: Golnir Bouldertoe
	-- {npc:4256} Golnir Bouldertoe · {object:32372} Great Forge · {npc:1573} Gryth Thurden · {area:144} Thelsamar
	["{npc:4256} works at the {object:32372}'s north end, and {npc:1573} keeps the gryphons in the {object:32372}, where the flight from {area:144} lands."] = "{npc:4256} {object:32372}'un kuzey ucunda çalışır, {npc:1573} ise {area:144}'dan gelen uçuşun indiği {object:32372}'da grifonlarla ilgilenir.",
	-- {npc:4256} Golnir Bouldertoe · {object:32372} Great Forge
	["{npc:4256}, in the {object:32372}"] = "{npc:4256}, {object:32372}'da",
	-- {npc:1573} Gryth Thurden · {object:32372} Great Forge
	["{npc:1573}, the gryphon master in the {object:32372}"] = "{npc:1573}, {object:32372}'daki grifon ustası",

	-- Step 104: Gretta Finespindle
	-- {npc:1466} Gretta Finespindle · {npc:6291} Balthus Stoneflayer · {quest:96031} Camping 101: Leatherworking
	["{npc:1466}, beside {npc:6291}: {quest:96031}"] = "{npc:1466}, {npc:6291}'ın yanında: {quest:96031}",

	-- Step 106: Camping 101: Alchemy
	-- {npc:1246} Vosur Brakthel · {skill:171} Alchemy
	["{npc:1246} gives it and takes it back once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:1246} görevi verir ve {skill:171} beceri seviyen 20 olunca geri alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 107: Vosur Brakthel
	-- {npc:1246} Vosur Brakthel
	["{npc:1246}, who gave it"] = "Görevi veren {npc:1246}",

	-- Step 108: Camping 101: Enchanting
	-- {npc:11065} Thonys Pillarstone · {skill:333} Enchanting
	["{npc:11065} gives it and takes it back once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11065} görevi verir ve {skill:333} beceri seviyen 20 olunca geri alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 109: Thonys Pillarstone
	-- {npc:11065} Thonys Pillarstone
	["{npc:11065}, who gave it"] = "Görevi veren {npc:11065}",

	-- Step 110: Tinker Town
	-- {object:32372} Great Forge · {object:171524} Tinker Town · {object:660964} Misplaced Packages · {object:32383} Forlorn Cavern · {object:32362} Mystic Ward · {object:171709} High Seat · {object:32359} Military Ward
	["East from the {object:32372} into {object:171524}: the {object:660964} lie by its mailbox. From here the guide goes once round the city: north to the {object:32383}, west to the {object:32362}, south through the Commons to the {object:171709}, east through the {object:32359} and back to {object:171524} for the tram."] = "{object:32372}'dan doğuya, {object:171524}'a git: {object:660964} posta kutusunun yanında durur. Rehber buradan şehri bir tur dolaşır: kuzeye {object:32383}'a, batıya {object:32362}'a, Commons'tan geçip güneye {object:171709}'e, doğuya {object:32359}'a, tram için de yeniden {object:171524}'a.",
	-- {object:660964} Misplaced Packages · {object:171524} Tinker Town
	["{object:660964}, by the mailbox in {object:171524}"] = "{object:660964}, {object:171524}'daki posta kutusunun yanında",

	-- Step 111: Forlorn Cavern
	-- {object:32372} Great Forge · {npc:258098} Eldrun Stormbreaker · {object:32383} Forlorn Cavern · {npc:6120} Lago Blackwrench
	["North of the {object:32372}: {npc:258098}, the shaman trainer, stands at the south end of the {object:32383}, the rogue and warlock trainers and {npc:6120} just north of him."] = "{object:32372}'un kuzeyinde: Shaman eğitmeni {npc:258098} {object:32383}'ın güney ucunda durur; Rogue ve Warlock eğitmenleri ile {npc:6120} onun hemen kuzeyindedir.",
	-- {npc:6120} Lago Blackwrench · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind
	["{npc:6120}: {npc:6122} in {zone:1453} takes it"] = "{npc:6120}: {zone:1453}'deki {npc:6122} teslim alır",

	-- Step 112: The Tome of Divinity
	-- {object:32383} Forlorn Cavern · {object:32362} Mystic Ward · {npc:5149} Brandur Ironhammer · {npc:6179} Tiza Battleforge · {npc:6178} Muiredon Battleforge · {object:32386} Hall of Mysteries · {npc:6175} John Turner · {item:2589} Linen Cloth
	-- plural, as words: Rockjaw Skullthumpers = {npc:1115} Rockjaw Skullthumper
	["West from the {object:32383} into the {object:32362}: {npc:5149}, {npc:6179} and {npc:6178} are in the {object:32386}, {npc:6179} and {npc:6178} on its upper floor: the stairs up start just north-east of {npc:5149}. {npc:6175}, a beggar, wanders the city. John needs ten {item:2589}. Bring what you have; if you’re short, Rockjaw Skullthumpers at Gol’Bolar Quarry drop it."] = "{object:32383}'dan batıya, {object:32362}'a git: {npc:5149}, {npc:6179} ve {npc:6178} {object:32386}'dedir; {npc:6179} ve {npc:6178} üst kattadır: yukarı çıkan merdiven {npc:5149}'ın hemen kuzeydoğusunda başlar. Bir dilenci olan {npc:6175} şehirde dolaşır. John 10 {item:2589} ister. Elindekini getir; eksiğin varsa Gol'Bolar Quarry'deki Rockjaw Skullthumpers bunu düşürür.",
	-- {quest:2997} Tome of Divinity
	["From the {quest:2997} she gives you"] = "Sana verdiği {quest:2997} kitabından",

	-- Step 113: Linen for The Tome of Divinity
	-- {quest:1648} The Tome of Divinity
	["Linen for {quest:1648}"] = "{quest:1648} için Linen",
	-- {zone:1455} Ironforge · {area:134} Gol'Bolar Quarry
	-- plural, as words: Rockjaw Skullthumpers = {npc:1115} Rockjaw Skullthumper
	["If you're short on cloth, leave {zone:1455} through the Commons and follow the road down the mountain, then east to {area:134}. Kill Rockjaw Skullthumpers on the quarry's western edge. If the missing cloth is affordable at the Auction House, you can buy it instead."] = "Kumaşın eksikse {zone:1455}'dan Commons üzerinden çık ve yolu dağdan aşağı takip et, sonra doğuya, {area:134}'ye git. Taş ocağının batı kenarındaki Rockjaw Skullthumpers yaratıklarını öldür. Eksik kumaş Auction House'ta uygun fiyatlıysa onun yerine satın alabilirsin.",

	-- Step 114: John Turner
	-- {area:1537} Ironforge · {npc:6175} John Turner
	["Follow the road back to {area:1537} if you left the city. {npc:6175} walks through the Commons."] = "Şehirden çıktıysan yolu takip ederek {area:1537}'a dön. {npc:6175} Commons'ta dolaşır.",

	-- Step 115: Tiza Battleforge and Muiredon Battleforge
	-- {npc:6179} Tiza Battleforge · {npc:6178} Muiredon Battleforge
	["{npc:6179} and {npc:6178}"] = "{npc:6179} ve {npc:6178}",

	-- Step 116: Narm Faulk
	-- {zone:1455} Ironforge · {area:212} Helm's Bed Lake · {npc:6177} Narm Faulk · {item:6866} Symbol of Life
	["Head back out of {zone:1455} and east along the road to {area:212}. {npc:6177} lies dead by its shore: use the {item:6866} on him. The Dark Iron Spies sneaking around the lake carry the script."] = "{zone:1455}'dan yeniden çık ve yol boyunca doğuya, {area:212}'e git. {npc:6177} gölün kıyısında ölü yatar: üzerinde {item:6866} kullan. Gölün çevresinde sinsice dolaşan Dark Iron Spies yazıyı taşır.",
	-- {item:6866} Symbol of Life · {npc:6177} Narm Faulk
	["Use the {item:6866} on {npc:6177}"] = "{npc:6177} üzerinde {item:6866} kullan",
	-- {item:6847} Dark Iron Script
	["{item:6847}: Dark Iron Spies"] = "{item:6847}: Dark Iron Spies",

	-- Step 118: Muiredon Battleforge
	-- {npc:6179} Tiza Battleforge
	["{npc:6179}: Redemption"] = "{npc:6179}: Redemption",

	-- Step 119: Mystic Ward
	-- {object:32386} Hall of Mysteries · {object:32362} Mystic Ward
	["The paladin, priest and mage trainers are in the {object:32386}, in the {object:32362}."] = "Paladin, Priest ve Mage eğitmenleri {object:32362} içindeki {object:32386}'dedir.",
	-- {npc:11406} High Priest Rohan · {quest:5639} Desperate Prayer
	["{npc:11406}: {quest:5639}, his own copy of the letter"] = "{npc:11406}: {quest:5639}, mektubun kendi kopyası",

	-- Step 120: High Seat
	-- {npc:1274} Senator Barin Redstone · {object:171709} High Seat
	["South through the Commons: {npc:1274} stands in the {object:171709} with King Magni."] = "Commons üzerinden güneye: {npc:1274}, King Magni ile birlikte {object:171709}'te durur.",
	-- {npc:1274} Senator Barin Redstone · {object:171709} High Seat
	["{npc:1274}, in the {object:171709} with King Magni"] = "{npc:1274}, King Magni ile birlikte {object:171709}'te",

	-- Step 121: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Paladin fastest."] = "Hazır buradayken: {npc:11865}'den {spell:197} öğren ({object:32359}, 10 gümüş); iki elli silahlar Paladin'i en hızlı seviye atlatır.",

	-- Step 122: Military Ward
	-- {object:32359} Military Ward · {npc:11865} Buliwyf Stonehand · {object:32390} Hall of Arms
	["East to the {object:32359}: the warrior trainers and {npc:11865} in the {object:32390}, the hunter trainers beside it."] = "Doğuya, {object:32359}'a git: Warrior eğitmenleri ve {npc:11865} {object:32390}'dadır, Hunter eğitmenleri de onun yanında.",

	-- Step 123: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Hazır buradayken: {npc:11865}'den {spell:197} öğren ({object:32359}, 10 gümüş); iki elli silahlar Warrior'ı en hızlı seviye atlatır.",

	-- Step 124: Buliwyf Stonehand
	-- {spell:199} Two-Handed Maces · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:199} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Hazır buradayken: {npc:11865}'den {spell:199} öğren ({object:32359}, 10 gümüş); iki elli silahlar Warrior'ı en hızlı seviye atlatır.",

	-- Step 125: Druid trainer
	["Druid trainer"] = "Druid eğitmeni",
	-- {npc:5505} Theridran · {zone:1453} Stormwind · {area:1} Dun Morogh
	["{npc:5505} in {zone:1453}; {area:1} has no druid trainer"] = "{zone:1453}'deki {npc:5505}; {area:1}'da Druid eğitmeni yok",

	-- Step 126: The Deeprun Tram
	-- {area:2257} Deeprun Tram
	["The {area:2257}"] = "{area:2257}",
	-- {object:171524} Tinker Town · {area:2257} Deeprun Tram · {zone:1453} Stormwind
	["East back into {object:171524}: the {area:2257} leaves from its east end. Ride it to {zone:1453}."] = "Doğuya, {object:171524}'a geri dön: {area:2257} onun doğu ucundan kalkar. Ona binip {zone:1453}'e git.",

	-- Step 127: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "{zone:1453}'e giden tram",
	-- {npc:12997} Monty · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {npc:13018} Nipsy · {zone:1453} Stormwind
	["{npc:12997} is on the {zone:1455} platform of the {area:2257}, and his brother {npc:13018} is at the {zone:1453} end. The tram has no map inside, so the city markers show the entrances, not the brothers."] = "{npc:12997}, {area:2257}'ın {zone:1455} peronunda, kardeşi {npc:13018} ise {zone:1453} ucundadır. Tram'ın içinde harita olmadığından şehir işaretleri kardeşleri değil, girişleri gösterir.",
	-- {npc:12997} Monty · {zone:1455} Ironforge
	["{npc:12997}, on the {zone:1455} platform"] = "{npc:12997}, {zone:1455} peronunda",
	-- {npc:13016} Deeprun Rat · {item:17117} Rat Catcher's Flute
	["{npc:13016}: use the {item:17117}"] = "{npc:13016}: {item:17117} kullan",
	-- {npc:13016} Deeprun Rat
	["Catch {npc:13016}"] = "{npc:13016} yakala",

	-- Step 128: Nipsy
	-- {zone:1453} Stormwind · {npc:13018} Nipsy · {npc:5413} Furen Longbeard · {object:28027} Dwarven District
	["Ride the tram to {zone:1453}: {npc:13018} waits on the {zone:1453} platform. {npc:5413} stands in the {object:28027}, just outside the tram."] = "Tramla {zone:1453}'e git: {npc:13018} {zone:1453} peronunda bekler. {npc:5413}, tramın hemen dışında, {object:28027}'te durur.",
	-- {npc:13018} Nipsy · {zone:1453} Stormwind
	["{npc:13018}, on the {zone:1453} platform"] = "{npc:13018}, {zone:1453} peronunda",

	-- Step 129: From the tram to Stormwind
	-- {area:1519} Stormwind
	["From the tram to {area:1519}"] = "Tramdan {area:1519}'e",

	-- Step 130: Baros Alexston
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {zone:1436} Westfall · {object:2096} Trade District
	["From the {object:28027} south-west to {object:2098}: {npc:1646}'s compass is in his old house in {zone:1436}, on the way. The flight master and the {object:2096} are south of the square."] = "{object:28027}'ten güneybatıya, {object:2098}'e git: {npc:1646}'un pusulası yol üzerindeki {zone:1436}'da, eski evindedir. Uçuş ustası ve {object:2096} meydanın güneyindedir.",

	-- Step 131: Stormwind flight master
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 132: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Paladin fastest."] = "Buradayken: {npc:11867}'den {spell:202} öğren ({object:2096}, 10 gümüş); Paladin en hızlı iki elli silahla seviye atlar.",

	-- Step 133: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken: {npc:11867}'den Staves öğren ({object:2096}, 10 gümüş); Hunter'ın yakın dövüş silahı çoğunlukla statları için taşınır ve en çok statı iki elli silahlar verir.",

	-- Step 134: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Buradayken: {npc:11867}'den Swords öğren ({object:2096}, 10 gümüş); ana elde bir kılıçla Rogue istikrarlı biçimde seviye atlar.",

	-- Step 135: Defensive Stance
	-- {npc:5480} Ilsa Corbin · {object:2100} Old Town · {zone:1455} Ironforge · {object:28027} Dwarven District · {npc:6089} Harry Burlguard · {npc:6090} Bartleby · {object:2152} Pig and Whistle Tavern · {quest:1638} A Warrior's Training · {quest:1639} Bartleby the Drunk
	["{npc:5480} trains warriors in {object:2100}, near Osric's shop; the tram from {zone:1455} arrives in the {object:28027}, north of it. {npc:6089} and {npc:6090} stand together by the {object:2152} there. {npc:6090} fights you for his mug. If {npc:5480} doesn't offer {quest:1638}, go straight to {npc:6089}: he gives {quest:1639} without it."] = "{npc:5480}, {object:2100}'da, Osric'in dükkânının yakınında Warrior'ları eğitir; {zone:1455}'dan gelen tram, onun kuzeyindeki {object:28027}'e varır. {npc:6089} ve {npc:6090} oradaki {object:2152}'ın yanında birlikte durur. {npc:6090} kupası için seninle dövüşür. {npc:5480} {quest:1638} görevini vermezse doğruca {npc:6089}'a git: o görev olmadan da {quest:1639} görevini verir.",

	-- Step 136: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "Buradayken: {npc:11867}'den {spell:202} öğren ({object:2096}, 10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 137: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Buradayken: {npc:11867}'den Staves öğren ({object:2096}, 10 gümüş); seviye atlarken bir asa, tek elli bir silahtan daha çok büyü statı taşır.",

	-- Step 138: Gakin the Darkbinder
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["{npc:6122} waits in the cellar of the {object:2164}, in the {object:2101}."] = "{npc:6122}, {object:2101}'daki {object:2164}'in mahzeninde bekler.",
	-- {quest:1688} Surena Caledon · {zone:1436} Westfall
	["{quest:1688}: her choker and The Binding are on {zone:1436}'s east-Elwynn loop"] = "{quest:1688}: gerdanlığı ve The Binding, {zone:1436} rehberinin doğu Elwynn turunda",

	-- Step 140: Goldshire
	-- {zone:1453} Stormwind · {area:87} Goldshire · {zone:1436} Westfall
	["Leave {zone:1453} by the main gate and follow the road south to {area:87}: east Elwynn comes before {zone:1436}."] = "{zone:1453}'den ana kapıdan çık ve yolu güneye, {area:87}'a kadar takip et: doğu Elwynn, {zone:1436}'dan önce gelir.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Upstairs"] = "Üst kat",
	-- ["{item:3174}: Forest Lurkers"] = "{item:3174}: Forest Lurkers",
}
