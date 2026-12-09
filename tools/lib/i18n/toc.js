'use strict';
// The game's AddOns list shows each addon's `## Title` and `## Notes`, and in
// a client language the `## Title-<locale>` and `## Notes-<locale>` beside
// them. These are the translations of every Polestar addon's, written once
// here (AI translations, glossary: data/i18n/glossary; Polestar, Codex
// and the names of people and projects are kept as they are).
//
//   tocLines(addon) -> ['## Title-deDE: ...', '## Notes-deDE: ...', ...]
//     for every client locale (CLIENT_LOCALE_CODES order). addon: the folder name;
//     the language folders Polestar_<locale> name their own language.
//   languageAddon(locale) -> 'Polestar_<locale>': our guides' texts
//     (Texts.lua) and the game's names (Names.lua) in that language, one
//     load-on-demand folder (rust/crates/forge-guide/src/toc.rs is the twin)
//   languageToc(locale, iface, version) -> its TOC, written alike by
//     `forge guide compile` and `forge data names`
//   retiredLanguageAddons(locale) -> the two folders it replaced (0.3.0)
// The TOCs in the repository carry these lines as they are; the generated
// ones (Codex, QuestDB, ItemDB, Guides, the language folders) get them from their
// builders. tests/i18n-toc.test.js checks every TOC under addon/.

const { LOCALES, CLIENT_LOCALE_CODES: LOCALE_CODES } = require('./locales');
const { GENERATED_MARKER } = require('../pack/format');

