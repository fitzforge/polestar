-- Turkish (trTR): the guide forever/class/priest/benediction (forever/class/priest/benediction.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:18608} Benediction
	["{item:18608} and Anathema"] = "{item:18608} ve Anathema",
	-- {spell:23101} Eye of Divinity · {area:2717} Molten Core · {npc:14494} Eris Havenfire
	["The epic priest staff: the {spell:23101} from {area:2717}, {npc:14494}'s peasant rescue, then the Eye of Shadow."] = "Epic Priest asası: {area:2717}'dan {spell:23101}, {npc:14494}'ın köylü kurtarma görevi, ardından Eye of Shadow.",

	-- Step 1: The Eye of Divinity
	-- {item:18646} The Eye of Divinity · {object:179703} Cache of the Firelord · {npc:12018} Majordomo Executus · {area:2717} Molten Core · {area:1584} Blackrock Depths · {spell:22877} Attunement to the Core · {item:18412} Core Fragment · {npc:14387} Lothos Riftwaker · {area:254} Blackrock Mountain · {npc:14494} Eris Havenfire
	-- was: ["{item:18646} comes from the {object:179703}, the chest that appears when {npc:12018} yields in {area:2717}, a 40-player raid (it is in the cache about half the time). {area:2717}'s portal is at the bottom of {area:1584}; once you have done Attunement to the Core (a {item:18412} from beside that portal), {npc:14387} inside {area:254} ports you straight in. Nothing in this chain starts without the Eye: {npc:14494} is invisible until you equip it."] = "{item:18646}, 40 kişilik raid {area:2717}'da {npc:12018} teslim olunca beliren {object:179703} sandığından çıkar (yaklaşık her iki seferden birinde sandıktan çıkar). {area:2717}'un portalı {area:1584} zindanının en dibindedir; Attunement to the Core'u yaptıktan sonra (o portalın yanından alınan bir {item:18412}), {area:254} içindeki {npc:14387} seni doğrudan içeri ışınlar. Bu zincirde Eye olmadan hiçbir şey başlamaz: {npc:14494}, onu kuşanana kadar görünmezdir."
	["{item:18646} comes from the {object:179703}, the chest that appears when {npc:12018} yields in {area:2717}, a 40-player raid (it is in the cache about half the time). {area:2717}'s portal is at the bottom of {area:1584}; once you have done {spell:22877} (a {item:18412} from beside that portal), {npc:14387} inside {area:254} ports you straight in. Nothing in this chain starts without the Eye: {npc:14494} is invisible until you equip it."] = "",
	-- {npc:14387} Lothos Riftwaker · {area:2717} Molten Core
	["{npc:14387}: the way into {area:2717} once attuned"] = "{npc:14387}: attunement tamamlanınca {area:2717}'a giriş yolu",
	-- {item:18646} The Eye of Divinity · {area:2717} Molten Core · {area:254} Blackrock Mountain
	["{item:18646}: {area:2717}, through {area:254}"] = "{item:18646}: {area:2717}, {area:254} üzerinden",

	-- Step 2: Eris Havenfire
	-- {npc:14494} Eris Havenfire · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {item:18646} The Eye of Divinity · {quest:7621} A Warning · {quest:7622} The Balance of Light and Shadow · {item:13931} Nightfin Soup · {item:8956} Oil of Immolation · {item:13180} Stratholme Holy Water
	-- plural, as words: Major Mana Potions = {item:13444} Major Mana Potion · Dark Runes = {item:20520} Dark Rune
	["{npc:14494} is a ghost on the hillside in the north-west of the {zone:1423}, west of {area:2279}'s gate, seen only with {item:18646} worn; if she does not show, wearing it again helps. {quest:7621} is only talk; {quest:7622} starts the moment it is accepted, so the preparation comes first: full mana, Major Mana Potions, Demonic or Dark Runes, mana food or {item:13931}, and a stack of {item:8956} or {item:13180} for the skeletons."] = "{npc:14494}, {zone:1423} bölgesinin kuzeybatısındaki yamaçta, {area:2279}'un kapısının batısında bir hayalettir ve yalnızca {item:18646} takılıyken görünür; görünmezse onu çıkarıp yeniden takmak işe yarar. {quest:7621} görevi yalnızca konuşmadır; {quest:7622} ise kabul edildiği an başlar, bu yüzden önce hazırlık gelir: tam mana, Major Mana Potion'lar, Demonic ya da Dark Rune'lar, mana veren yiyecek ya da {item:13931} ve iskeletler için bir yığın {item:8956} ya da {item:13180}.",

	-- Step 3: The Balance of Light and Shadow
	-- {object:179694} Death Post · {npc:14494} Eris Havenfire · {spell:552} Abolish Disease · {spell:139} Renew · {spell:2061} Flash Heal · {spell:15237} Holy Nova
	["Save 50 peasants before 15 die (the {object:179694} by the path counts the dead). They walk from the cave towards {npc:14494} in waves, catch diseases and draw skeletons and skeleton archers. Cure the purple-glowing diseases first ({spell:552}), keep {spell:139} on the hurt ones, {spell:2061} the nearly dead, and kill skeletons as they spawn: one {spell:15237} of rank 3 or more kills them, oil takes two ticks while they hit you. Shield yourself at the start of each wave; friendly nameplates make the hurt peasants easy to pick out. Friends may buff you before you accept and may heal or cure peasants, but they must not heal or buff you, attack a skeleton or bring a pet once it starts, or a demon appears and kills everyone. After a failure {npc:14494} is gone for a while (players report anything from 15 minutes to two hours), and the quest is hers again when she is back."] = "15 köylü ölmeden 50 köylüyü kurtar (patikanın yanındaki {object:179694} ölüleri sayar). Köylüler mağaradan {npc:14494}'a doğru dalgalar halinde yürür, hastalık kapar ve iskeletleri ve iskelet okçuları üzerlerine çeker. Önce mor parlayan hastalıkları iyileştir ({spell:552}), yaralıların üzerinde sürekli {spell:139} olsun, ölmek üzere olanlara {spell:2061} at ve iskeletleri doğdukça öldür: rank 3 ya da üstü tek bir {spell:15237} onları öldürür, yağ ise iki tik sürer ve bu arada sana vururlar. Her dalganın başında kendine kalkan at; dost isim plakaları yaralı köylüleri seçmeyi kolaylaştırır. Arkadaşların görevi kabul etmeden önce sana buff verebilir, köylüleri de iyileştirebilir ya da tedavi edebilir; ama başladıktan sonra seni iyileştirmemeli ya da buff vermemeli, iskelete saldırmamalı ya da pet getirmemeli, yoksa bir iblis belirir ve herkesi öldürür. Başaramazsan {npc:14494} bir süre ortadan kaybolur (oyuncular 15 dakikadan iki saate kadar süreler bildiriyor); geri geldiğinde görev yeniden ondan alınabilir.",
	-- {npc:14494} Eris Havenfire
	["beside {npc:14494}, where the peasants walk to"] = "{npc:14494}'ın yanında, köylülerin vardığı yer",

	-- Step 5: The Eye of Shadow
	-- {item:18665} The Eye of Shadow · {npc:12397} Lord Kazzak · {zone:1419} Blasted Lands
	-- plural, as words: Doomguard Commanders = {npc:12396} Doomguard Commander
	["The splinter needs {item:18665} as well. {npc:12397}, a world boss in the {zone:1419} (a raid), always drops it; Manahounds and Doomguard Commanders there drop it rarely (about 3% and 2%), the Hederine of Winterspring hardly ever. It can be traded: check the Auction House first."] = "Kıymık için {item:18665} da gerekiyor. {zone:1419} bölgesinde bir dünya boss'u olan {npc:12397} (raid gerekir) onu her zaman düşürür; oradaki Manahounds ve Doomguard Commanders nadiren düşürür (yaklaşık %3 ve %2), Winterspring'deki Hederine'ler ise neredeyse hiç. Takas edilebilir: önce Auction House'a bak.",

	-- Step 6: Benediction
	-- {item:18659} Splinter of Nordrassil · {item:18646} The Eye of Divinity · {item:18665} The Eye of Shadow · {item:18608} Benediction
	["With the {item:18659}, {item:18646} and {item:18665} in your bags, use the splinter wherever you are: it becomes {item:18608}. Use {item:18608} to turn it into Anathema, the shadow staff, and back (a 30-minute cooldown)."] = "{item:18659}, {item:18646} ve {item:18665} çantandayken kıymığı nerede olursan ol kullan: {item:18608}'a dönüşür. {item:18608}'ı kullanarak onu gölge asası Anathema'ya çevirebilir ve geri dönüştürebilirsin (30 dakikalık bekleme süresi).",
	-- {item:18659} Splinter of Nordrassil · {item:18608} Benediction
	["Use the {item:18659} with both Eyes in your bags: {item:18608}"] = "Her iki Eye çantandayken {item:18659}'i kullan: {item:18608}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{item:18646} comes from the {object:179703}, the chest that appears when {npc:12018} yields in {area:2717}, a 40-player raid (it is in the cache about half the time). {area:2717}'s portal is at the bottom of {area:1584}; once you have done Attunement to the Core (a {item:18412} from beside that portal), {npc:14387} inside {area:254} ports you straight in. Nothing in this chain starts without the Eye: {npc:14494} is invisible until you equip it."] = "{item:18646}, 40 kişilik raid {area:2717}'da {npc:12018} teslim olunca beliren {object:179703} sandığından çıkar (yaklaşık her iki seferden birinde sandıktan çıkar). {area:2717}'un portalı {area:1584} zindanının en dibindedir; Attunement to the Core'u yaptıktan sonra (o portalın yanından alınan bir {item:18412}), {area:254} içindeki {npc:14387} seni doğrudan içeri ışınlar. Bu zincirde Eye olmadan hiçbir şey başlamaz: {npc:14494}, onu kuşanana kadar görünmezdir.",
}
