-- Turkish (trTR): the guide forever/alliance/human/01-elwynn-forest (forever/alliance/human/01-elwynn-forest.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Northshire Abbey
	-- {npc:823} Deputy Willem · {npc:197} Marshal McBride · {npc:951} Brother Paxton · {npc:247229} Daniel · {npc:196} Eagan Peltskinner
	["You start in front of the Abbey. {npc:823} stands at the foot of the steps, {npc:197} inside the hall, {npc:951} and {npc:247229} in the library to the right, {npc:196} outside the north-west corner."] = "Abbey'nin önünde başlarsın. {npc:823} basamakların dibinde, {npc:197} salonun içinde, {npc:951} ve {npc:247229} sağdaki kütüphanede, {npc:196} ise kuzeybatı köşesinin dışında durur.",
	-- {npc:197} Marshal McBride
	["{npc:197}, inside"] = "{npc:197}, içeride",
	-- {npc:459} Drusilla La Salle
	["{npc:459}, outside the Abbey"] = "{npc:459}, Abbey'nin dışında",

	-- Step 2: Wolves
	["Wolves"] = "Kurtlar",
	["Young Wolves and Timber Wolves roam the fields right around the Abbey."] = "Young Wolves ve Timber Wolves, Abbey'nin hemen çevresindeki tarlalarda dolaşır.",

	-- Step 3: Deputy Willem
	-- {npc:198} Khelden Bremen
	["Mages: {npc:198}, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart."] = "Mage'ler: Mage eğitmeni {npc:198} Abbey'nin üst katında durur: içerideki merdiveni kullan, ok katları ayırt edemez.",
	-- {npc:823} Deputy Willem
	["{npc:823}, back at the Abbey steps"] = "{npc:823}, yine Abbey basamaklarında",

	-- Step 4: The kobold camp
	["The kobold camp"] = "Kobold kampı",
	-- {npc:6} Kobold Vermin · {quest:91741} Nibbled-On Book
	["{npc:6} dig in the vineyards north-east of the Abbey. Now and then one drops a {quest:91741}: right-click it."] = "{npc:6}, Abbey'nin kuzeydoğusundaki bağlarda kazı yapar. Arada bir içlerinden biri {quest:91741} düşürür: ona sağ tıkla.",

	-- Step 5: Northshire Abbey
	["Inside"] = "İçeride",
	-- {npc:247229} Daniel
	["{npc:247229}, in the library; inside"] = "{npc:247229}, kütüphanede; içeride",

	-- Step 6: Echo Ridge Mine: kill these as you meet them
	-- {area:34} Echo Ridge Mine
	["{area:34}: kill these as you meet them"] = "{area:34}: karşına çıktıkça bunları öldür",
	-- {object:83763} Stolen Books · {quest:91741} Nibbled-On Book · {npc:951} Brother Paxton
	-- plural, as words: Kobold Workers = {npc:257} Kobold Worker
	["Follow the path north to the mine. Kobold Workers swarm outside it; every kobold in the valley can drop the {object:83763}.\nNow and then a kobold here drops a {quest:91741}: right-click it and hand it to {npc:951} on your next Abbey stop."] = "Patikayı kuzeye, madene kadar takip et. Madenin dışında Kobold Workers kaynaşır; vadideki her kobold {object:83763} düşürebilir.\nArada bir buradaki bir kobold {quest:91741} düşürür: ona sağ tıkla ve bir sonraki Abbey uğrağında {npc:951}'a ver.",

	-- Step 7: Northshire Abbey
	-- {npc:248415} Tordrin Sternblade · {npc:198} Khelden Bremen
	["{npc:248415} stands behind the Abbey, by the stables. {npc:198}, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:248415}, Abbey'nin arkasında, ahırların yanında durur. Mage eğitmeni {npc:198} Abbey'nin üst katında durur: içerideki merdiveni kullan, ok katları ayırt edemez.",
	-- {npc:911} Llane Beshere
	["{npc:911}, the warrior trainer; inside"] = "{npc:911}, Warrior eğitmeni; içeride",
	-- {npc:925} Brother Sammuel
	["{npc:925}, the paladin trainer"] = "{npc:925}, Paladin eğitmeni",
	-- {npc:248415} Tordrin Sternblade
	["{npc:248415}, by the Abbey"] = "{npc:248415}, Abbey'nin yanında",
	-- {npc:915} Jorik Kerridan
	["{npc:915}, the rogue trainer"] = "{npc:915}, Rogue eğitmeni",
	-- {npc:375} Priestess Anetta
	["{npc:375}, the priest trainer"] = "{npc:375}, Priest eğitmeni",
	-- {npc:198} Khelden Bremen
	["{npc:198}, the mage trainer, inside the Abbey"] = "{npc:198}, Mage eğitmeni, Abbey'nin içinde",

	-- Step 8: The Defias camp
	["The Defias camp"] = "Defias kampı",
	-- plural, as words: Defias Thugs = {npc:38} Defias Thug
	["Defias Thugs camp in the clearing east of the Abbey and along the valley's east side."] = "Defias Thugs, Abbey'nin doğusundaki açıklıkta ve vadinin doğu tarafı boyunca kamp kurmuştur.",
	-- plural, as words: Red Burlap Bandanas = {item:752} Red Burlap Bandana
	["Red Burlap Bandanas"] = "Red Burlap Bandanas",
	-- {item:6785} Powers of the Void · {object:83763} Stolen Books
	["{item:6785}: the {object:83763} in the Defias camp"] = "{item:6785}: Defias kampındaki {object:83763}",

	-- Step 9: Deputy Willem
	["She stands by her cart at the vineyard east of the Abbey."] = "Abbey'nin doğusundaki bağda, arabasının yanında durur.",

	-- Step 10: The vineyards and Garrick Padfoot
	-- {npc:103} Garrick Padfoot
	["The vineyards and {npc:103}"] = "Bağlar ve {npc:103}",
	-- {npc:103} Garrick Padfoot
	["The crates of grapes lie in the vineyards behind the Defias. {npc:103} waits by the cabin at the east end of the valley."] = "Üzüm sandıkları, Defias'ın arkasındaki bağlarda durur. {npc:103}, vadinin doğu ucundaki kulübenin yanında bekler.",

	-- Step 12: Kelsey Fargo
	-- {quest:91752} The Big Picture · {npc:248362} Shinyfinder Narf
	["She stands outside the mine entrance. Her next errand, {quest:91752}, sends you after {npc:248362} inside, a level 3 elite: the guide gives it from level 5, when he is two levels under you."] = "Madenin girişinin dışında durur. Sıradaki işi {quest:91752}, seni içerideki 3. seviye elit {npc:248362}'ın peşine gönderir: rehber bu görevi 5. seviyeden itibaren verir, o zaman senden iki seviye aşağıda olur.",

	-- Step 13: The Big Picture
	-- {quest:91752} The Big Picture · {npc:248362} Shinyfinder Narf
	["From level 5: Kelsey's {quest:91752}. {npc:248362} (3, elite) is two levels under you then."] = "5. seviyeden itibaren: Kelsey'nin {quest:91752} görevi. {npc:248362} (3, elit) o zaman senden iki seviye aşağıdadır.",
	-- {npc:247226} Kelsey Fargo
	["{npc:247226}, outside the mine"] = "{npc:247226}, madenin dışında",

	-- Step 14: Inside Echo Ridge Mine
	-- {area:34} Echo Ridge Mine
	["Inside {area:34}"] = "{area:34} içinde",
	-- {npc:248362} Shinyfinder Narf · {quest:91741} Nibbled-On Book · {npc:951} Brother Paxton
	-- plural, as words: Kobold Laborers = {npc:80} Kobold Laborer
	["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right.\nNow and then a Laborer drops a {quest:91741}: right-click it and hand it to {npc:951} at the Abbey after the mine.\nCareful: {npc:248362} (3) is elite: below level 5, leave him be."] = "Kobold Laborers madenin içindeki tünellerde çalışır. {npc:248362} sağdaki ikinci dönemeçten aşağıda bekler.\nLaborer'lardan biri arada bir {quest:91741} düşürür: ona sağ tıkla ve madenden sonra Abbey'de {npc:951}'a ver.\nDikkat: {npc:248362} (3) elittir: 5. seviyenin altındaysan onu rahat bırak.",
	-- {npc:80} Kobold Laborer · {area:34} Echo Ridge Mine
	["{npc:80} walks around {area:34}: look inside the circle on the map"] = "{npc:80} {area:34} çevresinde dolaşır: haritadaki dairenin içine bak",

	-- Step 15: Shinyfinder Narf
	-- {npc:248362} Shinyfinder Narf
	["From level 5 {npc:248362}, a level 3 elite, is two levels under you: he waits down the second turn on the right inside the mine.\nCareful: clear the Laborers around him first and fight him at full health."] = "5. seviyeden itibaren 3. seviye elit {npc:248362} senden iki seviye aşağıdadır: madenin içinde sağdaki ikinci dönemeçten aşağıda bekler.\nDikkat: önce etrafındaki Laborer'ları temizle ve onunla canın tam doluyken dövüş.",

	-- Step 16: Northshire Abbey
	-- {npc:823} Deputy Willem
	["{npc:823}, at the Abbey steps"] = "{npc:823}, Abbey basamaklarında",
	-- {npc:375} Priestess Anetta · {npc:377} Priestess Josetta · {area:87} Goldshire
	["{npc:375}, the priest trainer: {npc:377} in {area:87} takes it"] = "{npc:375}, Priest eğitmeni: {area:87}'daki {npc:377} teslim alır",
	-- {npc:952} Brother Neals
	["{npc:952}, upstairs"] = "{npc:952}, üst katta",

	-- Step 17: Northshire Abbey
	-- {area:87} Goldshire
	["his kobold tracker shows the kobolds to click on the road to {area:87}"] = "kobold izleyicisi, {area:87} yolunda tıklanacak kobold'ları gösterir",
	-- {npc:6774} Falkhaan Isenstrider
	["{npc:6774}, by the stables south of the Abbey"] = "{npc:6774}, Abbey'nin güneyindeki ahırların yanında",

	-- Step 19: Goldshire
	-- {area:87} Goldshire · {npc:240} Marshal Dughan · {npc:241} Remy "Two Times" · {npc:295} Innkeeper Farley · {npc:253} William Pestle · {quest:5624} Garments of the Light · {spell:613} Lesser Heal · {npc:377} Priestess Josetta
	["Follow the road south out of the valley to {area:87}. {npc:240} stands outside the smithy on the west side of the road, {npc:241} by the road south of it, and {npc:295} and {npc:253} in the Lion's Pride Inn across the road.\nPriests: {quest:5624} counts only {spell:613} (Rank 2). {npc:377} trains priests too: learn it from her now if you have not yet."] = "Yolu vadiden güneye, {area:87}'a kadar takip et. {npc:240} yolun batı tarafındaki demirhanenin dışında, {npc:241} onun güneyinde yolun kenarında, {npc:295} ve {npc:253} ise yolun karşısındaki Lion's Pride Inn'de durur.\nPriest'ler: {quest:5624} yalnızca {spell:613} (Rank 2) sayar. {npc:377} da Priest eğitir: henüz öğrenmediysen şimdi ondan öğren.",
	-- {npc:295} Innkeeper Farley
	["{npc:295}, inside"] = "{npc:295}, içeride",
	-- {npc:253} William Pestle
	["{npc:253}, inside"] = "{npc:253}, içeride",
	-- {npc:377} Priestess Josetta
	["{npc:377}, upstairs"] = "{npc:377}, üst katta",
	-- {npc:377} Priestess Josetta · {npc:12423} Guard Roberts · {area:18} Crystal Lake
	["{npc:377}: heal {npc:12423} at {area:18}"] = "{npc:377}: {area:18}'teki {npc:12423}'ı iyileştir",

	-- Step 22: Sam Sarsaparilla
	-- {npc:263399} Sam Sarsaparilla · {skill:129} First Aid · {area:87} Goldshire · {area:24} Northshire Abbey · {area:88} Eastvale Logging Camp · {zone:1453} Stormwind
	["{npc:263399} camps north-east of the inn. With a profession learned, he also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing on the lake shore, {skill:129} and blacksmithing in {area:87}, herbalism and alchemy back in {area:24}, tailoring at the {area:88}, mining, engineering and enchanting in {zone:1453}."] = "{npc:263399} hanın kuzeydoğusunda kamp kurmuştur. Bir meslek öğrendiysen o mesleğin Camping 101 görevini de verir; görevi o mesleğin eğitmeni alır: Skinning, Leatherworking ve Fishing göl kıyısında, {skill:129} ve Blacksmithing {area:87}'da, Herbalism ve Alchemy geride {area:24}'de, Tailoring {area:88}'te, Mining, Engineering ve Enchanting {zone:1453}'de.",
	-- {spell:1229451} Boosted Rest
	["Sit (/sit) by his campfire until you have {spell:1229451}"] = "{spell:1229451} gelene kadar kamp ateşinin yanında otur (/sit)",

	-- Step 23: Camping 101: Skinning
	-- {npc:6306} Helene Peltskinner · {skill:393} Skinning
	["{npc:6306} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} beceri seviyen 20 olunca {npc:6306} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:6306} Helene Peltskinner
	["{npc:263399}: for {npc:6306} on the lake shore"] = "{npc:263399}: göl kıyısındaki {npc:6306} için",

	-- Step 24: Camping 101: Leatherworking
	-- {npc:1632} Adele Fielder · {skill:165} Leatherworking
	["{npc:1632} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} beceri seviyen 20 olunca {npc:1632} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1632} Adele Fielder
	["{npc:263399}: for {npc:1632} on the lake shore"] = "{npc:263399}: göl kıyısındaki {npc:1632} için",

	-- Step 25: Camping 101: Fishing
	-- {npc:1651} Lee Brown · {skill:356} Fishing
	["{npc:1651} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} beceri seviyen 20 olunca {npc:1651} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1651} Lee Brown
	["{npc:263399}: for {npc:1651} on the lake shore"] = "{npc:263399}: göl kıyısındaki {npc:1651} için",

	-- Step 26: Camping 101: First Aid
	-- {npc:2329} Michelle Belle · {skill:129} First Aid
	["{npc:2329} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} beceri seviyen 20 olunca {npc:2329} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:2329} Michelle Belle
	["{npc:263399}: for {npc:2329} in the Lion's Pride Inn"] = "{npc:263399}: Lion's Pride Inn'deki {npc:2329} için",

	-- Step 27: Camping 101: Blacksmithing
	-- {npc:514} Smith Argus · {skill:164} Blacksmithing
	["{npc:514} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} beceri seviyen 20 olunca {npc:514} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:263399}: for {npc:514} at the {area:87} smithy"] = "{npc:263399}: {area:87} demirhanesindeki {npc:514} için",

	-- Step 28: Camping 101: Herbalism
	-- {npc:1218} Herbalist Pomeroy · {skill:182} Herbalism
	["{npc:1218} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} beceri seviyen 20 olunca {npc:1218} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1218} Herbalist Pomeroy · {area:24} Northshire Abbey
	["{npc:263399}: for {npc:1218} in {area:24}"] = "{npc:263399}: {area:24}'deki {npc:1218} için",

	-- Step 29: Camping 101: Alchemy
	-- {npc:1215} Alchemist Mallory · {skill:171} Alchemy
	["{npc:1215} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} beceri seviyen 20 olunca {npc:1215} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1215} Alchemist Mallory · {area:24} Northshire Abbey
	["{npc:263399}: for {npc:1215} in {area:24}"] = "{npc:263399}: {area:24}'deki {npc:1215} için",

	-- Step 30: Camping 101: Tailoring
	-- {npc:1103} Eldrin · {skill:197} Tailoring
	["{npc:1103} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} beceri seviyen 20 olunca {npc:1103} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1103} Eldrin · {area:88} Eastvale Logging Camp
	["{npc:263399}: for {npc:1103} at the {area:88}"] = "{npc:263399}: {area:88}'teki {npc:1103} için",

	-- Step 31: Camping 101: Mining
	-- {npc:5513} Gelman Stonehand · {skill:186} Mining
	["{npc:5513} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} beceri seviyen 20 olunca {npc:5513} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:5513} Gelman Stonehand · {zone:1453} Stormwind · {object:28027} Dwarven District
	["{npc:263399}: for {npc:5513} in {zone:1453}'s {object:28027}"] = "{npc:263399}: {zone:1453}'in {object:28027}'indeki {npc:5513} için",

	-- Step 32: Camping 101: Engineering
	-- {npc:11026} Sprite Jumpsprocket · {skill:202} Engineering
	["{npc:11026} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} beceri seviyen 20 olunca {npc:11026} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:11026} Sprite Jumpsprocket · {zone:1453} Stormwind · {object:28027} Dwarven District
	["{npc:263399}: for {npc:11026} in {zone:1453}'s {object:28027}"] = "{npc:263399}: {zone:1453}'in {object:28027}'indeki {npc:11026} için",

	-- Step 33: Camping 101: Enchanting
	-- {npc:11068} Betty Quin · {skill:333} Enchanting
	["{npc:11068} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} beceri seviyen 20 olunca {npc:11068} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263399} Sam Sarsaparilla · {npc:11068} Betty Quin · {zone:1453} Stormwind
	["{npc:263399}: for {npc:11068} in {zone:1453}"] = "{npc:263399}: {zone:1453}'deki {npc:11068} için",

	-- Step 34: Helene Peltskinner
	["talk to the trainer"] = "eğitmenle konuş",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}, on the lake shore east of town; inside"] = "{npc:6306}, kasabanın doğusundaki göl kıyısında; içeride",

	-- Step 35: Adele Fielder
	-- {npc:1632} Adele Fielder · {npc:6306} Helene Peltskinner
	["{npc:1632}, beside {npc:6306}"] = "{npc:1632}, {npc:6306}'ın yanında",

	-- Step 36: The lake shore
	["The lake shore"] = "Göl kıyısı",
	-- {npc:6306} Helene Peltskinner · {npc:383} Jason Mathers · {npc:1651} Lee Brown · {area:18} Crystal Lake
	["{npc:6306}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town."] = "{npc:6306}, {npc:383} ve {npc:1651} kasabanın doğusundaki {area:18} kıyısında durur.",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}: skinners only, the pelts are skinned; inside"] = "{npc:6306}: yalnızca Skinning yapanlar, postlar yüzülerek alınır; içeride",

	-- Step 38: Crystal Lake
	-- plural, as words: Fishing Traps = {object:694772} Fishing Trap
	["The Fishing Traps sit along the west shore of the lake."] = "Fishing Traps gölün batı kıyısı boyunca durur.",

	-- Step 39: Guard Roberts
	-- {npc:12423} Guard Roberts · {area:18} Crystal Lake · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	-- plural, as words: Fishing Traps = {object:694772} Fishing Trap
	["{npc:12423} kneels wounded by a tree on the west shore of {area:18}, among the Fishing Traps. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Rank 1 of {spell:613} does not count. He walks off once both land and is back in about 3 minutes."] = "{npc:12423}, {area:18}'in batı kıyısında, Fishing Traps arasında bir ağacın yanında yaralı halde diz çökmüştür. Ona önce {spell:613} (Rank 2), ardından {spell:1243} kullan: {spell:613}'in Rank 1'i sayılmaz. İkisi de etki edince yürüyüp gider ve yaklaşık 3 dakika sonra geri gelir.",
	-- {npc:12423} Guard Roberts
	["Heal and fortify {npc:12423}"] = "{npc:12423}: iyileştir ve güçlendir",

	-- Step 41: Crystal Lake: kill these as you meet them
	-- {area:18} Crystal Lake
	["{area:18}: kill these as you meet them"] = "{area:18}: karşına çıktıkça bunları öldür",
	-- plural, as words: Murloc Streamrunners = {npc:735} Murloc Streamrunner · Junk Piles = {object:694785} Junk Pile
	["Murlocs and Murloc Streamrunners hold the east shore; the Junk Piles lie in their camp. Careful: the murlocs stand close together, so a fight easily pulls two or three at once: pull them one at a time from the edge of the camp, and don't chase one into the next group."] = "Murlocs ve Murloc Streamrunners doğu kıyıyı tutar; Junk Piles onların kampında durur. Dikkat: murloc'lar birbirine yakın durur, bu yüzden kolayca iki üçünü birden çekersin: onları kampın kenarından teker teker çek ve birini kovalarken bir sonraki gruba dalma.",

	-- Step 43: Goldshire
	-- {npc:1430} Tomas · {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["{npc:1430} cooks in the inn's kitchen. {npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:1430} hanın mutfağında yemek pişirir. {npc:377} (Priest'ler), {npc:328} (Mage'ler) ve {npc:917} (Rogue'lar) hanın üst katında durur: içerideki merdiveni kullan, ok katları ayırt edemez.",
	-- {npc:1430} Tomas
	["{npc:1430}: Camping 101 asks you to learn it; below ground"] = "{npc:1430}: Camping 101 bunu öğrenmeni ister; yer altında",
	-- {npc:377} Priestess Josetta · {item:16605} Friar's Robes of the Light
	["{npc:377}, upstairs: {item:16605}"] = "{npc:377}, üst katta: {item:16605}",

	-- Step 44: Michelle Belle
	-- {npc:2329} Michelle Belle
	["{npc:2329}, in the Lion's Pride Inn"] = "{npc:2329}, Lion's Pride Inn'de",

	-- Step 45: Smith Argus
	-- {npc:514} Smith Argus
	["{npc:514}, at the smithy across the road"] = "{npc:514}, yolun karşısındaki demirhanede",

	-- Step 46: Herbalist Pomeroy
	-- {npc:1218} Herbalist Pomeroy · {area:87} Goldshire
	["{npc:1218}, north of {area:87}"] = "{npc:1218}, {area:87}'ın kuzeyinde",

	-- Step 47: Alchemist Mallory
	-- {npc:1215} Alchemist Mallory · {npc:1218} Herbalist Pomeroy
	["{npc:1215}, beside {npc:1218}"] = "{npc:1215}, {npc:1218}'un yanında",

	-- Step 48: Maybell Maclure
	-- {area:87} Goldshire · {area:64} Maclure Vineyards · {npc:251} Maybell Maclure
	["Follow the road south out of {area:87} to the {area:64}. {npc:251} waits by the house."] = "Yolu {area:87}'dan güneye, {area:64}'a kadar takip et. {npc:251} evin yanında bekler.",

	-- Step 49: Tommy Joe Stonefield
	["He stands by the river west of the farm."] = "Çiftliğin batısındaki nehrin kenarında durur.",

	-- Step 50: The Stonefield Farm
	["The Stonefield farm is west of the mine. Ma and \"Auntie\" Bernice stand by the house.\nShe sits inside the farmhouse."] = "Stonefield çiftliği madenin batısındadır. Ma ve \"Auntie\" Bernice evin yanında durur.\nO, çiftlik evinin içinde oturur.",

	-- Step 51: Billy Maclure
	-- {area:64} Maclure Vineyards
	["Billy plays in the {area:64}, east of the mine."] = "Billy, madenin doğusunda, {area:64}'da oynar.",

	-- Step 52: Elwynn Forest: kill these as you meet them
	-- {zone:1429} Elwynn Forest
	["{zone:1429}: kill these as you meet them"] = "{zone:1429}: karşına çıktıkça bunları öldür",
	-- {object:694855} Overgrown Duskweed
	-- plural, as words: Stonetusk Boars = {npc:113} Stonetusk Boar
	["{object:694855} grows in the fields around the vineyards and the Stonefield farm; Stonetusk Boars around them give the blood.\nStonetusk Boars graze between the vineyards and the farm."] = "{object:694855}, bağların ve Stonefield çiftliğinin çevresindeki tarlalarda yetişir; çevredeki Stonetusk Boars kanı verir.\nStonetusk Boars bağlar ile çiftlik arasında otlar.",
	-- {item:286215} Vial of Animal Blood
	-- plural, as words: Stonetusk Boars = {npc:113} Stonetusk Boar
	["{item:286215}: Stonetusk Boars"] = "{item:286215}: Stonetusk Boars",
	["Chunks of Boar Meat"] = "Chunks of Boar Meat",

	-- Step 53: "Auntie" Bernice Stonefield
	["\"Auntie\" Bernice Stonefield"] = "\"Auntie\" Bernice Stonefield",

	-- Step 55: Maclure Vineyards: kill these as you meet them
	-- {area:64} Maclure Vineyards
	["{area:64}: kill these as you meet them"] = "{area:64}: karşına çıktıkça bunları öldür",
	-- {npc:248464} Nimsy
	-- plural, as words: Kobold Miners = {npc:40} Kobold Miner
	["The mine is west of the vineyards. Kobold Miners and Tunnelers fill both levels; {npc:248464}, a named kobold, holds the picture book in the lower tunnels. {npc:248464} is elite: grouping up is advised."] = "Maden bağların batısındadır. Kobold Miners ve Tunnelers iki katı da doldurur; isimli bir kobold olan {npc:248464}, resimli kitabı alt tünellerde tutar. {npc:248464} elittir: grup kurman önerilir.",
	["Walk through the mine"] = "Madenin içinde dolaş",
	-- plural, as words: Large Candles = {item:772} Large Candle
	["Large Candles"] = "Large Candles",

	-- Step 56: Maclure Vineyards: kill these as you meet them
	-- {npc:248464} Nimsy
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:248464} (level 6 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklardır: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:248464} (6. seviye elit) için 2 kişilik bir grup gerekir. Yalnızsan atla: rota bu XP'yi sana daha sonra yaratık keserek geri kazandırır.",
	-- plural, as words: Lost Books = {item:248001} Lost Book · Kobold Miners = {npc:40} Kobold Miner
	["Lost Books: Kobold Miners and Tunnelers"] = "Lost Books: Kobold Miners ve Tunnelers",
	-- {npc:248464} Nimsy
	["Fun with Elementals: {npc:248464}"] = "Fun with Elementals: {npc:248464}",

	-- Step 57: Goldtooth
	-- {quest:87} Goldtooth · {area:57} Fargodeep Mine · {item:1972} Westfall Deed · {npc:248464} Nimsy · {npc:79} Narg the Taskmaster
	-- plural, as words: Defias Bandits = {npc:116} Defias Bandit
	["{quest:87} is inside the {area:57}, not on the hill above it: go in at the mouth and keep left to the back of the mine floor; don't take the stairs up. Defias Bandits around the vineyards drop a {item:1972} now and then: right-click it.\nCareful: {npc:248464} (6), a kobold deep in the mine, is elite, and {npc:79} (10, rare) walks the tunnels: pull the kobolds one at a time."] = "{quest:87}, {area:57}'ın içindedir, üstündeki tepede değil: ağzından gir ve maden zemininin en arkasına kadar solda kal; yukarı çıkan merdivene çıkma. Bağların çevresindeki Defias Bandits arada bir {item:1972} düşürür: ona sağ tıkla.\nDikkat: madenin derinliklerindeki bir kobold olan {npc:248464} (6) elittir ve {npc:79} (10, nadir) tünellerde dolaşır: kobold'ları teker teker çek.",
	-- {item:981} Bernice's Necklace
	["{item:981}; below ground"] = "{item:981}; yer altında",

	-- Step 58: Goldshire
	-- {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["{npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:377} (Priest'ler), {npc:328} (Mage'ler) ve {npc:917} (Rogue'lar) hanın üst katında durur: içerideki merdiveni kullan, ok katları ayırt edemez.",
	-- {npc:279} Morgan Pestle · {zone:1453} Stormwind · {zone:1436} Westfall
	["{npc:279} in {zone:1453} takes it (the {zone:1436} guide)"] = "{zone:1453}'deki {npc:279} teslim alır ({zone:1436} rehberi)",

	-- Step 60: Level 8.39
	["Level 8.39"] = "Seviye 8.39",
	-- {quest:91775} Book Return
	["If you skipped {quest:91775}, grind here to level 8.39 to stay on the route's plan."] = "{quest:91775} görevini atladıysan, rotanın planında kalmak için burada yaratık keserek 8.39 seviyesine ulaş.",
	-- {npc:40} Kobold Miner
	["grind on {npc:40}"] = "{npc:40} kes",

	-- Step 61: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 62: Shaman trainer
	["Shaman trainer"] = "Shaman eğitmeni",
	-- {npc:257446} Teo Hammerstorm · {zone:1426} Dun Morogh · {area:87} Goldshire
	["{npc:257446} in {zone:1426}; {area:87} has no shaman trainer"] = "{zone:1426}'daki {npc:257446}; {area:87}'da Shaman eğitmeni yok",

	-- Step 63: Druid trainer
	["Druid trainer"] = "Druid eğitmeni",
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {area:87} Goldshire
	["{npc:5504} in {zone:1453}; {area:87} has no druid trainer"] = "{zone:1453}'deki {npc:5504}; {area:87}'da Druid eğitmeni yok",

	-- Step 64: Jason Mathers
	-- {area:87} Goldshire · {npc:383} Jason Mathers
	["Head east out of {area:87} along the lake shore. {npc:383} stands on the shore north-east of town."] = "Göl kıyısı boyunca {area:87}'dan doğuya çık. {npc:383} kasabanın kuzeydoğusunda, kıyıda durur.",

	-- Step 65: Crystal Lake: kill these as you meet them
	-- {area:91} Tower of Azora · {npc:276180} Elder Finseer · {npc:261} Guard Thomas
	-- plural, as words: Prowlers = {npc:118} Prowler
	["The murlocs on the east shore drop the kelp. Skinners: Gray Forest Wolves roam the woods between the lake and the {area:91}; Prowlers further east give pelts too.\nCareful: {npc:276180}, a level 11 rare murloc, walks the river by {npc:261}' bridge, east of the Prowlers' woods: leave him be."] = "Doğu kıyıdaki murloc'lar yosunu düşürür. Skinning yapanlar: Gray Forest Wolves göl ile {area:91} arasındaki ormanlarda dolaşır; daha doğudaki Prowlers da post verir.\nDikkat: 11. seviye nadir bir murloc olan {npc:276180}, Prowlers ormanının doğusunda, {npc:261}'ın köprüsünün yanındaki nehirde dolaşır: onu rahat bırak.",
	-- plural, as words: Crystal Kelp Fronds = {item:1256} Crystal Kelp Frond
	["Crystal Kelp Fronds"] = "Crystal Kelp Fronds",

	-- Step 66: The Tower of Azora
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",
	-- {npc:248242} Hamish Bergwort · {npc:248248} Blixie Fitzwink
	["{npc:248242} and {npc:248248} stand at the foot of the tower."] = "{npc:248242} ve {npc:248248} kulenin dibinde durur.",

	-- Step 67: The bridge
	["The bridge"] = "Köprü",
	-- {npc:261} Guard Thomas · {npc:248265} Ormin Pelford
	["{npc:261} guards the bridge on the road east; {npc:248265} stands just across it."] = "{npc:261} doğuya giden yoldaki köprüyü korur; {npc:248265} köprünün hemen karşı tarafında durur.",

	-- Step 68: Downstream and Princess
	-- {quest:91733} Downstream · {npc:330} Princess
	["{quest:91733} and {npc:330}"] = "{quest:91733} ve {npc:330}",
	-- {item:247813} Waterlogged Saw · {npc:330} Princess · {area:62} Brackwell Pumpkin Patch · {npc:390} Porcine Entourage · {npc:261} Guard Thomas · {npc:248278} Croaky
	-- plural, as words: Young Forest Bears = {npc:822} Young Forest Bear · Prowlers = {npc:118} Prowler
	["The {item:247813}, Axe and Toolbox lie in the river south of the bridge. {npc:330}, a big boar, roots in the {area:62} west of the river with her {npc:390}: pull the piglets away first. Kill Young Forest Bears on the way; the Prowlers (level 9-10) wait for the walk back to {npc:261}, after the logging camp and the mine. Careful: {npc:248278} is a level 11 elite on the murloc shore. Only go for his head with a group; otherwise leave him: it's optional."] = "{item:247813}, Axe ve Toolbox köprünün güneyindeki nehirde durur. Büyük bir yaban domuzu olan {npc:330}, nehrin batısındaki {area:62}'te {npc:390} ile birlikte toprağı eşeler: önce yavru domuzları uzağa çek. Yolda Young Forest Bears öldür; Prowlers'ı (9-10. seviye) kereste kampı ve madenden sonra, {npc:261}'a dönerken kesersin. Dikkat: {npc:248278}, murloc kıyısında 11. seviye bir elittir. Kafası için yalnızca grupla git; yoksa onu rahat bırak: isteğe bağlıdır.",

	-- Step 69: Croaky
	-- {npc:248278} Croaky · {quest:91740} Croaky's Head
	["{npc:248278} is a level 11 elite on the murloc shore south of the bridge: grouping up is encouraged, look for people to do it with. {quest:91740} needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Right-click the head for its quest."] = "{npc:248278}, köprünün güneyindeki murloc kıyısında 11. seviye bir elittir: grup kurman önerilir, birlikte yapacak oyuncular ara. {quest:91740} için 2 kişilik bir grup gerekir. Yalnızsan atla: rota bu XP'yi sana daha sonra yaratık keserek geri kazandırır. Görevi için kafaya sağ tıkla.",

	-- Step 71: Level 8.85
	["Level 8.85"] = "Seviye 8.85",
	-- {quest:91740} Croaky's Head
	["If you skipped {quest:91740}, grind here to level 8.85 to stay on the route's plan."] = "{quest:91740} görevini atladıysan, rotanın planında kalmak için burada yaratık keserek 8.85 seviyesine ulaş.",
	-- {npc:1922} Gray Forest Wolf
	["grind on {npc:1922}"] = "{npc:1922} kes",

	-- Step 73: The Eastvale Logging Camp
	-- {area:88} Eastvale Logging Camp
	["The {area:88}"] = "{area:88}",
	-- {area:86} Stone Cairn Lake
	["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it.\nCareful: Elmpaw, a level 12 elite gnoll, walks the woods and hills from the logging camp north to {area:86} and the gnoll camps: keep clear of him when you see him coming."] = "Kamp köprünün kuzeydoğusundadır. Bundles of Wood kampın çevresinde ve kuzeyindeki ormanda durur.\nDikkat: 12. seviye elit bir gnoll olan Elmpaw, kereste kampından kuzeye, {area:86}'e ve gnoll kamplarına kadar ormanda ve tepelerde dolaşır: geldiğini görünce ondan uzak dur.",
	-- {npc:278} Sara Timberlain
	["{npc:278}, inside"] = "{npc:278}, içeride",

	-- Step 74: A half-eaten body
	["It lies by the river north-west of the logging camp."] = "Kereste kampının kuzeybatısında, nehrin kenarında.",

	-- Step 75: Stone Cairn Lake
	-- {area:86} Stone Cairn Lake · {object:56} Rolf's corpse · {npc:6866} Defias Bodyguard
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard · Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore.\nCareful: the Rogue Wizards cast from range and a {npc:6866} (10) walks the shore with them: pull them one at a time."] = "Defias Rogue Wizards {area:86} kıyılarında kamp kurmuştur; Red Linen Bandanas da düşürürler. {object:56}, kuzeydoğu kıyısındaki murloc köyünde durur.\nDikkat: Rogue Wizards uzaktan büyü yapar ve onlarla birlikte kıyıda bir {npc:6866} (10) dolaşır: onları teker teker çek.",
	-- plural, as words: Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Red Linen Bandanas"] = "Red Linen Bandanas",

	-- Step 76: The gnoll camps
	["The gnoll camps"] = "Gnoll kampları",
	-- {area:86} Stone Cairn Lake · {quest:91725} Stolen Enchanting Supplies
	["Riverpaw gnolls camp in the hills west of {area:86}; the {quest:91725} lie in their camps."] = "Riverpaw gnoll'ları {area:86} gölünün batısındaki tepelerde kamp kurar; {quest:91725} onların kamplarında durur.",

	-- Step 77: The Jasperlode Mine's entrance
	-- {quest:76} The Jasperlode Mine
	["{quest:76}'s entrance"] = "{quest:76} girişi",

	-- Step 78: Jasperlode Mine: kill these as you meet them
	-- {area:54} Jasperlode Mine
	["{area:54}: kill these as you meet them"] = "{area:54}: karşına çıktıkça bunları öldür",
	-- {item:247816} Mining Tools · {npc:471} Mother Fang · {npc:248474} Geosculptor Yip
	-- plural, as words: Kobold Geomancers = {npc:476} Kobold Geomancer · Mine Spiders = {npc:43} Mine Spider
	["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels.\nCareful: {npc:471} (7-10), the Mine Spiders (7-9) and {npc:248474} (7) are elites deep in the mine: pull the kobolds one at a time near the entrance and back out if an elite comes; they're easier with a friend."] = "Maden gnoll kamplarının güneybatısındadır. {item:247816} girişin yakınında durur; tünelleri Kobold Geomancers tutar.\nDikkat: {npc:471} (7-10), Mine Spiders (7-9) ve {npc:248474} (7) madenin derinliklerindeki elitlerdir: girişin yakınında kobold'ları teker teker çek ve bir elit gelirse geri çekil; bir arkadaşla daha kolaydırlar.",
	["Walk into the mine"] = "Madene gir",
	-- {npc:476} Kobold Geomancer · {area:54} Jasperlode Mine
	["{npc:476} walks around {area:54}: look inside the circle on the map"] = "{npc:476} {area:54} çevresinde dolaşır: haritadaki dairenin içine bak",

	-- Step 79: The Tower of Azora
	["Follow the hills south to the tower."] = "Tepeleri izleyerek güneye, kuleye git.",

	-- Step 80: Guard Thomas
	-- {area:91} Tower of Azora
	-- plural, as words: Prowlers = {npc:118} Prowler · Young Forest Bears = {npc:822} Young Forest Bear
	["Follow the road east past the {area:91} to the bridge. Finish the Prowlers and Young Forest Bears around the river south of it."] = "Yolu doğuya takip edip {area:91}'yı geçerek köprüye git. Köprünün güneyindeki nehrin çevresinde kalan Prowlers ve Young Forest Bears'ı da tamamla.",

	-- Step 82: Eldrin
	-- {npc:1103} Eldrin
	["{npc:1103}, at the logging camp"] = "{npc:1103}, kereste kampında",

	-- Step 83: Stone Cairn Lake
	-- {npc:6866} Defias Bodyguard
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["North-east of the logging camp. Defias Rogue Wizards camp on the shores of the lake.\nCareful: the Rogue Wizards cast from range and a {npc:6866} (10) walks the shore with them: pull them one at a time."] = "Kereste kampının kuzeydoğusunda. Defias Rogue Wizards gölün kıyılarında kamp kurmuştur.\nDikkat: Rogue Wizards uzaktan büyü yapar ve onlarla birlikte kıyıda bir {npc:6866} (10) dolaşır: onları teker teker çek.",

	-- Step 84: The Tower of Azora
	["Follow the hills south to the tower, on the road west."] = "Tepeleri güneye takip ederek batıya giden yolun üzerindeki kuleye git.",

	-- Step 85: Goldshire
	-- {area:87} Goldshire · {npc:6306} Helene Peltskinner · {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["Follow the road west back to {area:87}; {npc:6306} stands on the lake shore before town. {npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "Yolu batıya takip ederek {area:87}'a dön; {npc:6306} kasabadan önce göl kıyısında durur. {npc:377} (Priest'ler), {npc:328} (Mage'ler) ve {npc:917} (Rogue'lar) hanın üst katında durur: içerideki merdiveni kullan, ok katları ayırt edemez.",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}, inside"] = "{npc:6306}, içeride",
	-- {npc:240} Marshal Dughan
	["{npc:240}, while William brews"] = "{npc:240}, William demleme yaparken",
	-- {npc:514} Smith Argus · {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {zone:1436} Westfall
	["{npc:514}, at the smithy beside Dughan: {npc:1416} in {zone:1453} takes it (the {zone:1436} guide)"] = "{npc:514}, Dughan'ın yanındaki demirhanede: {zone:1453}'deki {npc:1416} teslim alır ({zone:1436} rehberi)",
	-- {npc:253} William Pestle
	["{npc:253}, back in the inn"] = "{npc:253}, yine handa",
	-- {npc:377} Priestess Josetta · {npc:376} High Priestess Laurena · {zone:1453} Stormwind
	["{npc:377}: {npc:376} in {zone:1453} takes it"] = "{npc:377}: {zone:1453}'deki {npc:376} teslim alır",
	-- {npc:328} Zaldimar Wefhellt · {npc:5497} Jennea Cannon · {zone:1453} Stormwind
	["{npc:328}: {npc:5497} in {zone:1453} takes it"] = "{npc:328}: {zone:1453}'deki {npc:5497} teslim alır",
	-- {npc:6121} Remen Marcot · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind
	["{npc:6121}: {npc:6122} in {zone:1453} takes it"] = "{npc:6121}: {zone:1453}'deki {npc:6122} teslim alır",

	-- Step 87: Jennea Cannon
	-- {area:87} Goldshire · {zone:1453} Stormwind · {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {quest:1861} Mirror Lake
	["Follow the road north from {area:87} into {zone:1453}. {npc:5497} stands in the Wizard's Sanctum, the tower of the {object:2101}; she gives you a flask for the {quest:1861} waterfall."] = "Yolu {area:87}'dan kuzeye, {zone:1453}'e kadar takip et. {npc:5497}, {object:2101}'ın kulesi olan Wizard's Sanctum'da durur; sana {quest:1861} şelalesi için bir şişe verir.",

	-- Step 89: Gakin the Darkbinder
	-- {area:87} Goldshire · {zone:1453} Stormwind · {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["Follow the road north from {area:87} into {zone:1453}. {npc:6122} waits in the cellar of the {object:2164}, in the {object:2101}."] = "Yolu {area:87}'dan kuzeye, {zone:1453}'e kadar takip et. {npc:6122}, {object:2101}'daki {object:2164}'in mahzeninde bekler.",

	-- Step 90: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Buradayken: {npc:11867}'den Staves öğren ({object:2096}, 10 gümüş); seviye atlarken bir asa, tek elli bir silahtan daha çok büyü statı taşır.",

	-- Step 91: Mirror Lake
	-- {quest:1861} Mirror Lake · {zone:1453} Stormwind · {zone:1436} Westfall
	["The {quest:1861} waterfall is south-west of {zone:1453}'s main gate, on the way west to {zone:1436}."] = "{quest:1861} şelalesi, {zone:1453}'in ana kapısının güneybatısında, batıya {zone:1436}'a giden yolun üzerindedir.",

	-- Step 92: Surena Caledon
	-- {area:87} Goldshire · {area:62} Brackwell Pumpkin Patch · {npc:881} Surena Caledon
	["Head back out through {area:87} and east along the road to the {area:62}. {npc:881} (level 9) stands by its farmhouse."] = "{area:87} üzerinden yeniden çık ve yol boyunca doğuya, {area:62}'e git. {npc:881} (9. seviye) çiftlik evinin yanında durur.",

	-- Step 93: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {area:1519} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} and the summoning circle are in the cellar of the {object:2164}, in {area:1519}'s {object:2101}."] = "{npc:6122} ve çağırma çemberi, {area:1519}'deki {object:2101} içinde, {object:2164}'in mahzenindedir.",
	["Subdue the voidwalker"] = "Voidwalker'ı boyun eğdir",

	-- Step 94: Back to Elwynn Forest
	-- {zone:1429} Elwynn Forest
	["Back to {zone:1429}"] = "{zone:1429} bölgesine dön",

	-- Step 95: Taming the Beast
	-- {npc:251507} Josephine Carson · {area:87} Goldshire · {item:266158} Taming Rod · {area:64} Maclure Vineyards · {area:18} Crystal Lake
	-- plural, as words: Rockhide Boars = {npc:524} Rockhide Boar · Young Forest Bears = {npc:822} Young Forest Bear
	["{npc:251507} stands with the {area:87} trainers. Each of her quests comes with a {item:266158} for the beast she names, and the rod goes back to her. Rockhide Boars and Young Forest Bears roam the hills south of the {area:64}, Gray Forest Wolves the woods east of {area:18}."] = "{npc:251507}, {area:87} eğitmenlerinin yanında durur. Her görevi, adını verdiği hayvan için bir {item:266158} ile gelir; çubuk da ona geri götürülür. Rockhide Boar ve Young Forest Bear'lar {area:64}'ın güneyindeki tepelerde, Gray Forest Wolf'lar ise {area:18}'in doğusundaki ormanlarda dolaşır.",
	-- {npc:524} Rockhide Boar · {item:266158} Taming Rod
	-- was: ["{npc:524}: tame it with the {item:15908}"] = "{npc:524}: Zähme ihn mit {item:15908}"
	["{npc:524}: tame it with the {item:266158}"] = "{npc:524}: {item:266158} ile evcilleştir",
	-- {npc:524} Rockhide Boar
	["Tame {npc:524}"] = "{npc:524} evcilleştir",
	-- {npc:1922} Gray Forest Wolf · {item:266158} Taming Rod
	-- was: ["{npc:1922}: tame it with the {item:15908}"] = "{npc:1922}: Zähme ihn mit {item:15908}"
	["{npc:1922}: tame it with the {item:266158}"] = "{npc:1922}: {item:266158} ile evcilleştir",
	-- {npc:1922} Gray Forest Wolf
	["Tame {npc:1922}"] = "{npc:1922} evcilleştir",
	-- {npc:822} Young Forest Bear · {item:266158} Taming Rod
	-- was: ["{npc:822}: tame it with the {item:15908}"] = "{npc:822}: Zähme ihn mit {item:15908}"
	["{npc:822}: tame it with the {item:266158}"] = "{npc:822}: {item:266158} ile evcilleştir",
	-- {npc:822} Young Forest Bear
	["Tame {npc:822}"] = "{npc:822} evcilleştir",
	-- {npc:258930} Isaac Chan · {spell:5149} Beast Training
	["{npc:258930}, beside her: {spell:5149}"] = "{npc:258930}, onun yanında: {spell:5149}",

	-- Step 96: Maybell Maclure
	-- {area:64} Maclure Vineyards
	["South down the road to the {area:64}."] = "Yoldan güneye, {area:64}'a git.",

	-- Step 97: The Stonefield Farm
	-- {npc:894} Homer Stonefield · {quest:91736} Applejack Still
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["{npc:894} sells the Shiny Red Apples for the {quest:91736}. Apples looted from kobolds and crates count too: the purchase ticks itself once you have four."] = "{npc:894}, {quest:91736} için Shiny Red Apples satar. Kobold'lardan ve sandıklardan toplanan elmalar da sayılır: dört elman olunca satın alma hedefi kendiliğinden tamamlanır.",
	-- {npc:894} Homer Stonefield · {quest:91736} Applejack Still
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["Shiny Red Apples, from {npc:894}, for the {quest:91736}"] = "Shiny Red Apples, {npc:894}'den, {quest:91736} için",

	-- Step 98: The Applejack Still
	-- {quest:91736} Applejack Still
	["The {quest:91736}"] = "{quest:91736}",
	-- {quest:91736} Applejack Still · {area:120} Westbrook Garrison · {item:247824} Thunder Applejack · {npc:955} Sergeant De Vries
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["The {quest:91736} stands north of the {area:120}. Click it with four Shiny Red Apples in your bags: it takes them and gives you a {item:247824} on the spot (the quest never shows in your quest log). Keep the Applejack for {npc:955}: don't drink it."] = "{quest:91736}, {area:120}'un kuzeyinde durur. Çantanda dört Shiny Red Apples varken ona tıkla: elmaları alır ve sana hemen bir {item:247824} verir (görev, görev günlüğünde hiç görünmez). Applejack'i {npc:955} için sakla: içme.",
	-- {item:247824} Thunder Applejack
	["{item:247824}, from the still"] = "{item:247824}, imbikten",

	-- Step 99: Westbrook Garrison
	-- {area:120} Westbrook Garrison · {zone:1436} Westfall · {npc:963} Deputy Rainer · {npc:955} Sergeant De Vries · {quest:91738} An Apple Treat · {item:247824} Thunder Applejack
	["Follow the road south to the {area:120}, on the way into {zone:1436}. {npc:963} stands outside the barracks; {npc:955} stands inside. He has {quest:91738} only while you carry the {item:247824}: talk to him and it goes straight to the hand-in."] = "Yolu güneye, {zone:1436}'a girerken yolun üzerindeki {area:120}'a kadar takip et. {npc:963} kışlanın dışında, {npc:955} içeride durur. {quest:91738} görevi yalnızca {item:247824} üzerindeyken onda görünür: onunla konuş, görev doğrudan teslim aşamasına geçer.",
	-- {npc:963} Deputy Rainer · {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["{npc:963}: for {npc:234} at {area:108}"] = "{npc:963}: {area:108}'deki {npc:234} için",

	-- Step 100: Sergeant De Vries
	-- {npc:955} Sergeant De Vries · {item:247824} Thunder Applejack
	["{npc:955}: he wants your {item:247824}; inside"] = "{npc:955}: senin {item:247824}'ini istiyor; içeride",

	-- Step 101: Forest's Edge
	-- {zone:1436} Westfall
	-- plural, as words: Riverpaw Runts = {npc:97} Riverpaw Runt
	["Riverpaw Runts and Outrunners hold the hills south of the garrison, along the {zone:1436} border."] = "Riverpaw Runts ve Outrunners, garnizonun güneyindeki tepeleri, {zone:1436} sınırı boyunca tutar.",
	-- plural, as words: Painted Gnoll Armbands = {item:782} Painted Gnoll Armband
	["Painted Gnoll Armbands"] = "Painted Gnoll Armbands",
}