const TEXT = {
	Polestar: {
		title: { deDE: 'Polestar', esES: 'Polestar', esMX: 'Polestar', frFR: 'Polestar', koKR: 'Polestar', ptBR: 'Polestar', ruRU: 'Polestar', zhCN: 'Polestar', zhTW: 'Polestar' },
		notes: {
			deDE: 'Leveling-Guides für World of Warcraft: Forever.',
			esES: 'Guías para subir de nivel en World of Warcraft: Forever.',
			esMX: 'Guías para subir de nivel en World of Warcraft: Forever.',
			frFR: 'Guides de montée en niveau pour World of Warcraft: Forever.',
			koKR: 'World of Warcraft: Forever 레벨업 가이드.',
			ptBR: 'Guias de evolução para World of Warcraft: Forever.',
			ruRU: 'Гайды по прокачке для World of Warcraft: Forever.',
			zhCN: '魔兽世界：Forever 练级指南。',
			zhTW: 'World of Warcraft: Forever 的升級指南。',
		},
	},
	Polestar_Codex: {
		title: { deDE: 'Polestar Codex', esES: 'Polestar Codex', esMX: 'Polestar Codex', frFR: 'Polestar Codex', koKR: 'Polestar Codex', ptBR: 'Polestar Codex', ruRU: 'Polestar Codex', zhCN: 'Polestar Codex', zhTW: 'Polestar Codex' },
		notes: {
			deDE: 'Teil von Polestar: Gegenstände, Reittiere, Haustiere, NPCs, Quests und wo man sie bekommt, Dungeons und Rares, für Nachschlagen, Dungeons und Rares. Wird bei Bedarf geladen.',
			esES: 'Parte de Polestar: objetos, monturas, mascotas, PNJ, misiones y dónde conseguirlos, mazmorras y raros, para Buscador, Mazmorras y Raros. Se carga bajo demanda.',
			esMX: 'Parte de Polestar: objetos, monturas, mascotas, PNJ, misiones y dónde conseguirlos, calabozos y raros, para Buscador, Calabozos y Raros. Se carga bajo demanda.',
			frFR: 'Fait partie de Polestar : objets, montures, mascottes, PNJ, quêtes et où les obtenir, donjons et rares, pour Recherche, Donjons et Rares. Chargé à la demande.',
			koKR: 'Polestar의 일부: 아이템, 탈것, 애완동물, NPC, 퀘스트와 얻는 곳, 던전과 희귀 몬스터. 찾아보기, 던전, 희귀에서 씁니다. 필요할 때 불러옵니다.',
			ptBR: 'Parte do Polestar: itens, montarias, mascotes, PNJs, missões e onde obtê-los, masmorras e raros, para Consulta, Masmorras e Raros. Carregado sob demanda.',
			ruRU: 'Часть Polestar: предметы, транспорт, питомцы, NPC, задания и где их получить, подземелья и редкие существа для разделов «Поиск», «Подземелья» и «Редкие». Загружается по требованию.',
			zhCN: 'Polestar 的组成部分：物品、坐骑、宠物、NPC、任务及其获取途径、地下城和稀有怪物，供查询、地下城和稀有页面使用。按需加载。',
			zhTW: 'Polestar 的一部分：物品、坐騎、寵物、NPC、任務及其取得方式、地城與稀有怪物，供查詢、地城與稀有頁面使用。按需載入。',
		},
	},
	Polestar_Guides: {
		title: { deDE: 'Polestar Guides', esES: 'Polestar: guías', esMX: 'Polestar: guías', frFR: 'Polestar : guides', koKR: 'Polestar 가이드', ptBR: 'Polestar: guias', ruRU: 'Polestar: гайды', zhCN: 'Polestar 指南', zhTW: 'Polestar 指南' },
		notes: {
			deDE: 'Leveling-, Berufs-, Ruf- und Sammel-Guides für Polestar.',
			esES: 'Guías de subida de nivel, profesiones, reputación y coleccionables para Polestar.',
			esMX: 'Guías de subida de nivel, profesiones, reputación y coleccionables para Polestar.',
			frFR: 'Guides de montée en niveau, de métiers, de réputation et de collection pour Polestar.',
			koKR: 'Polestar용 레벨업, 전문 기술, 평판, 수집품 가이드.',
			ptBR: 'Guias de evolução, profissões, reputação e colecionáveis para o Polestar.',
			ruRU: 'Гайды по прокачке, профессиям, репутации и коллекциям для Polestar.',
			zhCN: 'Polestar 的练级、专业、声望和收藏指南。',
			zhTW: 'Polestar 的升級、專業、聲望與收藏指南。',
		},
	},
	Polestar_Guides_Alliance: {
		title: { deDE: 'Polestar Guides (Allianz)', esES: 'Polestar: guías (Alianza)', esMX: 'Polestar: guías (Alianza)', frFR: 'Polestar : guides (Alliance)', koKR: 'Polestar 가이드 (얼라이언스)', ptBR: 'Polestar: guias (Aliança)', ruRU: 'Polestar: гайды (Альянс)', zhCN: 'Polestar 指南（联盟）', zhTW: 'Polestar 指南（聯盟）' },
		notes: {
			deDE: 'Guides von Polestar für Charaktere der Allianz, mit den Laufwegen jedes Volkes. Wird bei Bedarf geladen.',
			esES: 'Guías de Polestar para personajes de la Alianza, con los recorridos de cada raza. Se carga bajo demanda.',
			esMX: 'Guías de Polestar para personajes de la Alianza, con los recorridos de cada raza. Se carga bajo demanda.',
			frFR: 'Guides de Polestar pour les personnages de l\'Alliance, avec les trajets de chaque race. Chargé à la demande.',
			koKR: '얼라이언스 캐릭터를 위한 Polestar 가이드와 종족별 도보 경로. 필요할 때 불러옵니다.',
			ptBR: 'Guias do Polestar para personagens da Aliança, com os trajetos de cada raça. Carregado sob demanda.',
			ruRU: 'Гайды Polestar для персонажей Альянса с пешими маршрутами каждой расы. Загружается по требованию.',
			zhCN: 'Polestar 的联盟角色指南，含各种族的步行路线。按需加载。',
			zhTW: 'Polestar 的聯盟角色指南，含各種族的步行路線。按需載入。',
		},
	},
	Polestar_Guides_Horde: {
		title: { deDE: 'Polestar Guides (Horde)', esES: 'Polestar: guías (Horda)', esMX: 'Polestar: guías (Horda)', frFR: 'Polestar : guides (Horde)', koKR: 'Polestar 가이드 (호드)', ptBR: 'Polestar: guias (Horda)', ruRU: 'Polestar: гайды (Орда)', zhCN: 'Polestar 指南（部落）', zhTW: 'Polestar 指南（部落）' },
		notes: {
			deDE: 'Guides von Polestar für Charaktere der Horde, mit den Laufwegen jedes Volkes. Wird bei Bedarf geladen.',
			esES: 'Guías de Polestar para personajes de la Horda, con los recorridos de cada raza. Se carga bajo demanda.',
			esMX: 'Guías de Polestar para personajes de la Horda, con los recorridos de cada raza. Se carga bajo demanda.',
			frFR: 'Guides de Polestar pour les personnages de la Horde, avec les trajets de chaque race. Chargé à la demande.',
			koKR: '호드 캐릭터를 위한 Polestar 가이드와 종족별 도보 경로. 필요할 때 불러옵니다.',
			ptBR: 'Guias do Polestar para personagens da Horda, com os trajetos de cada raça. Carregado sob demanda.',
			ruRU: 'Гайды Polestar для персонажей Орды с пешими маршрутами каждой расы. Загружается по требованию.',
			zhCN: 'Polestar 的部落角色指南，含各种族的步行路线。按需加载。',
			zhTW: 'Polestar 的部落角色指南，含各種族的步行路線。按需載入。',
		},
	},
	Polestar_ItemDB: {
		title: { deDE: 'Polestar Gegenstandsdaten', esES: 'Polestar: datos de objetos', esMX: 'Polestar: datos de objetos', frFR: 'Polestar : données d\'objets', koKR: 'Polestar 아이템 데이터', ptBR: 'Polestar: dados de itens', ruRU: 'Polestar: данные предметов', zhCN: 'Polestar 物品数据', zhTW: 'Polestar 物品資料' },
		notes: {
			deDE: 'Gegenstandswerte für Polestars Ausrüstungsratschläge. Wird bei Bedarf geladen.',
			esES: 'Estadísticas de objetos para los consejos de equipo de Polestar. Se carga bajo demanda.',
			esMX: 'Estadísticas de objetos para los consejos de equipo de Polestar. Se carga bajo demanda.',
			frFR: 'Caractéristiques des objets pour les conseils d\'équipement de Polestar. Chargé à la demande.',
			koKR: 'Polestar 장비 조언에 쓰는 아이템 능력치. 필요할 때 불러옵니다.',
			ptBR: 'Atributos de itens para as dicas de equipamento do Polestar. Carregado sob demanda.',
			ruRU: 'Характеристики предметов для советов Polestar по снаряжению. Загружается по требованию.',
			zhCN: 'Polestar 装备建议所用的物品属性。按需加载。',
			zhTW: 'Polestar 裝備建議所用的物品屬性。按需載入。',
		},
	},
	Polestar_Nav: {
		title: { deDE: 'Polestar Navigation', esES: 'Polestar: navegación', esMX: 'Polestar: navegación', frFR: 'Polestar : navigation', koKR: 'Polestar 길찾기', ptBR: 'Polestar: navegação', ruRU: 'Polestar: навигация', zhCN: 'Polestar 导航', zhTW: 'Polestar 導航' },
		notes: {
			deDE: 'Teil von Polestar: Laufwege für den Pfeil, mit Polestars eigener Wegfindung, entstanden aus der Wegfindung von Shortest Path Forever (Cillian Berragan, github.com/cjber/shortest-path-forever, mit seiner Erlaubnis verwendet). Wird bei Bedarf geladen.',
			esES: 'Parte de Polestar: rutas a pie para la flecha, con el cálculo de rutas propio de Polestar, que partió del de Shortest Path Forever (Cillian Berragan, github.com/cjber/shortest-path-forever, usado con su permiso). Se carga bajo demanda.',
			esMX: 'Parte de Polestar: rutas a pie para la flecha, con el cálculo de rutas propio de Polestar, que partió del de Shortest Path Forever (Cillian Berragan, github.com/cjber/shortest-path-forever, usado con su permiso). Se carga bajo demanda.',
			frFR: 'Fait partie de Polestar : itinéraires à pied pour la flèche, calculés par le routeur de Polestar, issu de celui de Shortest Path Forever (Cillian Berragan, github.com/cjber/shortest-path-forever, utilisé avec sa permission). Chargé à la demande.',
			koKR: 'Polestar의 일부: 화살표용 도보 경로. Shortest Path Forever의 길찾기(Cillian Berragan, github.com/cjber/shortest-path-forever, 허락을 받아 사용)에서 출발한 Polestar 자체 길찾기를 씁니다. 필요할 때 불러옵니다.',
			ptBR: 'Parte do Polestar: rotas a pé para a seta, com o cálculo de rotas próprio do Polestar, que partiu do Shortest Path Forever (Cillian Berragan, github.com/cjber/shortest-path-forever, usado com permissão dele). Carregado sob demanda.',
			ruRU: 'Часть Polestar: пешие маршруты для стрелки, построенные собственным алгоритмом Polestar, выросшим из алгоритма Shortest Path Forever (Cillian Berragan, github.com/cjber/shortest-path-forever, используется с его разрешения). Загружается по требованию.',
			zhCN: 'Polestar 的组成部分：为箭头提供步行路线，采用 Polestar 自己的寻路，源自 Shortest Path Forever 的寻路（Cillian Berragan，github.com/cjber/shortest-path-forever，经其许可使用）。按需加载。',
			zhTW: 'Polestar 的一部分：為箭頭提供步行路線，採用 Polestar 自己的尋路，源自 Shortest Path Forever 的尋路（Cillian Berragan，github.com/cjber/shortest-path-forever，經其許可使用）。按需載入。',
		},
	},
	Polestar_Options: {
		title: { deDE: 'Polestar-Einstellungen', esES: 'Polestar: configuración', esMX: 'Polestar: configuración', frFR: 'Polestar : réglages', koKR: 'Polestar 설정', ptBR: 'Polestar: configurações', ruRU: 'Polestar: настройки', zhCN: 'Polestar 设置', zhTW: 'Polestar 設定' },
		notes: {
			deDE: 'Teil von Polestar: das Einstellungsfenster, seine Darstellungsseiten und ihre Vorschauen. Wird geladen, wenn du die Einstellungen öffnest.',
			esES: 'Parte de Polestar: la ventana de configuración, sus páginas de aspecto y sus vistas previas. Se carga al abrir la configuración.',
			esMX: 'Parte de Polestar: la ventana de configuración, sus páginas de aspecto y sus vistas previas. Se carga al abrir la configuración.',
			frFR: 'Fait partie de Polestar : la fenêtre des réglages, ses pages d\'apparence et leurs aperçus. Chargé à l\'ouverture des réglages.',
			koKR: 'Polestar의 일부: 설정 창과 모양 페이지, 그 미리 보기. 설정을 열 때 불러옵니다.',
			ptBR: 'Parte do Polestar: a janela de configurações, suas páginas de aparência e as prévias delas. Carregado ao abrir as configurações.',
			ruRU: 'Часть Polestar: окно настроек, его страницы оформления и их предпросмотр. Загружается при открытии настроек.',
			zhCN: 'Polestar 的组成部分：设置窗口、外观页面及其预览。打开设置时加载。',
			zhTW: 'Polestar 的一部分：設定視窗、外觀頁面及其預覽。開啟設定時載入。',
		},
	},
	// The quest-log modes (#3701): Free mode and the finished-quest guide's planner, loaded when one opens.
	Polestar_FreeMode: {
		title: { deDE: 'Polestar-Freimodus', esES: 'Polestar: modo libre', esMX: 'Polestar: modo libre', frFR: 'Polestar : mode libre', koKR: 'Polestar 자유 모드', ptBR: 'Polestar: modo livre', ruRU: 'Polestar: свободный режим', zhCN: 'Polestar 自由模式', zhTW: 'Polestar 自由模式' },
		notes: {
			deDE: 'Teil von Polestar: der Freimodus, deine eigenen Quests als Guide, und der Guide zum Abgeben erledigter Quests. Wird geladen, wenn einer davon geöffnet wird.',
			esES: 'Parte de Polestar: el modo libre, tus propias misiones como guía, y la guía para entregar tus misiones completadas. Se carga al abrir uno de ellos.',
			esMX: 'Parte de Polestar: el modo libre, tus propias misiones como guía, y la guía para entregar tus misiones terminadas. Se carga al abrir uno de ellos.',
			frFR: 'Fait partie de Polestar : le mode libre, vos propres quêtes comme guide, et le guide pour rendre vos quêtes terminées. Chargé à l\'ouverture de l\'un d\'eux.',
			koKR: 'Polestar의 일부: 자유 모드(내가 받은 퀘스트를 가이드로)와 완료한 퀘스트 제출 가이드. 둘 중 하나를 열 때 불러옵니다.',
			ptBR: 'Parte do Polestar: o modo livre, suas próprias missões como guia, e o guia para entregar suas missões concluídas. Carregado ao abrir um deles.',
			ruRU: 'Часть Polestar: свободный режим, ваши собственные задания как гайд, и гайд для сдачи выполненных заданий. Загружается при открытии одного из них.',
			zhCN: 'Polestar 的组成部分：自由模式（把你自己的任务当作指南）和交还已完成任务的指南。打开其中之一时加载。',
			zhTW: 'Polestar 的一部分：自由模式（把你自己的任務當作指南）和繳交已完成任務的指南。開啟其中之一時載入。',
		},
	},

	// The ground trail (#705): its painter and introduction, loaded when the trail is turned on or its introduction opens.
	Polestar_GroundTrail: {
		title: { deDE: 'Polestar-Bodenspur', esES: 'Polestar: rastro en el suelo', esMX: 'Polestar: rastro en el suelo', frFR: 'Polestar : traînée au sol', koKR: 'Polestar 지면 길잡이', ptBR: 'Polestar: rastro no chão', ruRU: 'Polestar: след на земле', zhCN: 'Polestar 地面轨迹', zhTW: 'Polestar 地面軌跡' },
		notes: {
			deDE: 'Teil von Polestar: die Bodenspur, Funken vor dir entlang deiner Route. Wird geladen, wenn du sie einschaltest.',
			esES: 'Parte de Polestar: el rastro en el suelo, destellos delante de ti a lo largo de tu ruta. Se carga al activarlo.',
			esMX: 'Parte de Polestar: el rastro en el suelo, destellos delante de ti a lo largo de tu ruta. Se carga al activarlo.',
			frFR: 'Fait partie de Polestar : la traînée au sol, des étincelles devant vous le long de votre itinéraire. Chargé quand vous l\'activez.',
			koKR: 'Polestar의 일부: 지면 길잡이, 경로를 따라 앞쪽 바닥에 반짝임을 그립니다. 켤 때 불러옵니다.',
			ptBR: 'Parte do Polestar: o rastro no chão, brilhos à sua frente ao longo da rota. Carregado ao ativá-lo.',
			ruRU: 'Часть Polestar: след на земле, искры впереди вдоль вашего маршрута. Загружается, когда вы его включаете.',
			zhCN: 'Polestar 的组成部分：地面轨迹，沿你的路线在前方地面上闪烁。开启时加载。',
			zhTW: 'Polestar 的一部分：地面軌跡，沿你的路線在前方地面上閃爍。開啟時載入。',
		},
	},

	// The group finder: players on the same quests, loaded while it is on.
	Polestar_GroupFinder: {
		title: { deDE: 'Polestar-Gruppensuche', esES: 'Polestar: buscador de grupo', esMX: 'Polestar: buscador de grupo', frFR: 'Polestar : recherche de groupe', koKR: 'Polestar 파티 찾기', ptBR: 'Polestar: localizador de grupo', ruRU: 'Polestar: поиск группы', zhCN: 'Polestar 队伍查找', zhTW: 'Polestar 隊伍搜尋' },
		notes: {
			deDE: 'Teil von Polestar: findet Spieler, die es nutzen und an deinen Quests sind, um mit ihnen eine Gruppe zu bilden. Wird geladen, solange es eingeschaltet ist.',
			esES: 'Parte de Polestar: encuentra a los jugadores que lo usan y hacen tus misiones, para agruparte con ellos. Se carga mientras está activado.',
			esMX: 'Parte de Polestar: encuentra a los jugadores que lo usan y hacen tus misiones, para agruparte con ellos. Se carga mientras está activado.',
			frFR: 'Fait partie de Polestar : trouve les joueurs qui l\'utilisent et font vos quêtes, pour grouper avec eux. Chargé tant qu\'il est activé.',
			koKR: 'Polestar의 일부: 같은 퀘스트를 하는 Polestar 사용자를 찾아 함께 파티를 맺습니다. 켜져 있는 동안 불러옵니다.',
			ptBR: 'Parte do Polestar: encontra os jogadores que o usam e fazem suas missões, para formar grupo com eles. Carregado enquanto estiver ativado.',
			ruRU: 'Часть Polestar: находит игроков с Polestar на ваших заданиях, чтобы собраться с ними в группу. Загружается, пока включён.',
			zhCN: 'Polestar 的组成部分：寻找正在做你的任务、同样使用它的玩家，与他们组队。开启时加载。',
			zhTW: 'Polestar 的一部分：尋找正在做你的任務、同樣使用它的玩家，與他們組隊。開啟時載入。',
		},
	},

	// The Language setting's early copy (Polestar_Language): loaded before Polestar, so its files load in that language.
	Polestar_Language: {
		title: { deDE: 'Polestar-Sprache', esES: 'Polestar: idioma', esMX: 'Polestar: idioma', frFR: 'Polestar : langue', koKR: 'Polestar 언어', ptBR: 'Polestar: idioma', ruRU: 'Polestar: язык', zhCN: 'Polestar 语言', zhTW: 'Polestar 語言' },
		notes: {
			deDE: 'Teil von Polestar: hält die in den Einstellungen gewählte Sprache bereit, schon während Polestar lädt, damit ganz Polestar in ihr erscheint.',
			esES: 'Parte de Polestar: guarda el idioma elegido en la configuración para que Polestar lo lea ya al cargarse y se muestre entero en él.',
			esMX: 'Parte de Polestar: guarda el idioma elegido en la configuración para que Polestar lo lea ya al cargarse y se muestre entero en él.',
			frFR: 'Fait partie de Polestar : garde la langue choisie dans les réglages pour que Polestar la lise dès son chargement et s\'affiche entièrement dans cette langue.',
			koKR: 'Polestar의 일부: 설정에서 고른 언어를 보관해 Polestar가 불러오는 순간부터 읽게 하여, Polestar 전체가 그 언어로 표시됩니다.',
			ptBR: 'Parte do Polestar: guarda o idioma escolhido nas configurações para que o Polestar o leia já ao carregar e apareça todo nele.',
			ruRU: 'Часть Polestar: хранит язык, выбранный в настройках, чтобы Polestar читал его уже при загрузке и весь отображался на нём.',
			zhCN: 'Polestar 的组成部分：保存在设置中选择的语言，让 Polestar 加载时就能读取，使整个 Polestar 都以该语言显示。',
			zhTW: 'Polestar 的一部分：保存在設定中選擇的語言，讓 Polestar 載入時就能讀取，使整個 Polestar 都以該語言顯示。',
		},
	},

	// Polestar's ten skins and the Atlas layout (one folder since 0.4.3, #3507): loaded with the first one used or listed.
	Polestar_Skins: {
		title: { deDE: 'Polestar-Skins', esES: 'Polestar: aspectos', esMX: 'Polestar: aspectos', frFR: 'Polestar : skins', koKR: 'Polestar 스킨', ptBR: 'Polestar: aparências', ruRU: 'Polestar: облики', zhCN: 'Polestar 皮肤', zhTW: 'Polestar 外觀主題' },
		notes: {
			deDE: 'Teil von Polestar: seine zehn Skins und das Atlas-Layout. Wird geladen, wenn du einen davon verwendest oder die Einstellungen sie auflisten.',
			esES: 'Parte de Polestar: sus diez aspectos y el diseño Atlas. Se carga al usar uno de ellos o cuando la configuración los muestra.',
			esMX: 'Parte de Polestar: sus diez aspectos y el diseño Atlas. Se carga al usar uno de ellos o cuando la configuración los muestra.',
			frFR: 'Fait partie de Polestar : ses dix skins et la disposition Atlas. Chargé quand vous en utilisez un ou quand les réglages les affichent.',
			koKR: 'Polestar의 일부: 스킨 열 가지와 Atlas 레이아웃. 그중 하나를 쓰거나 설정에서 목록을 보일 때 불러옵니다.',
			ptBR: 'Parte do Polestar: suas dez aparências e o layout Atlas. Carregado ao usar uma delas ou quando as configurações as mostram.',
			ruRU: 'Часть Polestar: его десять обликов и макет Atlas. Загружается, когда выбран один из них или когда настройки показывают их список.',
			zhCN: 'Polestar 的组成部分：十款皮肤和 Atlas 布局。使用其中之一或在设置中列出它们时加载。',
			zhTW: 'Polestar 的一部分：十款外觀主題與 Atlas 版面。使用其中之一或在設定中列出它們時載入。',
		},
	},
	Polestar_QuestDB: {
		title: { deDE: 'Polestar Quest-Datenbank', esES: 'Polestar: base de datos de misiones', esMX: 'Polestar: base de datos de misiones', frFR: 'Polestar : base de données des quêtes', koKR: 'Polestar 퀘스트 데이터베이스', ptBR: 'Polestar: banco de dados de missões', ruRU: 'Polestar: база заданий', zhCN: 'Polestar 任务数据库', zhTW: 'Polestar 任務資料庫' },
		notes: {
			deDE: 'Quest-, NPC-, Objekt- und Gegenstandsdaten für Polestars Questmarkierungen und Tooltips. Wird bei Bedarf geladen.',
			esES: 'Datos de misiones, PNJ y objetos para los marcadores de misión y las descripciones emergentes de Polestar. Se carga bajo demanda.',
			esMX: 'Datos de misiones, PNJ y objetos para los marcadores de misión y las descripciones emergentes de Polestar. Se carga bajo demanda.',
			frFR: 'Données des quêtes, PNJ et objets pour les marqueurs de quête et les infobulles de Polestar. Chargé à la demande.',
			koKR: 'Polestar 퀘스트 표시와 툴팁에 쓰는 퀘스트, NPC, 물체, 아이템 데이터. 필요할 때 불러옵니다.',
			ptBR: 'Dados de missões, PNJs, objetos e itens para os marcadores de missão e as dicas do Polestar. Carregado sob demanda.',
			ruRU: 'Данные заданий, NPC, объектов и предметов для меток заданий и подсказок Polestar. Загружается по требованию.',
			zhCN: 'Polestar 任务标记和鼠标提示所用的任务、NPC、物体和物品数据。按需加载。',
			zhTW: 'Polestar 任務標記與滑鼠提示所用的任務、NPC、物件與物品資料。按需載入。',
		},
	},
	Polestar_Recorder: {
		title: { deDE: 'Polestar Recorder', esES: 'Polestar Recorder', esMX: 'Polestar Recorder', frFR: 'Polestar : enregistreur', koKR: 'Polestar 기록기', ptBR: 'Polestar: gravador', ruRU: 'Polestar: запись', zhCN: 'Polestar 记录器', zhTW: 'Polestar 記錄器' },
		notes: {
			deDE: 'Zeichnet beim Spielen Quests, Wege und Weltdaten auf, um Polestar-Guides zu schreiben. /psrec',
			esES: 'Graba misiones, rutas y datos del mundo mientras juegas, para crear guías de Polestar. /psrec',
			esMX: 'Graba misiones, rutas y datos del mundo mientras juegas, para crear guías de Polestar. /psrec',
			frFR: 'Enregistre les quêtes, les trajets et les données du monde pendant que vous jouez, pour écrire des guides Polestar. /psrec',
			koKR: '플레이하는 동안 퀘스트, 경로, 월드 데이터를 기록해 Polestar 가이드 작성에 씁니다. /psrec',
			ptBR: 'Grava missões, rotas e dados do mundo enquanto você joga, para criar guias do Polestar. /psrec',
			ruRU: 'Записывает задания, маршруты и данные мира во время игры, для создания гайдов Polestar. /psrec',
			zhCN: '在游戏时记录任务、路线和世界数据，用于编写 Polestar 指南。/psrec',
			zhTW: '在遊戲時記錄任務、路線與世界資料，用於撰寫 Polestar 指南。/psrec',
		},
	},
	// The games to play on a flight (Maps/Arcade.lua): loaded the first time Play is pressed.
	Polestar_Arcade: {
		title: { deDE: 'Polestar Arcade', esES: 'Polestar: arcade', esMX: 'Polestar: arcade', frFR: 'Polestar : arcade', koKR: 'Polestar 아케이드', ptBR: 'Polestar: arcade', ruRU: 'Polestar: аркада', zhCN: 'Polestar 街机', zhTW: 'Polestar 街機' },
		notes: {
			deDE: 'Teil von Polestar: Spiele zum Spielen während eines Flugs. Wird geladen, wenn du auf Spielen klickst.',
			esES: 'Parte de Polestar: juegos para jugar durante un vuelo. Se carga cuando pulsas Jugar.',
			esMX: 'Parte de Polestar: juegos para jugar durante un vuelo. Se carga cuando pulsas Jugar.',
			frFR: 'Fait partie de Polestar : des jeux à jouer pendant un vol. Chargé quand vous cliquez sur Jouer.',
			koKR: 'Polestar의 일부: 비행 중에 즐기는 게임. 플레이를 누르면 불러옵니다.',
			ptBR: 'Parte do Polestar: jogos para jogar durante um voo. Carregado quando você clica em Jogar.',
			ruRU: 'Часть Polestar: игры, чтобы поиграть в полёте. Загружается, когда вы нажимаете «Играть».',
			zhCN: 'Polestar 的组成部分：飞行途中可玩的游戏。点击“开始游戏”时加载。',
			zhTW: 'Polestar 的一部分：飛行途中可玩的遊戲。點擊「開始遊戲」時載入。',
		},
	},
	// Polestar Diagnostics (a maintainer's addon): in the repository only, never in a release.
	Polestar_Diagnostics: {
		title: { deDE: 'Polestar: Diagnose', esES: 'Polestar: diagnóstico', esMX: 'Polestar: diagnóstico', frFR: 'Polestar : diagnostic', koKR: 'Polestar 진단', ptBR: 'Polestar: diagnóstico', ruRU: 'Polestar: диагностика', zhCN: 'Polestar 诊断', zhTW: 'Polestar 診斷' },
		notes: {
			deDE: 'Zeichnet während einer Spielsitzung Bildzeiten, CPU und Speicher jedes Addons, Garbage Collection und Spielereignisse auf, um die Ursache von Rucklern zu finden. /psdiag',
			esES: 'Registra durante una sesión de juego los tiempos de fotograma, la CPU y la memoria de cada addon, la recolección de basura y los eventos del juego, para encontrar la causa de los tirones. /psdiag',
			esMX: 'Registra durante una sesión de juego los tiempos de fotograma, la CPU y la memoria de cada addon, la recolección de basura y los eventos del juego, para encontrar la causa de los tirones. /psdiag',
			frFR: 'Enregistre pendant une session de jeu la durée des images, le processeur et la mémoire de chaque addon, le ramasse-miettes et les événements du jeu, pour trouver la cause des saccades. /psdiag',
			koKR: '플레이 세션 동안 프레임 시간, 애드온별 CPU와 메모리, 가비지 컬렉션, 게임 이벤트를 기록해 끊김의 원인을 찾습니다. /psdiag',
			ptBR: 'Grava durante uma sessão de jogo os tempos de quadro, a CPU e a memória de cada addon, a coleta de lixo e os eventos do jogo, para achar a causa dos travamentos. /psdiag',
			ruRU: 'Записывает за игровую сессию время кадров, процессор и память каждого аддона, сборку мусора и игровые события, чтобы найти причину подтормаживаний. /psdiag',
			zhCN: '在一次游戏过程中记录帧时间、每个插件的 CPU 和内存、垃圾回收和游戏事件，用于找出卡顿的原因。/psdiag',
			zhTW: '在一次遊戲過程中記錄影格時間、每個插件的 CPU 與記憶體、垃圾回收和遊戲事件，用於找出卡頓的原因。/psdiag',
		},
	},
	// The Skin API's example (docs/SKINS-API.md): in the repository only, never in a release.
	Polestar_Skin_Example: {
		title: { deDE: 'Polestar: Design-Beispiel', esES: 'Polestar: tema de ejemplo', esMX: 'Polestar: tema de ejemplo', frFR: "Polestar : habillage d'exemple", koKR: 'Polestar 스킨 예제', ptBR: 'Polestar: tema de exemplo', ruRU: 'Polestar: пример оформления', zhCN: 'Polestar 皮肤示例', zhTW: 'Polestar 皮膚範例' },
		notes: {
			deDE: 'Ein Beispiel-Design für Polestar (Moonlit) für Design-Autoren. Nicht Teil von Polestars Veröffentlichung.',
			esES: 'Un tema de ejemplo para Polestar (Moonlit), para autores de temas. No forma parte de la versión de Polestar.',
			esMX: 'Un tema de ejemplo para Polestar (Moonlit), para autores de temas. No forma parte de la versión de Polestar.',
			frFR: "Un habillage d'exemple pour Polestar (Moonlit), pour les auteurs d'habillages. Ne fait pas partie de la version publiée de Polestar.",
			koKR: '스킨 제작자를 위한 Polestar 예제 스킨(Moonlit). Polestar 배포판에는 포함되지 않습니다.',
			ptBR: 'Um tema de exemplo para o Polestar (Moonlit), para autores de temas. Não faz parte da versão do Polestar.',
			ruRU: 'Пример оформления для Polestar (Moonlit) для авторов оформлений. Не входит в выпуск Polestar.',
			zhCN: '供皮肤作者参考的 Polestar 示例皮肤（Moonlit）。不属于 Polestar 的发行版。',
			zhTW: '供皮膚作者參考的 Polestar 範例皮膚（Moonlit）。不屬於 Polestar 的發行版本。',
		},
	},
	Polestar_trTR: {
		title: { deDE: 'Polestar - Türkisch', esES: 'Polestar - turco', esMX: 'Polestar - turco', frFR: 'Polestar - turc', koKR: 'Polestar - 터키어', ptBR: 'Polestar - turco', ruRU: 'Polestar - турецкий', zhCN: 'Polestar - 土耳其语', zhTW: 'Polestar - 土耳其語' },
		notes: {
			deDE: 'Oberfläche und Guide-Texte für Polestar. Sprache: Türkisch. Es gibt keinen türkischen Client: wird mit Polestars Spracheinstellung gewählt, die Spielnamen bleiben die des Clients.',
			esES: 'Interfaz y textos de las guías de Polestar. Idioma: turco. No hay cliente en turco: se elige con el ajuste de idioma de Polestar y los nombres del juego siguen los del cliente.',
			esMX: 'Interfaz y textos de las guías de Polestar. Idioma: turco. No hay cliente en turco: se elige con el ajuste de idioma de Polestar y los nombres del juego siguen los del cliente.',
			frFR: 'Interface et textes des guides de Polestar. Langue : turc. Il n\'y a pas de client turc : se choisit avec le réglage de langue de Polestar, les noms du jeu restent ceux du client.',
			koKR: 'Polestar 인터페이스와 가이드 텍스트. 언어: 터키어. 터키어 클라이언트가 없으므로 Polestar의 언어 설정에서 선택하며, 게임 이름은 클라이언트의 이름을 따릅니다.',
			ptBR: 'Interface e textos dos guias do Polestar. Idioma: turco. Não há cliente em turco: escolhido na configuração de idioma do Polestar; os nomes do jogo continuam os do cliente.',
			ruRU: 'Интерфейс и тексты гайдов Polestar. Язык: турецкий. Турецкого клиента нет: выбирается в настройке языка Polestar, названия из игры остаются как в клиенте.',
			zhCN: 'Polestar 的界面和指南文本。语言：土耳其语。没有土耳其语客户端：在 Polestar 的语言设置中选择，游戏名称保持客户端的名称。',
			zhTW: 'Polestar 的介面與指南文字。語言：土耳其語。沒有土耳其語用戶端：在 Polestar 的語言設定中選擇，遊戲名稱保持用戶端的名稱。',
		},
	},
};

