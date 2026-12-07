-- Turkish (trTR): the guide forever/class/shaman/call-of-water-horde (forever/class/shaman/call-of-water-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:63} Call of Water
	["{quest:63} (Horde)"] = "{quest:63} (Horde)",
	-- {item:5177} Water Totem · {spell:5394} Healing Stream Totem
	["The {item:5177} that lets you place water totems, and {spell:5394} with it."] = "Su totemlerini dikmeni sağlayan {item:5177} ve onunla birlikte {spell:5394}.",

	-- Step 1: Searn Firewarder
	-- {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom · {npc:5901} Islen Waterseer · {zone:1413} Barrens · {area:362} Razor Hill
	["At 20 {npc:5892} in the {object:172957} sends you to {npc:5901} in the {zone:1413}. (Swart in {area:362} gives the same letter: carry either.)"] = "20. seviyede {object:172957}'daki {npc:5892}, seni {zone:1413} bölgesindeki {npc:5901}'e gönderir. ({area:362} kasabasındaki Swart da aynı mektubu verir: ikisinden birini taşı.)",

	-- Step 2: Xanis Flameweaver
	-- {npc:5906} Xanis Flameweaver · {area:1640} Spirit Rise · {zone:1456} Thunder Bluff · {npc:5901} Islen Waterseer · {zone:1413} Barrens · {npc:3066} Narm Skychaser · {area:222} Bloodhoof Village
	["At 20 {npc:5906}, a shaman trainer on {area:1640} in {zone:1456}, sends you to {npc:5901} in the {zone:1413}. ({npc:3066} in {area:222} gives the same letter: carry either.)"] = "20. seviyede {zone:1456}'ta, {area:1640} üzerindeki Shaman eğitmenlerinden {npc:5906}, seni {zone:1413} bölgesindeki {npc:5901}'e gönderir. ({area:222} köyündeki {npc:3066} da aynı mektubu verir: ikisinden birini taşı.)",

	-- Step 3: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} is not in {area:392}: take the small coast road south from {area:392} past the pirate camp and over a low hill; her fishing hut, with a shark strung up outside, stands by the water before the pirate ship. If you reach the ship you went too far."] = "{npc:5901} {area:392}'te değildir: {area:392}'ten güneye, korsan kampının önünden geçip alçak bir tepeyi aşan küçük sahil yolunu tut; dışında bir köpekbalığı asılı duran balıkçı kulübesi, korsan gemisinden önce suyun kenarındadır. Gemiye vardıysan fazla ilerlemişsin.",

	-- Step 4
	-- {npc:5901} Islen Waterseer · {npc:5892} Searn Firewarder
	["{npc:5901}: {npc:5892}'s letter"] = "{npc:5901}: {npc:5892}'ın mektubu",

	-- Step 5
	-- {npc:5901} Islen Waterseer · {npc:5906} Xanis Flameweaver
	["{npc:5901}: {npc:5906}' letter"] = "{npc:5901}: {npc:5906}'ın mektubu",

	-- Step 6
	-- {npc:5901} Islen Waterseer
	["{npc:5901}: Swart's letter"] = "{npc:5901}: Swart'ın mektubu",

	-- Step 7
	-- {npc:5901} Islen Waterseer
	["{npc:5901}: Narm's letter"] = "{npc:5901}: Narm'ın mektubu",

	-- Step 9: Brine
	-- {npc:5899} Brine · {zone:1413} Barrens · {area:378} Camp Taurajo · {area:1701} Blackthorn Ridge
	["{npc:5899} lives in the southern {zone:1413}, south of {area:378}: her hut sits on a hilltop of {area:1701} with a spinning windmill beside it, and the way up is the ridge by the lone tree. Quilboar camp all around the hill; Stormhides, thunderhawks and hyenas roam the plains on the way."] = "{npc:5899}, {zone:1413} bölgesinin güneyinde, {area:378}'nun güneyinde yaşar: kulübesi {area:1701} üzerindeki bir tepenin başında, yanında dönen bir yel değirmeniyle durur; yukarı çıkan yol yalnız ağacın yanındaki sırttır. Tepenin dört bir yanı quilboar kampı; yol boyunca ovalarda Stormhides, thunderhawk'lar ve sırtlanlar dolaşır.",

	-- Step 10: The Quilboar Watering Hole
	-- {object:107046} Quilboar Watering Hole
	["The {object:107046}"] = "{object:107046}",
	-- {npc:5899} Brine · {item:7766} Empty Brown Waterskin · {npc:3456} Razormane Pathfinder
	["The muddy pond below {npc:5899}'s hut. Step right into the puddle before you use the {item:7766} (too far away and it refuses). Filling it calls a hostile {npc:3456} (level 20): kill it, and watch for the quilboar hunter by the pond, who may start shooting afterwards."] = "{npc:5899}'ın kulübesinin altındaki çamurlu gölet. {item:7766}'i kullanmadan önce tam su birikintisinin içine gir (fazla uzaktaysan işe yaramaz). Doldurmak düşman bir {npc:3456} (20. seviye) çağırır: onu öldür ve göletin yanındaki quilboar avcısına dikkat et, ardından ateş etmeye başlayabilir.",
	-- {item:7766} Empty Brown Waterskin
	["{item:7766}, standing in the puddle"] = "{item:7766}, su birikintisinin içinde durarak",

	-- Step 12: The Spring Well
	-- {object:107045} Spring Well
	["The {object:107045}"] = "{object:107045}",
	-- {object:107045} Spring Well · {area:272} Tarren Mill · {zone:1413} Barrens · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1458} Undercity · {zone:1421} Silverpine Forest · {area:287} Hillsbrad · {item:7768} Empty Red Waterskin
	["The {object:107045} stands in the middle of {area:272}, just outside the church. From the {zone:1413}: the zeppelin from {zone:1454} to {zone:1420}, then south past the {zone:1458} and through {zone:1421} (or fly once you have the {area:272} flight path). {area:287} is contested: Alliance players may attack. Stand beside the well and use the {item:7768}."] = "{object:107045}, {area:272}'in ortasında, kilisenin hemen dışında durur. {zone:1413} bölgesinden gelirken: {zone:1454}'dan {zone:1420}'e zeplinle git, sonra güneye, {zone:1458}'yi geçip {zone:1421} içinden ilerle (ya da {area:272} uçuş noktasını aldıysan uç). {area:287} çekişmeli bölgedir: Alliance oyuncuları saldırabilir. Kuyunun yanında dur ve {item:7768}'i kullan.",
	-- {item:7768} Empty Red Waterskin
	["{item:7768}, beside the well"] = "{item:7768}, kuyunun yanında",

	-- Step 14: The Ruins of Stardust
	-- {area:415} Astranaar · {zone:1413} Barrens · {area:1703} Mor'shan Rampart · {npc:12836} Wandering Protector · {zone:1440} Ashenvale · {item:7767} Empty Blue Waterskin
	["The right fountain stands in a ring of standing stones on the island of the small green lake south of {area:415}, west of Lake Mystral (not the island in Lake Mystral itself). From the {zone:1413} take the road north through the {area:1703} and on west. Water elementals and walking treants guard the lake and root you in place; an elite {npc:12836} roams {zone:1440} and can pass close by. Use the {item:7767} beside the fountain."] = "Doğru çeşme, {area:415}'ın güneyinde, Lake Mystral'ın batısındaki küçük yeşil gölün adasında, dikili taşlardan bir halkanın içindedir (Lake Mystral'ın kendi adası değil). {zone:1413} bölgesinden kuzeye, {area:1703} üzerinden geçen yolu tut ve batıya devam et. Gölü su elementalleri ve yürüyen treant'lar korur, seni olduğun yere köklerle bağlarlar; elit bir {npc:12836} {zone:1440} bölgesinde dolaşır ve yakınından geçebilir. Çeşmenin yanında {item:7767}'i kullan.",
	-- {item:7767} Empty Blue Waterskin
	["{item:7767}, beside the fountain"] = "{item:7767}, çeşmenin yanında",

	-- Step 15: Brine
	-- {npc:5899} Brine · {item:7810} Vial of Purest Water · {npc:5901} Islen Waterseer
	["Back to {npc:5899}. She gives you the {item:7810} for {npc:5901}."] = "{npc:5899}'a dön. Sana {npc:5901} için {item:7810} verir.",
	-- {item:7810} Vial of Purest Water · {npc:5901} Islen Waterseer
	["the {item:7810}, for {npc:5901}"] = "{item:7810}, {npc:5901} için",

	-- Step 16: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {item:6637} Water Sapta · {item:7811} Remaining Drops of Purest Water
	["{npc:5901} hands you the {item:6637} and the {item:7811}: take everything she offers before you leave for Silverpine, or you will be back for more."] = "{npc:5901} sana {item:6637} ve {item:7811} verir: Silverpine'a gitmeden önce verdiği her şeyi al, yoksa eksikler için yeniden gelmek zorunda kalırsın.",
	-- {npc:5901} Islen Waterseer · {item:6637} Water Sapta
	["{npc:5901}: your {item:6637}"] = "{npc:5901}: kendi {item:6637}'n",

	-- Step 17: Lost the Water Sapta?
	-- {quest:972} Water Sapta
	["Lost the {quest:972}?"] = "{quest:972}'yı kaybettin mi?",
	-- {quest:972} Water Sapta · {npc:5901} Islen Waterseer
	["Only if the {quest:972} is gone from your bags: {npc:5901} gives you another."] = "Yalnızca {quest:972} çantalarında yoksa: {npc:5901} sana yenisini verir.",
	-- {npc:5901} Islen Waterseer · {quest:972} Water Sapta
	["{npc:5901}: a new {quest:972}"] = "{npc:5901}: yeni bir {quest:972}",

	-- Step 18: The Brazier of Everfount
	-- {object:113791} Brazier of Everfount
	["The {object:113791}"] = "{object:113791}",
	-- {area:228} Sepulcher · {item:6637} Water Sapta · {npc:5894} Corrupt Minor Manifestation of Water · {spell:8056} Frost Shock · {spell:122} Frost Nova
	["Fly to the {area:228}. The shrine lies in a hollow just south-west of it: go round the back of the crypt to the thick tree between the two hills, hop past it onto the rocks and drop west down the slope to the pool (each drop costs a little health). Drink the {item:6637} beside the tall standing stone by the pool: several water elementals appear, and only the corrupt one near the middle can be attacked (Tab picks it). The {npc:5894} is level 22 and casts {spell:8056} and {spell:122}; if someone just killed it, it is back in about three minutes. Its bracers always drop."] = "{area:228}'a uç. Tapınak, onun hemen güneybatısındaki bir çukurdadır: mahzenin arkasından dolaşıp iki tepe arasındaki kalın ağaca git, yanından kayalara zıpla ve yamaçtan batıya, gölcüğe in (her atlayış biraz can götürür). Gölcüğün yanındaki uzun dikili taşın yanında {item:6637}'yı iç: birkaç su elementali belirir ve yalnızca ortaya yakın olan bozulmuş olana saldırılabilir (Tab onu seçer). {npc:5894} 22. seviyedir, {spell:8056} ve {spell:122} büyülerini yapar; biri az önce öldürdüyse yaklaşık üç dakikada geri gelir. Bilezikleri her zaman düşer.",
	-- {item:6637} Water Sapta
	["{item:6637}, beside the standing stone"] = "{item:6637}, dikili taşın yanında",

	-- Step 19: The Minor Manifestation of Water
	-- {npc:5895} Minor Manifestation of Water
	["The {npc:5895}"] = "{npc:5895}",
	-- {object:113791} Brazier of Everfount · {npc:5895} Minor Manifestation of Water · {spell:8202} Sapta Sight · {item:7813} Shard of Water · {npc:5901} Islen Waterseer · {quest:63} Call of Water · {item:6637} Water Sapta · {npc:7007} Tiev Mordune
	["The {object:113791} takes the bracers and the drops. A few seconds later the pure {npc:5895} rises on the stone in the middle of the pool: seen only while the {spell:8202} lasts, and it gives the {item:7813} for {npc:5901}. If it is gone first, {npc:5901}'s {quest:63} gives a fresh {item:6637} for {npc:7007}, just west of the shrine, who calls the spirit back."] = "{object:113791} bilezikleri ve damlaları alır. Birkaç saniye sonra saf {npc:5895} gölcüğün ortasındaki taşın üstünde yükselir: yalnızca {spell:8202} sürerken görünür ve sana {npc:5901} için {item:7813} verir. Sen yetişemeden kaybolursa, {npc:5901}'ın {quest:63} görevi tapınağın hemen batısındaki {npc:7007} için yeni bir {item:6637} verir; ruhu o geri çağırır.",

	-- Step 20: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet · {item:5177} Water Totem
	["Back to {npc:5901} south of {area:392}. Keep the {item:5177} in your bags for good: every water totem needs it."] = "{area:392}'in güneyindeki {npc:5901}'e dön. {item:5177} çantanda hep kalsın: her su totemi ona ihtiyaç duyar.",
	-- {npc:5901} Islen Waterseer · {spell:5394} Healing Stream Totem · {item:5177} Water Totem
	["{npc:5901}: {spell:5394} and your {item:5177}"] = "{npc:5901}: {spell:5394} ve kendi {item:5177}'in",
}
