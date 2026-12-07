-- Turkish (trTR): the guide forever/class/warrior/heirloom-weapon (forever/class/warrior/heirloom-weapon.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:71} Defensive Stance
	["{spell:71} and a Weapon (Horde)"] = "{spell:71} ve bir silah (Horde)",
	-- {spell:71} Defensive Stance · {npc:5810} Uzzek · {area:159} Brill
	["{spell:71} at 10 and a one-hand weapon of your choice: {npc:5810}'s road, {area:159}'s crypt, or the Skybreaker shield."] = "10. seviyede {spell:71} ve seçtiğin tek elli bir silah: {npc:5810} yolu, {area:159} mahzeni ya da Skybreaker kalkanı.",

	-- Step 1: Seena Skybreaker in Valanaar
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar
	["{npc:252377} in {area:16638}"] = "{area:16638}'daki {npc:252377}",
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar · {npc:257196} Zaal Stormshield · {area:16629} Shrine of Akir
	["At 10, {npc:252377} stands with the trainers by {area:16638}'s west gate. A cultist, {npc:257196}, holds her family's shield at the {area:16629}."] = "10. seviyede {npc:252377}, {area:16638}'ın batı kapısının yanında eğitmenlerle birlikte duruyor. Bir tarikatçı olan {npc:257196}, ailesinin kalkanını {area:16629}'de tutuyor.",

	-- Step 2: Zaal Stormshield
	-- {area:16638} Valanaar · {area:16629} Shrine of Akir · {npc:257196} Zaal Stormshield · {item:263993} Skybreaker Bulwark
	["Head north-west from {area:16638} to the {area:16629}. {npc:257196} stands west of the shrine's approach, among the cult's Guardians, Spiritcallers and Blademasters: pull them one at a time before you take him. He drops the {item:263993}."] = "{area:16638}'dan kuzeybatıya, {area:16629}'e git. {npc:257196}, tapınağa çıkan yolun batısında, tarikatın Guardian, Spiritcaller ve Blademaster'larının arasında duruyor: ona saldırmadan önce onları tek tek çek. {item:263993} düşürür.",
	-- {item:263993} Skybreaker Bulwark · {npc:257196} Zaal Stormshield
	["{item:263993}, from {npc:257196}"] = "{item:263993}, {npc:257196}'den",

	-- Step 3: The Skybreaker Bulwark
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar · {spell:71} Defensive Stance · {item:275290} Stormforged Protector · {npc:5810} Uzzek
	["Back to {npc:252377} in {area:16638}. She teaches {spell:71} and gives you the {item:275290}, a shield to use it with. {npc:5810}'s road below still gives a weapon later, once you reach Kalimdor."] = "{area:16638}'daki {npc:252377}'a dön. Sana {spell:71} öğretir ve onunla kullanman için bir kalkan, {item:275290} verir. Aşağıdaki {npc:5810} yolu, Kalimdor'a vardığında yine de bir silah verir.",

	-- Step 4: Veteran Uzzek (Razor Hill)
	-- {npc:3169} Tarshaw Jaggedscar · {area:362} Razor Hill · {npc:5810} Uzzek · {zone:1413} Barrens · {zone:1454} Orgrimmar · {object:172958} Valley of Honor · {zone:1420} Tirisfal Glades · {npc:2131} Austil de Mon · {area:159} Brill
	["At 10, {npc:3169}, the warrior trainer in the barracks of {area:362}, sends you to {npc:5810} in the {zone:1413}. Sorek in {zone:1454}'s {object:172958} offers it too. Any Horde warrior may take one of the two roads, never both: heading to {zone:1420} at 10 anyway? {npc:2131} in {area:159}'s inn offers the other: one fight by {area:159}'s graveyard for the same stance, then the Agamand crypt for an heirloom weapon."] = "10. seviyede {area:362} kışlasındaki Warrior eğitmeni {npc:3169}, seni {zone:1413} bölgesindeki {npc:5810}'e gönderir. {zone:1454}'daki {object:172958}'da Sorek de bunu verir. Her Horde Warrior'ı iki yoldan birini seçebilir, asla ikisini birden değil: 10. seviyede zaten {zone:1420} bölgesine mi gidiyorsun? {area:159} hanındaki {npc:2131} diğerini verir: aynı duruş için {area:159} mezarlığının yanında bir dövüş, sonra aile yadigârı bir silah için Agamand mahzeni.",

	-- Step 5: Veteran Uzzek (Mulgore)
	-- {npc:3063} Krang Stonehoof · {area:222} Bloodhoof Village · {npc:5810} Uzzek · {zone:1413} Barrens · {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff
	["At 10, {npc:3063}, the warrior trainer of {area:222}, sends you to {npc:5810} in the {zone:1413}. {npc:3041} in {zone:1456} offers it too."] = "10. seviyede {area:222} köyünün Warrior eğitmeni {npc:3063}, seni {zone:1413} bölgesindeki {npc:5810}'e gönderir. {zone:1456}'taki {npc:3041} de bunu verir.",

	-- Step 6: Uzzek at Far Watch Post
	-- {npc:5810} Uzzek · {area:379} Far Watch Post
	["{npc:5810} at {area:379}"] = "{area:379} karakolundaki {npc:5810}",
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:5810} is easy to miss: he stands under a small canopy by a large tree just west of {area:379}, below the road's south side, with the post in sight to his east. Going straight south from the post does not lead to him. From {zone:1411} cross the bridge west; from {zone:1412} head north past the Crossroads."] = "{npc:5810} kolayca gözden kaçar: {area:379} karakolunun hemen batısında, yolun güney tarafının aşağısında, büyük bir ağacın yanındaki küçük bir tentenin altında durur; karakol onun doğusunda görünür. Karakoldan dümdüz güneye gitmek seni ona götürmez. {zone:1411}'dan köprüyü batıya doğru geç; {zone:1412}'dan Crossroads'u geçip kuzeye git.",

	-- Step 7: Singed Scales in Thunder Ridge
	-- {area:369} Thunder Ridge
	-- plural, as words: Singed Scales = {item:6486} Singed Scale
	["Singed Scales in {area:369}"] = "{area:369}'de Singed Scales",
	-- {area:369} Thunder Ridge · {zone:1411} Durotar · {zone:1454} Orgrimmar · {zone:1413} Barrens · {spell:5401} Lizard Bolt
	-- plural, as words: Singed Scales = {item:6486} Singed Scale · Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["You need five Singed Scales. Thunder Lizards (level 9-10) and Lightning Hides (10-11) live down in the {area:369} crevasse in north-west {zone:1411}, south of {zone:1454}: from the {zone:1413} bridge turn left and follow the river north into it. Both drop a scale about four kills in five; both cast {spell:5401}."] = "Beş Singed Scale gerekir. Thunder Lizards (9-10. seviye) ve Lightning Hides (10-11), {zone:1411} bölgesinin kuzeybatısında, {zone:1454}'ın güneyindeki {area:369} yarığının dibinde yaşar: {zone:1413} köprüsünden sola dön ve nehri kuzeye doğru izleyerek içine gir. İkisi de beş öldürmede yaklaşık dört kez pul düşürür; ikisi de {spell:5401} büyüsü yapar.",
	-- {item:6486} Singed Scale
	["{item:6486}, from the lizards"] = "{item:6486}, kertenkelelerden",

	-- Step 8: Path of Defense
	-- {npc:5810} Uzzek · {area:379} Far Watch Post
	["Back to {npc:5810} under his tree west of {area:379}."] = "{area:379} karakolunun batısında, ağacının altında duran {npc:5810}'e dön.",

	-- Step 9: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze · {area:1699} Thorn Hill
	["{npc:5878}'s hut sits on top of {area:1699}, east of the Crossroads. Most slopes are too steep: climb the broad ridge on the north or east side."] = "{npc:5878}'in kulübesi, Crossroads'un doğusundaki {area:1699} tepesinin üstündedir. Yamaçların çoğu fazla diktir: kuzey ya da doğu taraftaki geniş sırttan tırman.",

	-- Step 10: Forged Steel
	-- {object:58369} Stolen Iron Chest · {npc:5878} Thun'grim Firegaze
	["The {object:58369} stands by a broken wagon in the Razormane camp north-west of {npc:5878}, north-east of the Crossroads. Two Razormanes guard it and their hunters pull more quilboar: clear them one at a time, then open the chest (it refills within seconds, so a friend can loot it too)."] = "{object:58369}, Crossroads'un kuzeydoğusunda, {npc:5878}'in kuzeybatısındaki Razormane kampında kırık bir arabanın yanında durur. Onu iki Razormane korur ve avcıları başka quilboar'ları da çeker: onları tek tek temizle, sonra sandığı aç (saniyeler içinde yeniden dolar, yani bir arkadaşın da yağmalayabilir).",
	-- {item:6534} Forged Steel Bars · {object:58369} Stolen Iron Chest
	["{item:6534}, from the {object:58369}"] = "{item:6534}, {object:58369} içinden",

	-- Step 11: Speak with Dillinger
	-- {npc:2131} Austil de Mon · {area:159} Brill · {npc:1496} Deathguard Dillinger · {npc:5810} Uzzek · {quest:1505} Veteran Uzzek · {quest:1498} Path of Defense
	["At 10, {npc:2131}, the warrior trainer inside the inn of {area:159}, sends you to {npc:1496} by the graveyard on {area:159}'s west edge. This road and {npc:5810}'s exclude each other: drop {quest:1505} or {quest:1498} from your log if you hold one."] = "10. seviyede {area:159} hanının içindeki Warrior eğitmeni {npc:2131}, seni {area:159}'in batı kenarındaki mezarlığın yanında duran {npc:1496}'a gönderir. Bu yol ile {npc:5810} yolu birbirini dışlar: günlüğünde {quest:1505} ya da {quest:1498} görevi varsa onu iptal et.",

	-- Step 12: Deathguard Dillinger
	-- {area:159} Brill · {quest:1818} Speak with Dillinger · {npc:2131} Austil de Mon · {npc:5810} Uzzek
	["Dillinger stands by the graveyard on {area:159}'s west edge. An Orc, Troll, Tauren or Skyborne who took {quest:1818} from {npc:2131} instead of {npc:5810}'s road is led through {area:159} from here."] = "Dillinger, {area:159}'in batı kenarındaki mezarlığın yanında durur. {npc:5810} yolu yerine {npc:2131}'dan {quest:1818} görevini alan bir Orc, Troll, Tauren ya da Skyborne, buradan itibaren {area:159} üzerinden yönlendirilir.",

	-- Step 13: Ulag the Cleaver
	-- {npc:6390} Ulag the Cleaver
	["{npc:6390} sleeps in the mausoleum in the graveyard just north of Dillinger. To wake him, click the flat skull plaque on the ground, left of the path to the mausoleum door; the seal lifts and {npc:6390} (level 11, not elite) walks out. Start at full health."] = "{npc:6390}, Dillinger'ın hemen kuzeyindeki mezarlıktaki anıt mezarda uyur. Onu uyandırmak için anıt mezarın kapısına giden yolun solunda, yerdeki yassı kafatası levhasına tıkla; mühür kalkar ve {npc:6390} (11. seviye, elit değil) dışarı çıkar. Canın tamken başla.",

	-- Step 14: Coleman Farthing
	-- {npc:1500} Coleman Farthing · {area:2119} Gallows' End Tavern · {area:159} Brill
	["{npc:1500} is in the {area:2119}, the inn on {area:159}'s east side."] = "{npc:1500}, {area:159}'in doğu tarafındaki han olan {area:2119} içindedir.",

	-- Step 15: The Agamand Family Crypt
	-- {area:158} Agamand Family Crypt
	["The {area:158}"] = "{area:158}",
	-- {area:158} Agamand Family Crypt · {area:157} Agamand Mills · {area:159} Brill
	-- plural, as words: Agamand Weapon Racks = {object:105169} Agamand Weapon Rack
	["The four Agamand Weapon Racks are inside the {area:158} at the north end of {area:157}, north of {area:159}, one rack per room: one in the lowest room, two in the pair of rooms up the stairs, one in the room above those. The axe rack stands in a dark corner. The crypt's undead come in packs of three or more and return quickly; the ones in the top room are not linked. The axe, dagger and mace racks take 15 minutes to refill after someone loots them."] = "Dört Agamand Weapon Rack, {area:159}'in kuzeyinde, {area:157}'in kuzey ucundaki {area:158} içindedir, her odada bir raf: biri en alt odada, ikisi merdivenlerin yukarısındaki iki odada, biri de onların üstündeki odada. Balta rafı karanlık bir köşede durur. Mahzenin ölümsüzleri üç ya da daha fazla kişilik gruplar hâlinde gelir ve çabuk geri döner; en üst odadakiler birbirine bağlı değildir. Balta, hançer ve topuz rafları biri yağmaladıktan sonra 15 dakikada yeniden dolar.",

	-- Step 16: Back to Coleman Farthing
	-- {npc:1500} Coleman Farthing
	["Back to {npc:1500}"] = "{npc:1500}'e dön",
}