// The per-language folders: { title, notes } templates, %1 the locale code,
// %2 the folder's language in this language.
const LANGUAGE_PREFIX = 'Polestar_';
const PER_LANGUAGE = {
	[LANGUAGE_PREFIX]: {
		deDE: ['Polestar - %2', 'Guide-Texte und Spielnamen für Polestar (Quests, NPCs, Objekte, Gegenstände, Instanzen und mehr). Sprache: %2. Wird bei Bedarf geladen, nur in einem Client dieser Sprache.'],
		esES: ['Polestar - %2', 'Textos de las guías y nombres del juego para Polestar (misiones, PNJ, objetos, instancias y más). Idioma: %2. Se carga bajo demanda solo en un cliente en ese idioma.'],
		esMX: ['Polestar - %2', 'Textos de las guías y nombres del juego para Polestar (misiones, PNJ, objetos, instancias y más). Idioma: %2. Se carga bajo demanda solo en un cliente en ese idioma.'],
		frFR: ['Polestar - %2', 'Textes des guides et noms du jeu pour Polestar (quêtes, PNJ, objets, instances et plus). Langue : %2. Chargé à la demande, uniquement sur un client dans cette langue.'],
		koKR: ['Polestar - %2', 'Polestar 가이드 텍스트와 게임 이름(퀘스트, NPC, 물체, 아이템, 인스턴스 등). 언어: %2. 해당 언어 클라이언트에서만 필요할 때 불러옵니다.'],
		ptBR: ['Polestar - %2', 'Textos dos guias e nomes do jogo para o Polestar (missões, PNJs, objetos, itens, instâncias e mais). Idioma: %2. Carregado sob demanda, só em um cliente nesse idioma.'],
		ruRU: ['Polestar - %2', 'Тексты гайдов и названия из игры для Polestar (задания, NPC, объекты, предметы, подземелья и другое). Язык: %2. Загружается по требованию, только в клиенте на этом языке.'],
		zhCN: ['Polestar - %2', 'Polestar 的指南文本和游戏名称（任务、NPC、物体、物品、副本等）。语言：%2。仅在该语言的客户端中按需加载。'],
		zhTW: ['Polestar - %2', 'Polestar 的指南文字與遊戲名稱（任務、NPC、物件、物品、副本等）。語言：%2。僅在該語言的用戶端中按需載入。'],
	},
};

