-- Turkish (trTR): the guide forever/class/warlock/shard-of-the-green-flame (forever/class/warlock/shard-of-the-green-flame.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:14469} Niby the Almighty · {npc:14470} Impsy · {zone:1448} Felwood
	["A rare off-hand for your 50s from {npc:14469} and {npc:14470} in {zone:1448}, the camp that also offers An Imp's Request."] = "50'li seviyeler için Rare bir off-hand; An Imp's Request görevini de veren {zone:1448} kampındaki {npc:14469} ve {npc:14470}'den.",

	-- Step 1: Niby the Almighty
	-- {npc:14469} Niby the Almighty · {npc:14470} Impsy · {zone:1448} Felwood · {area:1997} Bloodvenom Post · {area:1765} Bloodvenom Falls
	-- plural, as words: Flawless Fel Essences = {quest:7602} Flawless Fel Essence
	["At 50 {npc:14469} and his imp {npc:14470} wait on a rise in central {zone:1448} just north-east of {area:1997}: coming north over the {area:1765} bridge, they stand off the road to the east, past a few oozes. {npc:14469} sends you to {npc:14470}, beside him, who wants three Flawless Fel Essences from three places."] = "50. seviyede {npc:14469} ve imp'i {npc:14470}, {zone:1448} bölgesinin ortasında, {area:1997}'un hemen kuzeydoğusundaki bir tümsekte bekler: {area:1765} köprüsünden kuzeye gelirken, birkaç ooze'u geçince yolun doğusunda dururlar. {npc:14469} seni yanındaki {npc:14470}'ye gönderir; o da üç farklı yerden üç Flawless Fel Essence ister.",

	-- Step 2: Azshara
	-- {zone:1447} Azshara
	["The Legashi satyrs (level 51-53) hold the Legash Encampment on {zone:1447}'s northern coast. Every kind drops the essence three times in four; the satyrs burn mana and the Hellcallers rain fire, so pull them singly."] = "Legashi satirleri (51-53. seviye) {zone:1447}'nın kuzey kıyısındaki Legash Encampment'ı tutar. Her türü dörtte üç ihtimalle özü düşürür; satirler mana yakar, Hellcaller'lar da ateş yağdırır, bu yüzden onları teker teker çek.",

	-- Step 3: Jaedenar
	-- {area:1763} Jaedenar · {area:1997} Bloodvenom Post · {area:1770} Shadow Hold · {npc:9516} Lord Banehollow
	-- plural, as words: Jaedenar Legionnaires = {npc:9862} Jaedenar Legionnaire
	["{area:1763} lies just south of {area:1997}, west of the road. The guide waits for level 54 first: its Legionnaires are 55. Of its two caves, {area:1770} is the northern one, further up the hill; the other has no Legionnaires. {area:1770}'s tunnels run north under the hills, and the Jaedenar Legionnaires (level 55) stand in its deeper halls, from the first ramps on toward {npc:9516}'s chamber; they Uppercut anyone in melee. Three kills in four give the essence, but only about eleven spawn: clear your way in and wait out a five-minute respawn if you must. The cultists of {area:1763} and {area:1770} are all hostile."] = "{area:1763}, {area:1997}'un hemen güneyinde, yolun batısında uzanır. Rehber önce 54. seviyeyi bekler: oradaki Legionnaire'ler 55. seviyedir. İki mağarasından {area:1770} kuzeydekidir, tepenin daha yukarısında; diğerinde Legionnaire yoktur. {area:1770}'un tünelleri tepelerin altından kuzeye uzanır ve Jaedenar Legionnaires (55. seviye) daha derindeki salonlarda, ilk rampalardan {npc:9516}'nun odasına doğru durur; yakın dövüşteki herkese Uppercut vururlar. Dört öldürmeden üçünde öz düşer, ama yalnızca yaklaşık on bir tane doğar: içeri yolunu aç ve gerekirse beş dakikalık yeniden doğma süresini bekle. {area:1763} ve {area:1770} içindeki tarikatçıların hepsi düşmandır.",

	-- Step 4: The Dark Portal
	-- {area:72} The Dark Portal · {zone:1419} Blasted Lands
	["The Felguard Sentries (level 54) walk around the {area:72} in the south of the {zone:1419}, each with a felhunter. Leave the level 57 Servants of Razelikh alone: they cannot be killed without their own quest."] = "Felguard Sentries (54. seviye) {zone:1419} bölgesinin güneyindeki {area:72} çevresinde, her biri bir felhunter ile dolaşır. 57. seviye Servants of Razelikh'e dokunma: kendi görevleri olmadan öldürülemezler.",

	-- Step 5: Impsy
	-- {npc:14470} Impsy · {item:18626} Fel Fire · {npc:14467} Kroshius
	["Back to {npc:14470}. He hands you the {item:18626}: keep it, it wakes the infernal {npc:14467}."] = "{npc:14470}'ye dön. Sana {item:18626}'ı verir: sakla, infernal {npc:14467}'u o uyandırır.",

	-- Step 6: Kroshius
	-- {npc:14467} Kroshius · {area:1766} Shatter Scar Vale · {npc:14469} Niby the Almighty · {item:18626} Fel Fire · {npc:14470} Impsy
	["{npc:14467}' remains lie in {area:1766}, the burnt crater north of {npc:14469}: follow the road north from his camp; the remains lie a little east of it. Use the {item:18626} beside them and wait for him to rise. {npc:14467} is elite (level 55): grouping up is encouraged; a warlock of 55 or more can solo him with Fear and damage over time, or with Enslave Demon, but fire spells do nothing to him and he knocks you back. If you die he heals to full; he rises again three minutes after he dies. An elite infernal patrols the pool south of the remains: pull {npc:14467} away from it. He always drops his core. Lost the {item:18626}? Abandon the quest and take it again from {npc:14470}."] = "{npc:14467}'un kalıntıları, {npc:14469}'nin kuzeyindeki yanık krater {area:1766} içinde yatar: kampından kuzeye giden yolu izle; kalıntılar yolun biraz doğusundadır. Yanlarında {item:18626}'ı kullan ve onun ayağa kalkmasını bekle. {npc:14467} elittir (55. seviye): grup kurman tavsiye edilir; 55 ya da daha yüksek seviye bir Warlock onu Fear ve zamanla hasar veren büyülerle ya da Enslave Demon ile tek başına yenebilir, ama ateş büyüleri ona hiçbir şey yapmaz ve seni geri iter. Ölürsen canı tamamen dolar; öldükten üç dakika sonra yeniden ayağa kalkar. Kalıntıların güneyindeki gölette elit bir infernal devriye gezer: {npc:14467}'u ondan uzağa çek. Çekirdeğini her zaman düşürür. {item:18626}'ı mı kaybettin? Görevi iptal et ve {npc:14470}'den yeniden al.",
	-- {item:18626} Fel Fire · {object:179677} Kroshius' Remains
	["{item:18626}, at {object:179677}"] = "{item:18626}, {object:179677} başında",

	-- Step 7: Back to Niby the Almighty
	-- {npc:14469} Niby the Almighty
	["Back to {npc:14469}"] = "{npc:14469}'ye dön",
}
