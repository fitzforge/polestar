-- Turkish (trTR): the guide forever/alliance/05-duskwood (forever/alliance/05-duskwood.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "{area:42}'a uç",
	-- {area:42} Darkshire · {zone:1431} Duskwood · {area:69} Lakeshire
	["Fly to {area:42} for {zone:1431}'s second loop: from {area:69}'s gryphon master if you come from the Redridge guide."] = "{zone:1431}'un ikinci turu için {area:42}'a uç: Redridge rehberinden geliyorsan {area:69}'daki grifon ustasından.",
	-- {npc:6790} Innkeeper Trelayne
	["{npc:6790}, Scarlet Raven Tavern"] = "{npc:6790}, Scarlet Raven Tavern",

	-- Step 2: Blind Mary
	-- {area:42} Darkshire · {area:121} Tranquil Gardens Cemetery
	["Her house stands on the hill south-east of {area:42}, above the {area:121}."] = "Evi {area:42}'ın güneydoğusundaki tepede, {area:121}'nin yukarısında.",
	["Inside"] = "İçeride",
	-- {item:1946} Mary's Looking Glass · {npc:511} Insane Ghoul
	["{item:1946}: the {npc:511}, in the crypt of the cemetery just below"] = "{item:1946}: hemen aşağıdaki mezarlığın mahzenindeki {npc:511}",

	-- Step 3: Tranquil Gardens Cemetery
	-- {npc:511} Insane Ghoul · {area:121} Tranquil Gardens Cemetery · {area:42} Darkshire · {quest:101} The Totem of Infliction
	-- plural, as words: Skeletal Warriors = {npc:48} Skeletal Warrior · Skeleton Fingers = {item:2378} Skeleton Finger
	["The {npc:511} (26) hides in the small crypt by the {area:121}, south of {area:42}; the glass is inside. The Skeletal Warriors, Mages and Horrors (20-24) outside drop Skeleton Fingers for {quest:101}."] = "",
	-- {item:1946} Mary's Looking Glass
	["{item:1946}; inside"] = "{item:1946}; içeride",
	-- {item:2378} Skeleton Finger
	["{item:2378}, from the Tranquil Gardens skeletons"] = "",
	-- {quest:337} An Old History Book · {zone:1431} Duskwood
	["{quest:337}: a rare drop from {zone:1431}'s mobs"] = "{quest:337}: {zone:1431} yaratıklarından nadiren düşer",

	-- Step 4: Viktori Prism'Antras
	-- {area:42} Darkshire · {npc:276} Viktori Prism'Antras
	["North into {area:42}: {npc:276}'s house stands at the east end of town, on the way in."] = "Kuzeyden {area:42}'a gir: {npc:276}'ın evi kasabanın doğu ucunda, giriş yolunun üzerinde.",
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}, inside"] = "{npc:276}, içeride",
	-- {quest:177} Look to the Stars · {zone:1431} Duskwood
	["{quest:177}: the ogres of Vul'Gol, on your {zone:1431} return"] = "{quest:177}: Vul'Gol'daki ogre'lar, {zone:1431}'a döndüğünde",

	-- Step 6: Abercrombie
	["Head west along the road once more."] = "Yol boyunca bir kez daha batıya git.",

	-- Step 7: Raven Hill Cemetery: kill these as you meet them
	-- {area:492} Raven Hill Cemetery
	["{area:492}: kill these as you meet them"] = "{area:492}: bunları karşılaştıkça öldür",
	-- {npc:311} Sven Yorgen · {area:94} Raven Hill · {quest:57} The Night Watch · {npc:522} Mor'Ladim
	-- plural, as words: Flesh Eaters = {npc:3} Flesh Eater · Ghoul Fangs = {item:1129} Ghoul Fang · Skeletal Fiends = {npc:531} Skeletal Fiend · Skeletal Horrors = {npc:202} Skeletal Horror
	["On the way west to {npc:311}: Flesh Eaters (24-25) prowl the cemetery's eastern edge for Ghoul Fangs, and Skeletal Fiends and Skeletal Horrors (23-25) walk the southern half north of {area:94} for {quest:57}. {npc:522} (35, elite) wanders the western graves: keep away from him."] = "",
	-- {item:1129} Ghoul Fang
	-- plural, as words: Flesh Eaters = {npc:3} Flesh Eater
	["{item:1129}, from the Flesh Eaters on the eastern edge"] = "",

	-- Step 8: Gooey Spider Legs
	-- plural, as words: Gooey Spider Legs = {item:2251} Gooey Spider Leg
	["Gooey Spider Legs"] = "Gooey Spider Legs",
	-- {npc:311} Sven Yorgen
	-- plural, as words: Carrion Recluses = {npc:949} Carrion Recluse · Venom Web Spiders = {npc:217} Venom Web Spider · Pygmy Venom Web Spiders = {npc:539} Pygmy Venom Web Spider · Green Recluses = {npc:569} Green Recluse
	["Carrion Recluses lurk in the woods on the way west, and Venom Web Spiders, Pygmy Venom Web Spiders and Green Recluses crawl just south of {npc:311}'s camp: each can drop a leg."] = "Batıya giderken ormanda Carrion Recluses pusuda bekler; Venom Web Spiders, Pygmy Venom Web Spiders ve Green Recluses da {npc:311}'in kampının hemen güneyinde dolaşır: hepsi bacak düşürebilir.",

	-- Step 9: Lars
	-- {npc:893} Lars · {npc:311} Sven Yorgen
	["{npc:893}, at {npc:311}'s camp"] = "{npc:893}, {npc:311}'in kampında",

	-- Step 11: Moonbrook
	-- {quest:67} The Legend of Stalvan · {npc:311} Sven Yorgen · {zone:1436} Westfall · {area:20} Moonbrook · {object:3643} Old Footlocker · {area:42} Darkshire
	["{quest:67}: west from {npc:311}'s camp over the border into {zone:1436} and on to {area:20}, where the {object:3643} stands among the Defias (15-18). Then hearth back to {area:42}."] = "{quest:67}: {npc:311}'in kampından batıya, sınırı geçip {zone:1436}'a, oradan da {area:20}'a git; {object:3643} orada Defias'ların (15-18) arasında duruyor. Sonra Hearthstone ile {area:42}'a dön.",

	-- Step 12: Moonbrook
	-- {quest:67} The Legend of Stalvan · {object:3643} Old Footlocker · {area:20} Moonbrook · {area:42} Darkshire
	["{quest:67}: the {object:3643} in {area:20}, among the Defias (15-18), holds the next part. Then hearth back to {area:42}."] = "{quest:67}: {area:20}'ta, Defias'ların (15-18) arasındaki {object:3643} sonraki parçayı içeriyor. Sonra Hearthstone ile {area:42}'a dön.",

	-- Step 13: Back to Darkshire
	-- {area:42} Darkshire
	["Back to {area:42}"] = "{area:42}'a dönüş",
	-- {area:42} Darkshire
	["Hearth back to {area:42} if you bound at the Scarlet Raven Tavern on the first loop, or head back east along the road."] = "İlk turda Hearthstone'unu Scarlet Raven Tavern'a bağladıysan Hearthstone ile {area:42}'a dön; yoksa yol boyunca doğuya geri git.",
	-- {npc:265} Madame Eva
	["{npc:265}, inside"] = "{npc:265}, içeride",
	-- {npc:267} Clerk Daltry
	["{npc:267}, in the town hall"] = "{npc:267}, belediye binasında",
	-- {npc:264} Commander Althea Ebonlocke
	["{npc:264}, in the town hall"] = "{npc:264}, belediye binasında",
	-- {npc:264} Commander Althea Ebonlocke · {npc:289} Abercrombie
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader
	["{npc:264}: the Plague Spreaders, with {npc:289}'s ghouls on the next trip west"] = "{npc:264}: Plague Spreader'lar, bir sonraki batı turunda {npc:289}'nin ghoul'larıyla birlikte",
	-- {npc:273} Tavernkeep Smitts
	["{npc:273}, in the tavern"] = "{npc:273}, handa",

	-- Step 14: Clerk Daltry
	-- {quest:68} The Legend of Stalvan · {npc:267} Clerk Daltry
	["{quest:68}: {npc:267}, in the town hall, takes the footlocker's contents."] = "{quest:68}: Belediye binasındaki {npc:267}, sandığın içindekileri teslim alır.",
	-- {npc:267} Clerk Daltry · {npc:295} Innkeeper Farley · {area:87} Goldshire · {zone:1453} Stormwind
	["{npc:267}: for {npc:295} in {area:87}, on the walk north to {zone:1453}"] = "{npc:267}: {zone:1453}'e kuzeye yürürken uğrayacağın {area:87}'daki {npc:295} için",

	-- Step 15: Chef Grual
	-- {npc:272} Chef Grual
	["{npc:272} is in the Scarlet Raven Tavern too."] = "{npc:272} da Scarlet Raven Tavern'da.",
	-- {npc:288} Jitters · {area:94} Raven Hill
	["For {npc:288}, at {area:94} on the way west"] = "Batıya giderken {area:94}'deki {npc:288} için",

	-- Step 16: Chef Grual
	-- {npc:272} Chef Grual
	["{npc:272} is in the Scarlet Raven Tavern."] = "{npc:272} Scarlet Raven Tavern'da.",

	-- Step 17: Rot Blossoms
	-- plural, as words: Rot Blossoms = {item:1598} Rot Blossom
	["Rot Blossoms"] = "Rot Blossoms",
	-- {area:42} Darkshire · {area:121} Tranquil Gardens Cemetery
	-- plural, as words: Skeletal Horrors = {npc:202} Skeletal Horror · Rot Blossoms = {item:1598} Rot Blossom
	["Skeletal Horrors walk the hillside between {area:42} and the {area:121}, south-east of town; they drop the Rot Blossoms."] = "Skeletal Horrors, kasabanın güneydoğusunda, {area:42} ile {area:121} arasındaki yamaçta dolaşır; Rot Blossoms onlardan düşer.",

	-- Step 19: Abercrombie
	["Head west to the hermit once more."] = "Bir kez daha batıya, münzeviye git.",

	-- Step 20: Ghoul Ribs
	-- plural, as words: Ghoul Ribs = {item:884} Ghoul Rib
	["Ghoul Ribs"] = "Ghoul Ribs",
	-- {area:492} Raven Hill Cemetery · {npc:522} Mor'Ladim · {npc:948} Rotted One · {spell:3428} Summon Flesh Eating Worms · {npc:503} Lord Malathrom · {npc:771} Commander Felstrom · {npc:1200} Morbent Fel
	-- plural, as words: Flesh Eaters = {npc:3} Flesh Eater · Bone Chewers = {npc:210} Bone Chewer · Plague Spreaders = {npc:604} Plague Spreader
	-- was: ["Every ghoul of the {area:492}'s northern half can drop a rib: Flesh Eaters and Bone Chewers (24-27) are the easier kills; Plague Spreaders and Brain Eaters (27-29) drop them too. {npc:522}, an elite, wanders the graves: keep away from him.\nCareful: A {npc:948} casts {spell:3428} as it dies, which brings extra adds.\nCareful: {npc:503} (31) and {npc:771} (32), both rares, haunt the cemetery's north and west, and {npc:1200} (32, elite) keeps to the house at its western edge: leave them be."] = "{area:492}'nin kuzey yarısındaki her ghoul kaburga düşürebilir: Flesh Eaters ve Bone Chewers (24-27) daha kolay ölür; Plague Spreaders ve Brain Eaters (27-29) da düşürür. Elit {npc:522} mezarların arasında geziniyor: ondan uzak dur.\nDikkat: {npc:948} ölürken {spell:3428} büyüsünü yapar, bu da ek yaratıklar getirir.\nDikkat: İkisi de nadir yaratık olan {npc:503} (31) ve {npc:771} (32) mezarlığın kuzeyinde ve batısında dolaşır, {npc:1200} (32, elit) de batı ucundaki evde durur: onlara bulaşma."
	["Every ghoul of the {area:492}'s north-eastern edge can drop a rib: Flesh Eaters and Bone Chewers (24-27) are the easier kills; Plague Spreaders (27-28) roam the same edge. {npc:522}, an elite, wanders the southern graves: keep away from him.\nCareful: A {npc:948} casts {spell:3428} as it dies, which brings extra adds.\nCareful: {npc:503} (31) and {npc:771} (32), both rares, haunt the cemetery's north and west, and {npc:1200} (32, elite) keeps to the house at its western edge: leave them be."] = "",
	-- {npc:604} Plague Spreader · {quest:58} The Night Watch
	["{npc:604}, for {quest:58}"] = "{npc:604}, {quest:58} görevi için",

	-- Step 22: Jitters
	-- {npc:288} Jitters · {area:94} Raven Hill
	["{npc:288} hides in the house at the west end of {area:94}."] = "{npc:288}, {area:94}'in batı ucundaki evde saklanıyor.",

	-- Step 25: Skeletal Raiders
	-- plural, as words: Skeletal Raiders = {npc:1110} Skeletal Raider
	["Skeletal Raiders"] = "Skeletal Raiders",
	-- {area:492} Raven Hill Cemetery · {npc:311} Sven Yorgen · {npc:522} Mor'Ladim · {npc:771} Commander Felstrom
	-- plural, as words: Skeletal Raiders = {npc:1110} Skeletal Raider
	["From level 28: work the Skeletal Raiders, Healers and Warders on the northern graves of {area:492}, just east of {npc:311}'s camp.\nCareful: The Warders are 28-29 and the skeletons stand close together: pull one at a time.\nCareful: {npc:522}, an elite (35), wanders the southern graves, and {npc:771} (32, rare) haunts the west part: watch for both."] = "",
	-- {npc:1110} Skeletal Raider
	["{npc:1110} (northern graves)"] = "",
	-- {npc:787} Skeletal Healer
	["{npc:787} (northern graves)"] = "",
	-- {npc:785} Skeletal Warder
	["{npc:785} (northern graves)"] = "",

	-- Step 26: Sven Yorgen
	-- {zone:1453} Stormwind · {area:150} Menethil Harbor · {zone:1437} Wetlands
	["Next: training, then the flight from {zone:1453} to {area:150} for the {zone:1437}."] = "Sırada: eğitim, sonra {zone:1437} için {zone:1453}'den {area:150}'a uçuş.",
	-- {npc:1212} Bishop Farthing · {zone:1453} Stormwind
	["For {npc:1212} in {zone:1453}'s Cathedral, on the walk north"] = "Kuzeye yürürken, {zone:1453}'deki Cathedral'da bulunan {npc:1212} için",

	-- Step 28: Agent Kearnen
	-- {area:94} Raven Hill · {zone:1436} Westfall · {npc:7024} Agent Kearnen · {npc:7053} Klaven Mortwake · {npc:7051} Malformed Defias Drone
	["Head west along the road out of {area:94} into {zone:1436}. {npc:7024} watches {npc:7053}'s tower from the hills just inside the border. The {npc:7051} (level 23) guarding the tower carries its key; Klaven's journal is in the chest at the top."] = "{area:94}'den çıkan yol boyunca batıya, {zone:1436}'a git. {npc:7024}, sınırın hemen içindeki tepelerden {npc:7053}'in kulesini gözlüyor. Kuleyi koruyan {npc:7051} (23. seviye) kulenin anahtarını taşır; Klaven'in günlüğü en üstteki sandıkta.",
	-- {item:7908} Klaven Mortwake's Journal
	["{item:7908}, in the chest"] = "{item:7908}, sandıkta",

	-- Step 29: Master Mathias Shaw
	-- {area:1519} Stormwind · {object:2100} Old Town
	["Head north through Elwynn to {area:1519}; Mathias Shaw is at SI:7 in {object:2100}."] = "Elwynn'den geçerek kuzeye, {area:1519}'e git; Mathias Shaw, {object:2100}'daki SI:7'de.",
	-- {npc:332} Master Mathias Shaw · {item:18160} Recipe: Thistle Tea
	["{npc:332}: Poisons, and {item:18160}"] = "{npc:332}: Poisons ve {item:18160}",
	-- {quest:2607} The Touch of Zanzil · {npc:7207} Doc Mixilpixil
	["{quest:2607}: {npc:7207}, in the cellar of the Barracks"] = "{quest:2607}: Barracks'ın mahzenindeki {npc:7207}",
	-- {npc:7207} Doc Mixilpixil
	["/lay down beside {npc:7207}"] = "{npc:7207}'in yanında /lay down komutuyla uzan",
	-- {item:3372} Leaded Vial · {npc:1313} Maria Lumere
	["{item:3372}: {npc:1313}, Alchemy Supplies"] = "{item:3372}: {npc:1313}, Alchemy Supplies",
	-- {item:4371} Bronze Tube · {object:2096} Trade District · {npc:5519} Billibub Cogspinner
	["{item:4371}: the Auction House, {object:2096}; {npc:5519} keeps one and is nearly always sold out"] = "{item:4371}: Auction House, {object:2096}; {npc:5519} de bir tane bulundurur ama neredeyse her zaman tükenmiştir",

	-- Step 30: Elwynn Forest
	-- {area:94} Raven Hill · {area:87} Goldshire · {zone:1453} Stormwind
	["North from {area:94} through Elwynn: {area:87} is on the road to {zone:1453}."] = "{area:94}'den Elwynn üzerinden kuzeye: {area:87}, {zone:1453} yolunun üzerinde.",

	-- Step 31: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",
	["Your new spells"] = "Yeni büyülerin",

	-- Step 32: Innkeeper Farley
	-- {quest:69} The Legend of Stalvan · {npc:295} Innkeeper Farley · {area:87} Goldshire
	["{quest:69}: {npc:295} is in {area:87}'s Lion's Pride Inn; the chest with the letter is upstairs."] = "{quest:69}: {npc:295}, {area:87}'daki Lion's Pride Inn'de; mektubun olduğu sandık üst katta.",
	-- {item:910} An Undelivered Letter · {object:1560} Storage Chest
	["{item:910}, from the {object:1560} upstairs"] = "{item:910}, üst kattaki {object:1560}'ten",

	-- Step 33: Caretaker Folsom
	-- {zone:1453} Stormwind · {npc:297} Caretaker Folsom · {object:1561} Sealed Crate
	["On into {zone:1453}: {npc:297} (the arrow shows him) takes the letter; the {object:1561} beside him holds the next clue."] = "Devam et, {zone:1453}'e gir: mektubu {npc:297} (ok onu gösteriyor) alır; yanındaki {object:1561} bir sonraki ipucunu içeriyor.",
	-- {object:1561} Sealed Crate
	["{object:1561}, beside him"] = "{object:1561}, yanında",

	-- Step 34: Brother Paxton: Rethban Ore
	-- {area:24} Northshire Abbey · {quest:347} Rethban Ore · {npc:951} Brother Paxton · {zone:1453} Stormwind
	["Quick stop north in {area:24} to hand the {quest:347} to {npc:951} before heading into {zone:1453}."] = "",
	-- {npc:951} Brother Paxton · {area:24} Northshire Abbey
	["{npc:951}, inside {area:24}"] = "",
	-- {quest:346} Return to Kristoff · {zone:1453} Stormwind · {object:2098} Cathedral Square
	["{quest:346}, in {zone:1453}'s {object:2098}"] = "",

	-- Step 35: Brother Paxton: Return to Kristoff
	-- {quest:346} Return to Kristoff
	["{quest:346}: catch-up if 347 was handed in before this guide"] = "",

	-- Step 37: Bishop Farthing
	-- {zone:1453} Stormwind · {npc:1212} Bishop Farthing · {npc:1217} Glorin Steelbrow · {area:150} Menethil Harbor
	["On into {zone:1453}: {npc:1212} stands in the Cathedral of Light, on the way to the gryphon master. His next quest is for {npc:1217} in {area:150}, where the flight lands."] = "Devam et, {zone:1453}'e gir: {npc:1212}, grifon ustasına giden yolda, Cathedral of Light'ta duruyor. Bir sonraki görevi, uçuşun indiği {area:150}'daki {npc:1217} için.",
	-- {npc:1212} Bishop Farthing
	["{npc:1212}, in the Cathedral of Light"] = "{npc:1212}, Cathedral of Light'ta",
	-- {npc:1217} Glorin Steelbrow · {area:150} Menethil Harbor · {zone:1437} Wetlands
	["For {npc:1217} in {area:150} (the {zone:1437} guide)"] = "{area:150}'daki {npc:1217} için ({zone:1437} rehberi)",

	-- Step 38: Gazin Tenorm
	-- {zone:1453} Stormwind · {npc:6173} Gazin Tenorm · {npc:6171} Duthorian Rall
	["On into {zone:1453}: {npc:6173} and {npc:6171} are in the Cathedral of Light, on the way to the gryphon master."] = "Devam et, {zone:1453}'e gir: {npc:6173} ve {npc:6171}, grifon ustasına giden yolda, Cathedral of Light'ta.",
	["Cathedral of Light"] = "Cathedral of Light",

	-- Step 39: Gazin Tenorm
	-- {item:6846} Defias Script · {npc:6173} Gazin Tenorm · {quest:1787} The Tome of Divinity
	["The {item:6846} is already with {npc:6173}: take the last part of {quest:1787} from him, in the Cathedral of Light."] = "{item:6846} zaten {npc:6173}'da: Cathedral of Light'ta ondan {quest:1787} görevinin son kısmını al.",

	-- Step 40: Duthorian Rall
	-- {npc:6171} Duthorian Rall · {npc:6173} Gazin Tenorm
	["{npc:6171} stands in the Cathedral of Light, beside {npc:6173}."] = "{npc:6171}, Cathedral of Light'ta, {npc:6173}'un yanında duruyor.",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}: Redemption"] = "{npc:6171}: Redemption",

	-- Step 41: Stormwind
	-- {zone:1453} Stormwind · {object:28027} Dwarven District
	["{zone:1453}'s {object:28027}"] = "{zone:1453}'deki {object:28027}",

	-- Step 42: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "{zone:1455}'a giden tram",

	-- Step 43: Shaman training
	["Shaman training"] = "Shaman eğitimi",
	-- {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:28027} Dwarven District · {zone:1455} Ironforge · {npc:258098} Eldrun Stormbreaker
	["{zone:1453} has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455}, train with {npc:258098}, then ride the tram back."] = "{zone:1453}'de Shaman eğitmeni yok: {object:28027}'ten {area:2257} ile {zone:1455}'a git, {npc:258098} ile eğitim al, sonra tram'la geri dön.",

	-- Step 44: Rogue training
	["Rogue training"] = "Rogue eğitimi",
	-- {zone:1453} Stormwind
	["Train here, in {zone:1453}, before you go on."] = "Devam etmeden önce burada, {zone:1453}'de eğitim al.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Every ghoul of the {area:492}'s northern half can drop a rib: Flesh Eaters and Bone Chewers (24-27) are the easier kills; Plague Spreaders and Brain Eaters (27-29) drop them too. {npc:522}, an elite, wanders the graves: keep away from him.\nCareful: A {npc:948} casts {spell:3428} as it dies, which brings extra adds.\nCareful: {npc:503} (31) and {npc:771} (32), both rares, haunt the cemetery's north and west, and {npc:1200} (32, elite) keeps to the house at its western edge: leave them be."] = "{area:492}'nin kuzey yarısındaki her ghoul kaburga düşürebilir: Flesh Eaters ve Bone Chewers (24-27) daha kolay ölür; Plague Spreaders ve Brain Eaters (27-29) da düşürür. Elit {npc:522} mezarların arasında geziniyor: ondan uzak dur.\nDikkat: {npc:948} ölürken {spell:3428} büyüsünü yapar, bu da ek yaratıklar getirir.\nDikkat: İkisi de nadir yaratık olan {npc:503} (31) ve {npc:771} (32) mezarlığın kuzeyinde ve batısında dolaşır, {npc:1200} (32, elit) de batı ucundaki evde durur: onlara bulaşma.",
	-- ["From level 28: the Skeletal Raiders, Healers and Warders stand in the west part of the {area:492}, just east of {npc:311}'s camp.\nCareful: The Warders are 28-29 and the skeletons stand close together: pull one at a time.\nCareful: {npc:522}, an elite (35), wanders these graves too, and {npc:771} (32, rare) haunts the west part: keep away from both."] = "28. seviyeden itibaren: Skeletal Raiders, Healers ve Warders, {area:492}'nin batı kısmında, {npc:311}'in kampının hemen doğusunda durur.\nDikkat: Warders 28-29 seviyesinde ve iskeletler birbirine yakın duruyor: tek tek çek.\nDikkat: Elit {npc:522} (35) bu mezarlarda da geziniyor, {npc:771} (32, nadir) de batı kısmında dolaşıyor: ikisinden de uzak dur.",
	-- ["On the way west to {npc:311}: Skeletal Fiends and Skeletal Horrors walk the cemetery's southern half, north of {area:94}. {npc:522}, an elite, wanders the graves: keep away from him."] = "Batıya, {npc:311}'e giderken: Skeletal Fiends ve Skeletal Horrors, {area:94}'in kuzeyinde, mezarlığın güney yarısında dolaşır. Elit {npc:522} mezarların arasında geziniyor: ondan uzak dur.",
	-- ["The {npc:511} (26) hides in the small crypt by the {area:121}, south of {area:42}; the glass is inside."] = "{npc:511} (26), {area:42}'ın güneyinde, {area:121} yanındaki küçük mahzende saklanıyor; ayna içeride.",
}