// Each language's name in each language, as it reads after "Language:".
const LANGUAGE_NAMES = {
	deDE: { deDE: 'Deutsch', esES: 'Spanisch (Spanien)', esMX: 'Spanisch (Lateinamerika)', frFR: 'Französisch', koKR: 'Koreanisch', ptBR: 'Portugiesisch (Brasilien)', ruRU: 'Russisch', zhCN: 'Chinesisch (vereinfacht)', zhTW: 'Chinesisch (traditionell)' },
	esES: { deDE: 'alemán', esES: 'español (España)', esMX: 'español (Latinoamérica)', frFR: 'francés', koKR: 'coreano', ptBR: 'portugués (Brasil)', ruRU: 'ruso', zhCN: 'chino (simplificado)', zhTW: 'chino (tradicional)' },
	esMX: { deDE: 'alemán', esES: 'español (España)', esMX: 'español (Latinoamérica)', frFR: 'francés', koKR: 'coreano', ptBR: 'portugués (Brasil)', ruRU: 'ruso', zhCN: 'chino (simplificado)', zhTW: 'chino (tradicional)' },
	frFR: { deDE: 'allemand', esES: 'espagnol (Espagne)', esMX: 'espagnol (Amérique latine)', frFR: 'français', koKR: 'coréen', ptBR: 'portugais (Brésil)', ruRU: 'russe', zhCN: 'chinois (simplifié)', zhTW: 'chinois (traditionnel)' },
	koKR: { deDE: '독일어', esES: '스페인어(스페인)', esMX: '스페인어(중남미)', frFR: '프랑스어', koKR: '한국어', ptBR: '포르투갈어(브라질)', ruRU: '러시아어', zhCN: '중국어(간체)', zhTW: '중국어(번체)' },
	ptBR: { deDE: 'alemão', esES: 'espanhol (Espanha)', esMX: 'espanhol (América Latina)', frFR: 'francês', koKR: 'coreano', ptBR: 'português (Brasil)', ruRU: 'russo', zhCN: 'chinês (simplificado)', zhTW: 'chinês (tradicional)' },
	ruRU: { deDE: 'немецкий', esES: 'испанский (Испания)', esMX: 'испанский (Латинская Америка)', frFR: 'французский', koKR: 'корейский', ptBR: 'португальский (Бразилия)', ruRU: 'русский', zhCN: 'китайский (упрощенный)', zhTW: 'китайский (традиционный)' },
	zhCN: { deDE: '德语', esES: '西班牙语（西班牙）', esMX: '西班牙语（拉丁美洲）', frFR: '法语', koKR: '韩语', ptBR: '葡萄牙语（巴西）', ruRU: '俄语', zhCN: '简体中文', zhTW: '繁体中文' },
	zhTW: { deDE: '德語', esES: '西班牙語（西班牙）', esMX: '西班牙語（拉丁美洲）', frFR: '法語', koKR: '韓語', ptBR: '葡萄牙語（巴西）', ruRU: '俄語', zhCN: '簡體中文', zhTW: '繁體中文' },
};

