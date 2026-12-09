-- Turkish (trTR): the guide forever/class/rogue/poisons-horde (forever/class/rogue/poisons-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Poisons (Horde)"] = "Zehirler (Horde)",
	-- {item:7676} Thistle Tea
	["Forever teaches Poisons through this chain, not the trainer; the {item:7676} recipe comes with it."] = "Forever'da Poisons'ı eğitmen değil bu zincir öğretir; {item:7676} tarifi de onunla gelir.",

	-- Step 1: Lockpicking practice
	["Lockpicking practice"] = "Lockpicking alıştırması",
	-- {object:129127} Gallywix's Lockbox · {spell:1804} Pick Lock · {npc:3401} Shenthul · {object:172960} Cleft of Shadow · {item:5060} Thieves' Tools · {area:392} Ratchet
	["{object:129127} at the end of the tower job needs Lockpicking of about 70-75. Train {spell:1804} from Gest or {npc:3401} in the {object:172960} if you lack it, carry {item:5060}, and pick the Buccaneer's Strongboxes on the middle deck of the Tide Razor, the beached pirate ship south of {area:392}: they come back fast. Your cap rises 5 per level."] = "Kule işinin sonundaki {object:129127} yaklaşık 70-75 Lockpicking ister. Sende yoksa {object:172960}'daki Gest'ten ya da {npc:3401}'dan {spell:1804} öğren, yanında {item:5060} taşı ve {area:392}'in güneyinde karaya oturmuş korsan gemisi Tide Razor'ın orta güvertesindeki Buccaneer's Strongbox'ları aç: hızlı geri gelirler. Beceri sınırın her seviyede 5 artar.",
	["Tide Razor"] = "Tide Razor",
	["Lockpicking about 75: pick the Buccaneer's Strongboxes on the Tide Razor"] = "Lockpicking yaklaşık 75: Tide Razor'daki Buccaneer's Strongbox'ları aç",

	-- Step 2: The Shattered Salute
	-- {npc:3401} Shenthul · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["{npc:3401} stands in the {object:172960}, the canyon under the {object:172982}. Take the quest and wait: he speaks three lines and salutes you. After his third line, target him and type /salute. If it does not count, abandon the quest and take it again. The tower job ahead is built around Ambush, which needs a dagger: if you have none, Kareth, the blade merchant in the {object:172960}, sells a Jambiya."] = "{npc:3401}, {object:172982}'in altındaki kanyon olan {object:172960}'da durur. Görevi al ve bekle: üç cümle söyler ve seni selamlar. Üçüncü cümlesinden sonra onu hedef al ve /salute yaz. Sayılmazsa görevi iptal et ve yeniden al. Sıradaki kule işi Ambush üzerine kuruludur ve Ambush hançer ister: hançerin yoksa {object:172960}'daki bıçak satıcısı Kareth bir Jambiya satar.",
	-- {npc:3401} Shenthul
	["/salute {npc:3401}"] = "/salute {npc:3401}",
	-- {quest:2458} Deep Cover · {item:8051} Flare Gun
	["{quest:2458}: keep the {item:8051}"] = "{quest:2458}: {item:8051}'ı sakla",

	-- Step 3: Taskmaster Fizzule
	-- {area:382} Sludge Fen · {item:8051} Flare Gun · {npc:3401} Shenthul
	["The Venture Co. tower is above the {area:382}, north of the Crossroads. Fizzule stands under a tree east of the tower, outside it, and is hostile until signalled. The {item:8051}, fired twice at him from about 50 yards, then a /salute in front of him, is the signal: in any other order he attacks. {npc:3401} gives a new {item:8051} when the quest is taken again."] = "Venture Co. kulesi, Crossroads'un kuzeyinde, {area:382}'in yukarısında. Fizzule kulenin dışında, doğusundaki bir ağacın altında durur ve işaret verilene kadar düşmandır. İşaret şu: {item:8051} ile yaklaşık 50 yard uzaktan ona iki kez ateş, ardından önünde bir /salute; başka bir sırayla yaparsan saldırır. Görevi yeniden alırsan {npc:3401} sana yeni bir {item:8051} verir.",
	-- {item:8051} Flare Gun
	["{item:8051}, twice, at Fizzule"] = "{item:8051}, Fizzule'a iki kez",
	["/salute in front of Fizzule"] = "Fizzule'un önünde /salute yap",

	-- Step 4: The Venture Co. tower, with a group
	["The Venture Co. tower, with a group"] = "Venture Co. kulesi, grupla",
	-- {npc:7288} Grand Foreman Puzik Gallywix · {npc:7287} Foreman Silixiz · {object:129127} Gallywix's Lockbox · {spell:9810} Touch of Zanzil · {npc:2391} Serge Hinott
	-- plural, as words: Mutated Venture Co. Drones = {npc:7310} Mutated Venture Co. Drone
	["{npc:7288} on the top floor is a level 23 elite: easier at 23 or with a friend. Fizzule turns hostile at every approach unless his whistle is used on him. First Pick Pocket Silixiz's Tower Key from {npc:7287} (level 22), who walks by the tower: stealth up behind him (killing him does not give it). Then clear the tower floor by floor (everything comes back after 4 1/2 minutes): Mutated Venture Co. Drones (25) on the ground floor, Patrollers on the second, Lookouts on the open third, Gallywix on top, back 10 minutes after a kill. Pick {object:129127} beside him for the cache: it poisons you with the {spell:9810}, which weakens your stealth and agility until {npc:2391} cures it."] = "En üst kattaki {npc:7288}, 23. seviye bir elittir: 23. seviyede ya da bir arkadaşla daha kolaydır. Fizzule'un düdüğü üzerinde kullanılmadıkça her yaklaşışta düşmanlaşır. Önce kulenin yanında dolaşan {npc:7287}'den (seviye 22) Pick Pocket ile Silixiz's Tower Key'i al: Stealth'le arkasından yaklaş (onu öldürmek anahtarı vermez). Sonra kuleyi kat kat temizle (her şey 4,5 dakika sonra geri gelir): zemin katta Mutated Venture Co. Drone'lar (25), ikinci katta Patroller'lar, açık üçüncü katta Lookout'lar, en üstte Gallywix; o da öldürüldükten 10 dakika sonra geri gelir. Zulayı almak için yanındaki {object:129127} kilidini aç: seni {spell:9810} ile zehirler; bu zehir, {npc:2391} iyileştirene kadar Stealth'ini ve Agility'ni zayıflatır.",
	-- {item:8072} Silixiz's Tower Key
	["Pick Pocket Foreman Silixiz for {item:8072}"] = "{item:8072} için Foreman Silixiz'e Pick Pocket kullan",
	-- {item:8074} Gallywix's Head · {npc:7288} Grand Foreman Puzik Gallywix
	["{item:8074}: {npc:7288} (elite)"] = "{item:8074}: {npc:7288} (elit)",

	-- Step 5: The Venture Co. tower, solo
	["The Venture Co. tower, solo"] = "Venture Co. kulesi, tek başına",
	-- {npc:7287} Foreman Silixiz · {spell:921} Pick Pocket · {spell:1943} Rupture · {spell:2098} Eviscerate · {npc:7288} Grand Foreman Puzik Gallywix · {spell:1776} Gouge · {spell:5277} Evasion · {item:7676} Thistle Tea · {object:129127} Gallywix's Lockbox · {spell:9810} Touch of Zanzil · {npc:2391} Serge Hinott
	-- plural, as words: Mutated Venture Co. Drones = {npc:7310} Mutated Venture Co. Drone
	["Fizzule turns hostile at every approach unless his whistle is used on him. {npc:7287} (level 22) walks by the tower: hug the wall, stealth up behind him and {spell:921} the key. Killing him does not give it; if his pockets are empty, kill him and wait 4 1/2 minutes for him to come back. Inside, floor by floor (everything comes back after 4 1/2 minutes): the Mutated Venture Co. Drones (level 25) on the ground floor die to one Ambush with a dagger; the Patrollers on the second floor take half their health from a one-point {spell:1943}; the Lookouts on the open third floor from a one-point {spell:2098}. {npc:7288} waits on the top floor: a level 23 elite, back 10 minutes after a kill. Open with Ambush (about half his health), then {spell:1776}, {spell:5277}, a healing potion and {item:7676}; a friend makes it easy. One head per kill. Then pick {object:129127} beside him for the cache: it poisons you with the {spell:9810}, which weakens your stealth and agility until {npc:2391} cures it."] = "Fizzule'un düdüğü üzerinde kullanılmadıkça her yaklaşışta düşmanlaşır. {npc:7287} (seviye 22) kulenin yanında dolaşır: duvara yapış, Stealth'le arkasından yaklaş ve anahtarı {spell:921} ile al. Onu öldürmek anahtarı vermez; cepleri boşsa onu öldür ve geri gelmesi için 4,5 dakika bekle. İçeride, kat kat (her şey 4,5 dakika sonra geri gelir): zemin kattaki Mutated Venture Co. Drone'lar (seviye 25) hançerle tek bir Ambush'ta ölür; ikinci kattaki Patroller'lar tek kombo puanlı bir {spell:1943} ile canlarının yarısını kaybeder; açık üçüncü kattaki Lookout'lar da tek kombo puanlı bir {spell:2098} ile. {npc:7288} en üst katta bekler: 23. seviye bir elit, öldürüldükten 10 dakika sonra geri gelir. Ambush ile aç (canının yaklaşık yarısı), sonra {spell:1776}, {spell:5277}, bir iyileştirme iksiri ve {item:7676}; bir arkadaşla kolaydır. Her öldürmede bir kafa. Sonra zulayı almak için yanındaki {object:129127} kilidini aç: seni {spell:9810} ile zehirler; bu zehir, {npc:2391} iyileştirene kadar Stealth'ini ve Agility'ni zayıflatır.",

	-- Step 6: Back to Shenthul
	-- {npc:3401} Shenthul
	["Back to {npc:3401}"] = "{npc:3401}'a dön",
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {item:8072} Silixiz's Tower Key · {area:263} Cleft · {item:2928} Dust of Decay · {spell:8681} Instant Poison
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Fly back to {zone:1454} ({area:392} or the Crossroads; dying at the tower and taking the spirit healer's way back to the Crossroads is quicker). Keep {item:8072} afterwards. Before you leave the {area:263}, buy {item:2928} and Empty Vials from Rekkul: once Hinott teaches Poisons, each batch of {spell:8681} takes one of each."] = "{zone:1454}'a geri uç ({area:392}'ten ya da Crossroads'dan; kulede ölüp ruh şifacısından Crossroads'a dönmek daha hızlıdır). {item:8072}'i sonrasında da sakla. {area:263}'ten ayrılmadan önce Rekkul'dan {item:2928} ve Empty Vial al: Hinott sana Poisons'ı öğrettiğinde her {spell:8681} partisi her birinden bir tane harcar.",

	-- Step 7: Serge Hinott
	-- {zone:1454} Orgrimmar · {zone:1458} Undercity · {zone:1421} Silverpine Forest · {area:287} Hillsbrad · {area:272} Tarren Mill · {npc:2391} Serge Hinott · {npc:2216} Apothecary Lydon · {npc:3401} Shenthul · {spell:8681} Instant Poison
	["Take the zeppelin from {zone:1454} to the {zone:1458} and follow the road south through {zone:1421} into {area:287}, to {area:272}. {npc:2391} works in the building next to the flight path, beside {npc:2216}, a wagon outside. If you lost the Sample of Zanzil's Mixture, abandon and retake from {npc:3401}. Stay beside him for about a minute while he brews the cure; if it never finishes, abandon and retake from him. Then open Poisons from your spellbook to make {spell:8681} from Rekkul's dust and vials, and use it on your weapon."] = "{zone:1454}'dan zeplinle {zone:1458}'ye git ve {zone:1421} üzerinden güneye giden yolu {area:287}'e, {area:272}'e kadar izle. {npc:2391}, uçuş noktasının yanındaki, önünde bir araba duran binada, {npc:2216}'un yanında çalışır. Sample of Zanzil's Mixture'ı kaybettiysen görevi iptal et ve {npc:3401}'dan yeniden al. O panzehiri hazırlarken yaklaşık bir dakika yanında kal; hiç bitmezse görevi iptal et ve ondan yeniden al. Sonra Rekkul'un tozu ve şişelerinden {spell:8681} yapmak için Spellbook'tan Poisons'ı aç ve zehri silahına uygula.",
	["Wait for the cure"] = "Panzehiri bekle",
	-- {npc:2391} Serge Hinott
	["{npc:2391}: Poisons"] = "{npc:2391}: Poisons",
	-- {item:8095} Hinott's Oil · {spell:9810} Touch of Zanzil
	["{item:8095}: clears the {spell:9810}"] = "{item:8095}: {spell:9810} etkisini temizler",
}
