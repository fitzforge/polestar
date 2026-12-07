-- Turkish (trTR): the guide forever/class/rogue/ravenholdt (forever/class/rogue/ravenholdt.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:3486} Ravenholdt Manor · {npc:13085} Myrokos Silentform
	["Opens {area:3486}, the hidden rogue house in the Alterac hills, and {npc:13085}'s jobs against the Syndicate."] = "Alterac tepelerindeki gizli Rogue malikânesi {area:3486}'ı ve {npc:13085}'un Syndicate'e karşı işlerini açar.",
	-- {npc:13936} Ravenholdt
	["{npc:13936} reputation"] = "{npc:13936} itibarı",

	-- Step 1: The Elegant Letter
	-- {item:17126} Elegant Letter
	["The {item:17126}"] = "{item:17126}",
	-- {npc:332} Master Mathias Shaw · {npc:918} Osborne the Night Man · {zone:1453} Stormwind · {zone:1454} Orgrimmar · {item:17126} Elegant Letter · {npc:13936} Ravenholdt · {item:17125} Seal of Ravenholdt · {npc:6707} Fahrad · {spell:1846} Detect Traps
	["At 24 any capital's rogue trainer ({npc:332} or {npc:918} in {zone:1453}, Gest or Ormok in {zone:1454}, and the others) has an {item:17126} from {npc:13936} for you: ask for it in their talk window. Open it: the quest gives you the {item:17125} for {npc:6707}. Learn {spell:1846} from your trainer first if you have not; the way in is a test of it."] = "24. seviyede herhangi bir başkentin Rogue eğitmeni ({zone:1453}'de {npc:332} ya da {npc:918}, {zone:1454}'da Gest ya da Ormok ve diğerleri) sana {npc:13936}'tan gelen bir {item:17126} verir: konuşma penceresinden iste. Mektubu aç: görev sana {npc:6707} için {item:17125}'u verir. Henüz öğrenmediysen önce eğitmeninden {spell:1846}'i öğren; içeri giriş yolu onun bir sınavı.",

	-- Step 2: Ravenholdt Manor
	-- {area:272} Tarren Mill · {area:271} Southshore · {area:275} Durnholde Keep · {spell:1846} Detect Traps · {area:3486} Ravenholdt Manor · {npc:6707} Fahrad · {npc:13936} Ravenholdt
	["Horde fly to {area:272}, Alliance to {area:271}. The trail to the manor is hard to see: it starts behind the plateau north of {area:275}, east of {area:272}, climbs into the hills and bends twice to a small tunnel. A chest sits in the tunnel: do not open it. Cast {spell:1846} near it and walk up close; that is the Rite of Cunning (it comes back after 5 minutes). Opening the chest calls Milton, an elite rogue of about level 32. Through the tunnel lies {area:3486}: {npc:6707} is upstairs inside. Do not attack anyone at the manor: it costs {npc:13936} reputation."] = "Horde {area:272}'e, Alliance {area:271}'a uçsun. Malikâneye giden patikayı görmek zor: {area:272}'in doğusunda, {area:275}'in kuzeyindeki platonun arkasından başlar, tepelere tırmanır ve iki kez dönerek küçük bir tünele varır. Tünelde bir sandık var: açma. Yakınında {spell:1846} kullan ve yanına kadar yürü; bu Rite of Cunning'dir (5 dakika sonra geri gelir). Sandığı açarsan yaklaşık 32. seviye elit bir rogue olan Milton ortaya çıkar. Tünelin ötesinde {area:3486} vardır: {npc:6707} içeride, üst kattadır. Malikânede kimseye saldırma: {npc:13936} itibarı kaybettirir.",
	-- {spell:1846} Detect Traps
	["Rite of Cunning: {spell:1846} beside the tunnel chest"] = "Rite of Cunning: tünel sandığının yanında {spell:1846}",

	-- Step 3: Lord Tomas
	-- {npc:266216} Lord Tomas · {area:275} Durnholde Keep · {npc:13085} Myrokos Silentform · {quest:6701} Syndicate Emblems
	-- plural, as words: Syndicate Rogues = {npc:2260} Syndicate Rogue
	["{npc:266216} is inside {area:275}, the Syndicate fortress south of the manor; he can stand in any of fifteen spots in the keep, so search. Quick and quiet, says {npc:13085}. Pick the pockets of the level 20-21 Syndicate Rogues, Shadow Mages and Watchmen on your way: they carry {quest:6701} for the guards' repeatable reputation quest."] = "{npc:266216}, malikânenin güneyindeki Syndicate kalesi {area:275} içindedir; kalede on beş noktadan herhangi birinde durabilir, o yüzden ara. {npc:13085}'un dediği gibi: hızlı ve sessiz. Yolda karşılaştığın 20-21. seviye Syndicate Rogues, Shadow Mages ve Watchmen'e Pick Pocket yap: muhafızların tekrarlanabilir itibar görevi için {quest:6701} taşırlar.",
	-- {quest:6701} Syndicate Emblems
	["Pick Pocket Syndicate members for {quest:6701}"] = "{quest:6701} için Syndicate üyelerine Pick Pocket yap",

	-- Step 4: Myrokos Silentform
	-- {npc:6766} Ravenholdt Guard
	["{npc:6766}: one emblem each time, 100 reputation"] = "{npc:6766}: her seferinde bir amblem, 100 itibar",

	-- Step 5: What's the Big Idea?
	-- {npc:13085} Myrokos Silentform · {npc:266357} Barton · {area:280} Strahnbrad · {zone:1416} Alterac Mountains · {spell:921} Pick Pocket
	["In your mid 30s {npc:13085} has two more jobs; take both. {npc:266357} leads a Syndicate scouting party at {area:280}, in the east of the {zone:1416}, inside one of the houses with stealthed Syndicate around him. Pick his pocket for the report and do not kill him: he does not drop it. If you are lower than him he sees through stealth; Master of Deception helps, or Distract him, Vanish and come in from behind. {spell:921} can miss several times in a row."] = "30'lu seviyelerin ortasında {npc:13085}'un iki işi daha var; ikisini de al. {npc:266357}, {zone:1416} bölgesinin doğusundaki {area:280} köyünde, evlerden birinin içinde, etrafında Stealth'te bekleyen Syndicate üyeleriyle bir Syndicate keşif ekibine liderlik eder. Rapor için ona Pick Pocket yap ve onu öldürme: raporu düşürmez. Seviyen ondan düşükse Stealth'ini görür; Master of Deception işe yarar, ya da ona Distract kullan, Vanish at ve arkadan yaklaş. {spell:921} art arda birkaç kez başarısız olabilir.",
	-- {item:275482} Barton's Scouting Report
	["Pick Pocket Barton for {item:275482}"] = "{item:275482} için Barton'a Pick Pocket yap",

	-- Step 6: Covert Extraction
	-- {npc:13085} Myrokos Silentform · {area:281} Ruins of Alterac · {zone:1416} Alterac Mountains
	["Back to {npc:13085}; the report sends you after the Perenolde heirlooms. Two towers stand among the {area:281}, in the middle of the {zone:1416}, held by ogres: the shield lies in the northern tower, the sword in the southern one, which elite ogres ring and watch from far off. Stay stealthed; nothing guards the heirlooms inside."] = "{npc:13085}'a dön; rapor seni Perenolde ailesinin yadigârlarının peşine gönderir. {zone:1416} bölgesinin ortasındaki {area:281} harabeleri arasında ogrelerin tuttuğu iki kule durur: kalkan kuzey kulede, kılıç ise güney kulededir; güney kuleyi elit ogreler çevreler ve uzaktan gözler. Stealth'te kal; içeride yadigârları koruyan bir şey yok.",
	-- {item:275636} Royal Aegis of Perenolde
	["{item:275636}, in the northern tower"] = "{item:275636}, kuzey kulede",
	-- {item:275635} Blade of House Perenolde
	["{item:275635}, in the southern tower"] = "{item:275635}, güney kulede",

	-- Step 7: A Way In
	-- {area:324} Stromgarde Keep · {area:313} Northfold Manor · {object:656157} Syndicate Footlocker · {quest:96783} A Way In
	["{area:324} in western Arathi is a Syndicate stronghold; to get in you need a uniform. {area:313}, in north-western Arathi, is held by Syndicate Highwaymen, Pathstalkers and Mercenaries (level 30-32): find the {object:656157} there and take the uniform; that ends {quest:96783}."] = "Arathi'nin batısındaki {area:324} bir Syndicate kalesidir; içeri girmek için üniforma gerekiyor. Arathi'nin kuzeybatısındaki {area:313} malikânesini Syndicate Highwaymen, Pathstalkers ve Mercenaries (30-32. seviye) tutar: orada {object:656157} sandığını bul ve üniformayı al; bu, {quest:96783} görevini tamamlar.",
	-- {quest:96784} Master of Disguise · {item:275706} Syndicate Uniform
	["{quest:96784}: the {item:275706}"] = "{quest:96784}: {item:275706}",

	-- Step 8: Anastasia Miller
	-- {item:275706} Syndicate Uniform · {quest:96784} Master of Disguise · {quest:96785} Ain't No Telling · {npc:266847} Anastasia Miller
	-- plural, as words: Syndicate Prowlers = {npc:2588} Syndicate Prowler
	["Stromgarde's Syndicate Prowlers and Conjurors are elite (level 35-36): a rogue of 36 can slip past them, but fighting one alone is hard, so stay hidden or bring a friend. Put on the {item:275706} ({quest:96784} hands it to you at the footlocker) to pass as one of them; stealth or suspicious acts can break it. If the footlocker gave you no uniform, Anastasia hands you one with {quest:96785}. {npc:266847} is not inside the keep: she stands on a ledge on the outside of the castle wall. Jump across to it from the roof of the house beside the ledge."] = "Stromgarde'daki Syndicate Prowlers ve Conjurors elittir (35-36. seviye): 36. seviye bir rogue aralarından sıyrılıp geçebilir, ama biriyle tek başına dövüşmek zordur; bu yüzden gizli kal ya da bir arkadaş getir. Onlardan biri gibi görünmek için {item:275706}'u kuşan ({quest:96784} görevi onu sana sandığın başında verir); Stealth ya da şüpheli hareketler kılığı bozabilir. Sandık sana üniforma vermediyse Anastasia {quest:96785} göreviyle bir tane verir. {npc:266847} kalenin içinde değildir: kale surunun dış tarafındaki bir çıkıntıda durur. Çıkıntının yanındaki evin çatısından ona doğru zıplayarak geç.",

	-- Step 9: Ain't No Telling
	-- {item:275709} Stolen Funds
	["She will not talk without something to bargain with. Her stash is upstairs in a house close to the keep: take the {item:275709}. If it is already open, wait for it to come back."] = "Pazarlık edecek bir şey olmadan konuşmaz. Zulası kaleye yakın bir evin üst katında: {item:275709}'ı al. Zaten açılmışsa yeniden gelmesini bekle.",

	-- Step 10: The Syndicate Sting
	-- {area:1057} Thoradin's Wall · {area:287} Hillsbrad · {item:275882} Intercepted Shipment · {item:275706} Syndicate Uniform · {npc:13085} Myrokos Silentform
	["Falconcrest's men make the handoff at the southern end of {area:1057}, the old wall between Arathi and {area:287}. Kill the two guarding the box and take the {item:275882}. Keep the {item:275706}: {npc:13085} wants it back with the shipment."] = "Falconcrest'in adamları teslimatı Arathi ile {area:287} arasındaki eski sur {area:1057}'un güney ucunda yapar. Kutuyu koruyan iki kişiyi öldür ve {item:275882}'i al. {item:275706}'u sakla: {npc:13085} onu sevkiyatla birlikte geri istiyor.",

	-- Step 11: Back to Myrokos Silentform
	-- {npc:13085} Myrokos Silentform
	["Back to {npc:13085}"] = "{npc:13085}'a dön",
	-- {npc:13085} Myrokos Silentform · {npc:13936} Ravenholdt
	["{npc:13085}: 70 silver, 300 {npc:13936} reputation"] = "{npc:13085}: 70 gümüş, 300 {npc:13936} itibarı",
}