// Our pack's race parts (Polestar_Guides_<race file>: a race's class chains
// and the baked legs of the guides it may follow): { title, notes } templates,
// %2 the race in this language (the addon's own Locales/ names).
const RACE_PART_PREFIX = 'Polestar_Guides_';
const PER_RACE = {
	deDE: ['Polestar Guides (%2)', 'Leveling-Guides von Polestar und ihre Laufwege für Charaktere der Rasse %2. Wird bei Bedarf geladen.'],
	esES: ['Polestar: guías (%2)', 'Guías de subida de nivel de Polestar y sus rutas a pie para personajes de la raza %2. Se carga bajo demanda.'],
	esMX: ['Polestar: guías (%2)', 'Guías de subida de nivel de Polestar y sus rutas a pie para personajes de la raza %2. Se carga bajo demanda.'],
	frFR: ['Polestar : guides (%2)', 'Guides de montée en niveau de Polestar et leurs trajets à pied pour les personnages de la race %2. Chargé à la demande.'],
	koKR: ['Polestar 가이드 (%2)', '%2 캐릭터를 위한 Polestar 레벨업 가이드와 도보 경로. 필요할 때 불러옵니다.'],
	ptBR: ['Polestar: guias (%2)', 'Guias de evolução do Polestar e suas rotas a pé para personagens da raça %2. Carregado sob demanda.'],
	ruRU: ['Polestar: гайды (%2)', 'Гайды Polestar по прокачке и их пешие маршруты для персонажей расы «%2». Загружается по требованию.'],
	zhCN: ['Polestar 指南（%2）', 'Polestar 为%2角色提供的练级指南及其步行路线。按需加载。'],
	zhTW: ['Polestar 指南（%2）', 'Polestar 為%2角色提供的升級指南及其步行路線。按需載入。'],
};
// Each race (by race file) in each language, as addon/Polestar/Locales/ has it.
const RACE_NAMES = {
	deDE: { Human: 'Mensch', Orc: 'Orc', Dwarf: 'Zwerg', NightElf: 'Nachtelf', Scourge: 'Untoter', Tauren: 'Tauren', Gnome: 'Gnom', Troll: 'Troll', Skyborne: 'Himmelsgeborene' },
	esES: { Human: 'Humano', Orc: 'Orco', Dwarf: 'Enano', NightElf: 'Elfo de la noche', Scourge: 'No-muerto', Tauren: 'Tauren', Gnome: 'Gnomo', Troll: 'Trol', Skyborne: 'Cielonato' },
	esMX: { Human: 'Humano', Orc: 'Orco', Dwarf: 'Enano', NightElf: 'Elfo de la noche', Scourge: 'No-muerto', Tauren: 'Tauren', Gnome: 'Gnomo', Troll: 'Trol', Skyborne: 'Cielonato' },
	frFR: { Human: 'Humain', Orc: 'Orc', Dwarf: 'Nain', NightElf: 'Elfe de la nuit', Scourge: 'Mort-vivant', Tauren: 'Tauren', Gnome: 'Gnome', Troll: 'Troll', Skyborne: 'Éolide' },
	koKR: { Human: '인간', Orc: '오크', Dwarf: '드워프', NightElf: '나이트 엘프', Scourge: '언데드', Tauren: '타우렌', Gnome: '노움', Troll: '트롤', Skyborne: '스카이본' },
	ptBR: { Human: 'Humano', Orc: 'Orc', Dwarf: 'Anão', NightElf: 'Elfo Noturno', Scourge: 'Morto-vivo', Tauren: 'Tauren', Gnome: 'Gnomo', Troll: 'Troll', Skyborne: 'Celonato' },
	ruRU: { Human: 'Человек', Orc: 'Орк', Dwarf: 'Дворф', NightElf: 'Ночной эльф', Scourge: 'Нежить', Tauren: 'Таурен', Gnome: 'Гном', Troll: 'Тролль', Skyborne: 'Небеснорожденный' },
	zhCN: { Human: '人类', Orc: '兽人', Dwarf: '矮人', NightElf: '暗夜精灵', Scourge: '亡灵', Tauren: '牛头人', Gnome: '侏儒', Troll: '巨魔', Skyborne: '天裔' },
	zhTW: { Human: '人類', Orc: '獸人', Dwarf: '矮人', NightElf: '夜精靈', Scourge: '不死族', Tauren: '牛頭人', Gnome: '地精', Troll: '食人妖', Skyborne: '天裔精靈' },
};

