-- Turkish (trTR): the guide forever/alliance/03-darkshore (forever/alliance/03-darkshore.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 2: Auberdine
	-- {npc:3644} Cerellean Whiteclaw · {npc:3649} Thundris Windweaver · {npc:3666} Wizbang Cranktoggle
	["The boat docks west of the village: {npc:3644} waits where the pier meets the shore. Go up to {npc:3649} at the north end of the village first, then down the main street to the inn. The flight master stands on the hill south of the inn. {npc:3666} stands upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "Gemi köyün batısına yanaşır: {npc:3644} iskelenin kıyıya kavuştuğu yerde bekler. Önce köyün kuzey ucundaki {npc:3649}'a çık, sonra ana caddeden hana in. Uçuş ustası hanın güneyindeki tepede durur. {npc:3666} hanın üst katında durur: içerideki merdivenleri kullan, ok katları ayırt edemez.",
	-- {npc:3644} Cerellean Whiteclaw
	["{npc:3644}, on the pier"] = "{npc:3644}, iskelede",
	-- {npc:3649} Thundris Windweaver
	["{npc:3649}, north end of the village"] = "{npc:3649}, köyün kuzey ucu",
	-- {npc:3649} Thundris Windweaver · {npc:1646} Baros Alexston · {zone:1453} Stormwind
	["{npc:3649}: for {npc:1646} in {zone:1453}"] = "{npc:3649}: {zone:1453}'deki {npc:1646} için",
	-- {npc:3649} Thundris Windweaver · {npc:1646} Baros Alexston · {zone:1453} Stormwind
	["{npc:3649}: {npc:1646}'s reply, if you brought it (Night Elves, from Night Elf Darkshore's {zone:1453} walk)"] = "{npc:3649}: getirdiysen {npc:1646}'un cevabı (Night Elf'ler, Night Elf Darkshore rehberindeki {zone:1453} yürüyüşünden)",
	-- {npc:3657} Sentinel Elissa Starbreeze · {npc:3693} Terenthis
	["{npc:3657}, beside {npc:3693}"] = "{npc:3657}, {npc:3693}'in yanında",
	["The WANTED poster outside the inn"] = "Hanın önündeki WANTED afişi",
	-- {npc:3666} Wizbang Cranktoggle
	["{npc:3666}, upstairs in the inn"] = "{npc:3666}, hanın üst katında",
	-- {npc:10219} Gwennyth Bly'Leggonde · {zone:1438} Teldrassil
	["{npc:10219} (Night Elves have it from {zone:1438})"] = "{npc:10219} (Night Elf'lerde {zone:1438}'den zaten var)",
	-- {npc:10216} Gubber Blump
	["{npc:10216}, on the pier"] = "{npc:10216}, iskelede",

	-- Step 3: Gubber Blump
	-- {npc:10216} Gubber Blump · {item:12238} Darkshore Grouper
	["Fishers only: {npc:10216} stands on the pier. His {item:12238} is fished from the pier itself."] = "Yalnızca Fishing yapanlar için: {npc:10216} iskelede durur. İstediği {item:12238} doğrudan iskeleden tutulur.",

	-- Step 4: The beach
	["The beach"] = "Sahil",
	-- {quest:983} Buzzbox 827 · {object:175207} Beached Sea Creature
	-- plural, as words: Tide Crawlers = {npc:2232} Tide Crawler · Darkshore Threshers = {npc:2185} Darkshore Thresher
	["Tide Crawlers scuttle along the shore below the village; {quest:983} stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The {object:175207} lies on the shore just south of the village."] = "Tide Crawler'lar köyün altındaki kıyı boyunca koşuşturur; {quest:983} rıhtımların hemen güneyindeki sahilde durur. Darkshore Thresher'lar sığ sularda yüzer. {object:175207} köyün hemen güneyindeki kıyıda yatar.",
	-- {item:12238} Darkshore Grouper
	["{item:12238}: fish from the pier"] = "{item:12238}: iskeleden balık tut",
	-- plural, as words: Crawler Legs = {item:5385} Crawler Leg
	["Crawler Legs"] = "Crawler Legs",

	-- Step 5: Auberdine
	-- {quest:3524} Washed Ashore
	-- plural, as words: Beached Sea Turtles = {quest:4722} Beached Sea Turtle
	["{quest:3524}: the Beached Sea Turtles up the coast offer their quests only once it is handed in"] = "{quest:3524}: kıyının yukarısındaki Beached Sea Turtle'lar görevlerini ancak bu görev teslim edildikten sonra verir",

	-- Step 6: The skeletal turtle
	["The skeletal turtle"] = "İskelet kaplumbağa",
	-- {item:12289} Sea Turtle Remains
	["{item:12289}, on the beach west of the docks; underwater"] = "{item:12289}, rıhtımların batısındaki sahilde; su altında",

	-- Step 7: Plagued bears
	["Plagued bears"] = "Vebalı ayılar",
	-- {area:442} Auberdine
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["Rabid Thistle Bears roam the hills just east of {area:442}."] = "Rabid Thistle Bear'lar {area:442}'in hemen doğusundaki tepelerde dolaşır.",
	-- {npc:3701} Tharnariun Treetender
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["the Rabid Thistle Bears nearest {npc:3701}"] = "{npc:3701}'a en yakın Rabid Thistle Bear'lar",

	-- Step 8: Rabid Thistle Bear on the way
	-- {npc:2164} Rabid Thistle Bear
	["{npc:2164} on the way"] = "Yolda {npc:2164}",

	-- Step 9: Bears and the Blackwood camp
	["Bears and the Blackwood camp"] = "Ayılar ve Blackwood kampı",
	-- {area:442} Auberdine
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["Kill Rabid Thistle Bears in the hills east of {area:442}, then walk up to the furbolg camp south-east of them: nothing to kill yet."] = "{area:442}'in doğusundaki tepelerde Rabid Thistle Bear öldür, sonra onların güneydoğusundaki furbolg kampına yürü: henüz öldürecek bir şey yok.",

	-- Step 10: Ameth'Aran
	-- {npc:3639} Sentinel Tysha Moonblade · {npc:2178} Wailing Highborne · {npc:3667} Anaya Dawnrunner · {npc:270196} Jai'vhanel · {quest:4722} Beached Sea Turtle
	["{npc:3639} stands at the north edge of the ruins. Cursed, Writhing and {npc:2178} haunt them; {npc:3667}'s ghost walks among them, {npc:270196} the owl circles east of them. The two tablets lie in the ruins; a {quest:4722} lies on the shore west of them."] = "{npc:3639} harabelerin kuzey kenarında durur. Harabelerde Cursed, Writhing ve {npc:2178} dolaşır; {npc:3667}'ın hayaleti aralarında yürür, baykuş {npc:270196} da harabelerin doğusunda daire çizer. İki tablet harabelerde durur; batılarındaki kıyıda bir {quest:4722} yatar.",
	-- plural, as words: Highborne Relics = {item:5360} Highborne Relic
	["Highborne Relics"] = "Highborne Relics",
	-- {object:17188} Lay of Ameth'Aran
	["Read the {object:17188}"] = "{object:17188} tabletini oku",
	-- {object:17189} Fall of Ameth'Aran
	["Read the {object:17189}"] = "{object:17189} tabletini oku",

	-- Step 11: The red crystal
	["The red crystal"] = "Kırmızı kristal",
	-- {object:175524} Mysterious Red Crystal · {area:447} Ameth'Aran
	["The {object:175524} sits on a ledge in the mountains east of {area:447}."] = "{object:175524}, {area:447}'ın doğusundaki dağlarda bir çıkıntının üzerinde durur.",

	-- Step 13: Bashal'Aran
	-- {npc:3650} Asterion · {quest:954} Bashal'Aran · {quest:1001} Buzzbox 411 · {quest:4723} Beached Sea Creature
	-- plural, as words: Wild Grells = {npc:2190} Wild Grell · Vile Sprites = {npc:2189} Vile Sprite · Deth'ryll Satyrs = {npc:2212} Deth'ryll Satyr
	["North along the hills. {npc:3650} waits in the ruins of {quest:954}; Wild Grells and Vile Sprites fill them, Deth'ryll Satyrs the eastern edge. {quest:1001} stands by the road north-north-west of {npc:3650}; a {quest:4723} lies on the shore on the way to him."] = "Tepeler boyunca kuzeye. {npc:3650}, {quest:954} harabelerinde bekler; harabeler Wild Grell ve Vile Sprite'larla dolu, doğu kenarında da Deth'ryll Satyr'lar var. {quest:1001}, {npc:3650}'un kuzey-kuzeybatısında yol kenarında durur; ona giderken kıyıda bir {quest:4723} yatar.",
	-- plural, as words: Grell Earrings = {item:5336} Grell Earring
	["Grell Earrings"] = "Grell Earrings",
	-- {item:5338} Ancient Moonstone Seal
	-- plural, as words: Deth'ryll Satyrs = {npc:2212} Deth'ryll Satyr
	["{item:5338}: Deth'ryll Satyrs"] = "{item:5338}: Deth'ryll Satyr'lar",

	-- Step 14: Auberdine
	-- {npc:3657} Sentinel Elissa Starbreeze · {npc:3693} Terenthis · {npc:3701} Tharnariun Treetender
	["{npc:3657}, beside {npc:3693} and {npc:3701}"] = "{npc:3657}, {npc:3693} ve {npc:3701}'ın yanında",
	["Fill the tube at the moonwell in the village"] = "Tüpü köydeki ay kuyusunda (moonwell) doldur",

	-- Step 15: A Lesson to Learn
	-- {area:442} Auberdine · {area:702} Rut'theran Village · {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave
	["Night Elves fly from {area:442} to {area:702}; Skyborne take the boat from the {area:442} dock and learn the Rut'theran flight path. Then take the portal up to {npc:4217} in the {area:1658}."] = "Night Elf'ler {area:442}'den {area:702}'e uçar; Skyborne'lar {area:442} rıhtımından gemiye biner ve Rut'theran uçuş noktasını öğrenir. Sonra portalla yukarı, {area:1658} içindeki {npc:4217}'a çık.",

	-- Step 18: Moonglade
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "{spell:18960} büyüsünü kullan",

	-- Step 19: Trial of the Lake
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:656} Lake Elune'ara · {area:2362} Shrine of Remulos · {npc:11799} Tajarri · {quest:29} Trial of the Lake · {area:442} Auberdine
	-- plural, as words: Shrine Baubles = {item:15877} Shrine Bauble
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart. Shrine Baubles lie in the containers on the floor of {area:656}, below {area:2361}: take one to the {area:2362} in the north-west, use it there and speak to {npc:11799}. {quest:29} runs on a timer: no teleport or Hearthstone until {npc:11799} has it. Then fly back to {area:442} from {area:2361}."] = "{npc:11802}, {area:2361} içindeki binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez. Shrine Bauble'lar, {area:2361}'ın altındaki {area:656} gölünün dibindeki kaplarda durur: birini kuzeybatıdaki {area:2362}'a götür, orada kullan ve {npc:11799} ile konuş. {quest:29} görevi süreye bağlı: {npc:11799} onu alana kadar ışınlanma ya da Hearthstone yok. Sonra {area:2361}'dan {area:442}'e geri uç.",
	-- {quest:6122} The Principal Source · {area:445} Cliffspring Falls
	["{quest:6122}: fill the sampler at {area:445}"] = "{quest:6122}: numune kabını {area:445}'ta doldur",
	-- {item:15877} Shrine Bauble · {object:177785} Bauble Container
	["{item:15877}, from a {object:177785} in the lake"] = "{item:15877}, göldeki bir {object:177785}'dan",
	-- {area:2362} Shrine of Remulos
	["At the {area:2362}"] = "{area:2362}'da",
	-- {zone:1439} Darkshore · {zone:1436} Westfall
	["The half pendants lie in {zone:1439} and {zone:1436}: later on the route"] = "Yarım kolyeler {zone:1439} ve {zone:1436}'da: rotanın ilerisinde",

	-- Step 20: Blackwood furbolgs
	["Blackwood furbolgs"] = "Blackwood furbolg'ları",
	-- {area:442} Auberdine
	-- plural, as words: Blackwood Pathfinders = {npc:2167} Blackwood Pathfinder
	["Blackwood Pathfinders and Windtalkers hold the camp south-east of {area:442}."] = "Blackwood Pathfinder ve Windtalker'lar {area:442}'in güneydoğusundaki kampı tutar.",

	-- Step 21: The Ancient Flame
	-- {object:16393} Ancient Flame
	["The {object:16393}"] = "{object:16393}",
	-- {area:447} Ameth'Aran
	["The flame burns in the south of {area:447}."] = "Alev {area:447}'ın güneyinde yanar.",

	-- Step 22: The red crystal
	["Back north-east into the mountains to the crystal."] = "Kuzeydoğuya, dağlara, kristale geri dön.",

	-- Step 23: Cliffspring Falls
	-- {area:443} Ruins of Mathystra · {quest:954} Bashal'Aran
	["Two more beached remains lie on the north shore, near the {area:443} and north of {quest:954}."] = "Kuzey kıyısında karaya vurmuş iki kalıntı daha var: {area:443} yakınında ve {quest:954}'ın kuzeyinde.",
	-- {item:12349} Cliffspring River Sample
	["{item:12349}, at the waterfall"] = "{item:12349}, şelalede",
	-- {item:15845} Filled Cliffspring Falls Sampler
	["{item:15845}: at the mouth of the cave by the falls"] = "{item:15845}: şelalenin yanındaki mağaranın ağzında",
	-- {item:12237} Fine Crab Chunks · {npc:2233} Encrusted Tide Crawler · {npc:2235} Reef Crawler
	["{item:12237} from {npc:2233} and {npc:2235}, by this stop"] = "{item:12237}, bu durağın yakınındaki {npc:2233} ve {npc:2235} yaratıklarından",

	-- Step 25: Auberdine
	-- {item:12347} Filled Cleansing Bowl · {item:12346} Empty Cleansing Bowl · {object:174795} Auberdine Moonwell
	["{item:12347}: fill the {item:12346} at the {object:174795}"] = "{item:12347}: {item:12346} eşyasını {object:174795} başında doldur",

	-- Step 26: Mist's Edge
	-- plural, as words: Thresher Eyes = {item:5412} Thresher Eye
	["Thresher Eyes; underwater"] = "Thresher Eyes; su altında",

	-- Step 27: The bay wrecks
	["The bay wrecks"] = "Koydaki batıklar",
	-- {area:442} Auberdine
	-- plural, as words: Reef Crawlers = {npc:2235} Reef Crawler · Encrusted Tide Crawlers = {npc:2233} Encrusted Tide Crawler
	["Two wrecks lie on the sea floor in the bay north of {area:442}; each holds a lockbox. Reef Crawlers and Encrusted Tide Crawlers line this shore.\nCareful: The murlocs inside the wrecks are close together and fast. They often swim through the hull walls and holes, so you will usually pull extra murlocs."] = "{area:442}'in kuzeyindeki koyda deniz tabanında iki batık var; her birinde bir kilitli kutu bulunur. Bu kıyı boyunca Reef Crawler ve Encrusted Tide Crawler'lar var.\nDikkat: Batıkların içindeki murloc'lar birbirine yakın ve hızlı. Gövde duvarlarından ve deliklerden sık sık geçerler, bu yüzden genelde fazladan murloc çekersin.",
	-- {item:12191} Silver Dawning's Lockbox
	["{item:12191}; underwater"] = "{item:12191}; su altında",
	-- {item:12192} Mist Veil's Lockbox
	["{item:12192}; underwater"] = "{item:12192}; su altında",
	-- {item:12237} Fine Crab Chunks
	-- plural, as words: Reef Crawlers = {npc:2235} Reef Crawler · Encrusted Tide Crawlers = {npc:2233} Encrusted Tide Crawler
	["{item:12237} from the Reef Crawlers and Encrusted Tide Crawlers on this shore, if you still need them"] = "Hâlâ gerekiyorsa {item:12237}: bu kıyıdaki Reef Crawler ve Encrusted Tide Crawler'lardan",

	-- Step 29: Darkshore: kill these as you meet them
	-- {zone:1439} Darkshore
	["{zone:1439}: kill these as you meet them"] = "{zone:1439}: bunları karşılaştıkça öldür",
	-- {quest:954} Bashal'Aran · {quest:1002} Buzzbox 323
	["Moonstalkers prowl the hills between {quest:954} and the tower. {quest:1002} stands on the hill west of the tower."] = "Moonstalker'lar {quest:954} ile kule arasındaki tepelerde dolaşır. {quest:1002} kulenin batısındaki tepede durur.",
	-- plural, as words: Moonstalker Fangs = {item:5413} Moonstalker Fang
	["Moonstalker Fangs"] = "Moonstalker Fangs",

	-- Step 31: Beached Sea Turtle
	-- {quest:4727} Beached Sea Turtle · {npc:10219} Gwennyth Bly'Leggonde · {area:442} Auberdine
	["North from the falls to the shore: the {quest:4727} lies on the beach there, for {npc:10219} in {area:442}."] = "Şelaleden kuzeye, kıyıya git: {area:442}'deki {npc:10219} için {quest:4727} oradaki sahilde yatar.",

	-- Step 32: The Tower of Althalaxx
	-- {npc:3661} Balthule Shadowstrike · {zone:1440} Ashenvale · {npc:3660} Athrikus Narassin
	-- plural, as words: Dark Strand Fanatics = {npc:2336} Dark Strand Fanatic · Dark Strand Voidcallers = {npc:2337} Dark Strand Voidcaller
	["East of Buzzbox 323, {npc:3661} hides at the foot of the tower among the Dark Strand Fanatics. Keep his letter for Delgren in {zone:1440}.\nCareful: Dark Strand Voidcallers (28-29) with their voidwalkers and {npc:3660} (31) stand in the tower itself: stay on the south-western slope below the tower for the Fanatics and keep well away from the upper tower."] = "",
	-- {item:5348} Worn Parchment
	-- plural, as words: Dark Strand Fanatics = {npc:2336} Dark Strand Fanatic
	["{item:5348}: Dark Strand Fanatics on the south-western base slope"] = "",

	-- Step 33: The cave and the Den Mother
	-- {npc:6788} Den Mother
	["The cave and the {npc:6788}"] = "Mağara ve {npc:6788}",
	-- {item:5270} Death Cap · {npc:6788} Den Mother
	-- plural, as words: Scaber Stalks = {item:5271} Scaber Stalk
	["The cave lies south of the falls: Scaber Stalks grow all through it, the {item:5270} at the very back. The {npc:6788} lairs in the hills south of the falls."] = "Mağara şelalenin güneyinde: her yerinde Scaber Stalk'lar biter, {item:5270} ise en arkada. {npc:6788}, şelalenin güneyindeki tepelerde inini kurmuştur.",
	-- plural, as words: Scaber Stalks = {item:5271} Scaber Stalk
	["Scaber Stalks; below ground"] = "Scaber Stalks; yer altında",
	-- {item:5270} Death Cap
	["{item:5270}; below ground"] = "{item:5270}; yer altında",

	-- Step 34: The northern Blackwood camp
	["The northern Blackwood camp"] = "Kuzeydeki Blackwood kampı",
	-- {area:456} Cliffspring River · {item:12347} Filled Cleansing Bowl · {item:12346} Empty Cleansing Bowl · {object:174795} Auberdine Moonwell · {item:12355} Talisman of Corruption
	["The furbolg camp south of the {area:456} keeps its Nut, Fruit and Grain Stores by the bonfires. With a sample of each and the {item:12347} in your bags (the {item:12346} is filled at the {object:174795}), use the bowl by the bonfire closest to the river: it summons Xabraxxis, the satyr corruptor, and the {item:12355} lies in his Demon Bag."] = "{area:456} nehrinin güneyindeki furbolg kampı Nut, Fruit ve Grain Store'larını şenlik ateşlerinin yanında tutar. Her birinden bir numune ve çantanda {item:12347} varken ({item:12346}, {object:174795} başında doldurulur), kaseyi nehre en yakın şenlik ateşinin yanında kullan: satir yozlaştırıcı Xabraxxis'i çağırır ve {item:12355} onun Demon Bag'inde durur.",
	["By the bonfire closest to the river: summons Xabraxxis"] = "Nehre en yakın şenlik ateşinin yanında: Xabraxxis'i çağırır",
	-- {item:12347} Filled Cleansing Bowl
	["After using the {item:12347}, kill Xabraxxis, then click his Demon Bag on the ground to collect the talisman. If Xabraxxis despawns before you get it, retake the quest for a new bowl."] = "{item:12347} eşyasını kullandıktan sonra Xabraxxis'i öldür, sonra tılsımı almak için yerdeki Demon Bag'ine tıkla. Sen almadan Xabraxxis kaybolursa yeni bir kase için görevi yeniden al.",

	-- Step 35: The cave and the Den Mother
	["Careful: If you attack one cub, the other cubs and often the mother join the fight, so expect to take on several at the same time."] = "Dikkat: Bir yavruya saldırırsan diğer yavrular ve çoğu zaman anne de dövüşe katılır; aynı anda birkaçıyla uğraşmaya hazır ol.",
	-- {npc:6788} Den Mother
	["{npc:6788}, below ground"] = "{npc:6788}, yer altında",

	-- Step 36: Auberdine
	-- {quest:948} Onu · {zone:1439} Darkshore
	["For {quest:948} at the Grove, on {zone:1439}'s southern loop after the trip east"] = "Grove'daki {quest:948} için, doğu gezisinden sonraki {zone:1439} güney turunda",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East of Buzzbox 323, {npc:3661} hides at the foot of the tower among the Dark Strand Fanatics. Keep his letter for Delgren in {zone:1440}.\nCareful: Dark Strand Voidcallers (28-29) with their voidwalkers and {npc:3660} (31) stand in the tower itself: take the parchments from the Fanatics south of it and keep away from the tower."] = "Buzzbox 323'ün doğusunda {npc:3661}, kulenin dibinde Dark Strand Fanatic'lerin arasında saklanır. Mektubunu {zone:1440}'deki Delgren için sakla.\nDikkat: Voidwalker'larıyla birlikte Dark Strand Voidcaller'lar (28-29) ve {npc:3660} (31) kulenin içinde durur: parşömenleri kulenin güneyindeki Fanatic'lerden al ve kuleden uzak dur.",
	-- ["{item:5348}: Dark Strand Fanatics"] = "{item:5348}: Dark Strand Fanatic'ler",
}