// addon -> { [locale]: { title, notes } }
function tocText(addon) {
	const fixed = TEXT[addon];
	if (fixed) return Object.fromEntries(LOCALE_CODES.map((l) => [l, { title: fixed.title[l], notes: fixed.notes[l] }]));
	const race = addon.startsWith(RACE_PART_PREFIX) ? addon.slice(RACE_PART_PREFIX.length) : null;
	if (race && RACE_NAMES.deDE[race]) {
		const fill = (s, l) => s.replace('%2', RACE_NAMES[l][race]);
		return Object.fromEntries(LOCALE_CODES.map((l) => [l, { title: fill(PER_RACE[l][0], l), notes: fill(PER_RACE[l][1], l) }]));
	}
	for (const [prefix, templates] of Object.entries(PER_LANGUAGE)) {
		if (!addon.startsWith(prefix)) continue;
		const pack = addon.slice(prefix.length);
		if (!LOCALE_CODES.includes(pack)) break;
		const fill = (s, l) => s.replace('%1', pack).replace('%2', LANGUAGE_NAMES[l][pack]);
		return Object.fromEntries(LOCALE_CODES.map((l) => [l, { title: fill(templates[l][0], l), notes: fill(templates[l][1], l) }]));
	}
	throw new Error(`no AddOns-list translations for ${addon} (tools/lib/i18n/toc.js)`);
}

function tocLines(addon) {
	const text = tocText(addon);
	const out = [];
	for (const l of LOCALE_CODES) out.push(`## Title-${l}: ${text[l].title}`, `## Notes-${l}: ${text[l].notes}`);
	return out;
}

const languageAddon = (locale) => `${LANGUAGE_PREFIX}${locale}`;
const retiredLanguageAddons = (locale) => [`Polestar_Guides_${locale}`, `Polestar_Names_${locale}`];
// The language folder's files, in load order: every writer of the folder lists both.
const LANGUAGE_FILES = ['Names.lua', 'Texts.lua'];

function languageToc(locale, iface, version) {
	const language = LOCALES[locale].language;
	return `${[
		`## Interface: ${iface}`,
		`## Title: Polestar - ${language}`,
		`## Notes: Guide texts and the game's names (quests, NPCs, objects, items, instances and more) in ${language} for Polestar. Loaded on demand on a ${language} client.`,
		...tocLines(languageAddon(locale)),
		'## Author: Polestar',
		`## Version: ${version}`,
		'## Category: Polestar',
		'## Group: Polestar',
		'## LoadOnDemand: 1',
		'## Dependencies: Polestar',
		'## X-Polestar-Texts: guides',
		`## X-Polestar-Locale: ${locale}`,
		'## X-License: GPL-3.0-only',
		`# ${GENERATED_MARKER} (Texts.lua) and \`forge data names\` (Names.lua). Do not edit: rebuild with those commands.`,
		'',
		...LANGUAGE_FILES,
	].join('\n')}\n`;
}

module.exports = { tocText, tocLines, languageAddon, languageToc, retiredLanguageAddons, LANGUAGE_PREFIX, LANGUAGE_FILES, TOC_ADDONS: Object.keys(TEXT) };
