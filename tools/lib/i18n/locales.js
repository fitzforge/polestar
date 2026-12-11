'use strict';
// The languages of Polestar's interface (docs/TRANSLATING.md): the client
// locales WoW: Forever ships besides English, and Turkish, which has no game
// client (`client: false`: chosen with the Language setting; no names or
// AddOns-list texts of its own; forge-guide's CLIENT_LOCALE_CODES). Each has one file,
// addon/Polestar/Locales/<locale>.lua, loaded by Core/Core.xml once it
// exists. `status`: "reviewed" when a native speaker wrote or checked it
// (tooling never fills or rewrites its translations; `i18n sync` only adds
// the new keys commented out), "ai" when a machine made it (Options' About
// says so on that client: ns.AI_LOCALES in Core/Init.lua, kept equal to this
// list by rust/crates/forge-i18n's tests; forge-guide's locales.rs is the
// same table). enUS and enGB read the English keys. Adapted
// from Ding! by Yendi (@moust4ki), GPL-3.0:
// https://github.com/moust4ki/DingGuideWoWForever

const LOCALES = {
	deDE: { language: 'German', status: 'reviewed', translators: ['Cortexyn'] },
	esES: { language: 'Spanish (Spain)', status: 'reviewed', translators: ['julen92'] },
	esMX: { language: 'Spanish (Latin America)', status: 'reviewed', translators: ['CDVolvik'] },
	frFR: { language: 'French', status: 'reviewed', translators: ['Yendi'] },
	koKR: { language: 'Korean', status: 'ai', translators: [] },
	ptBR: { language: 'Portuguese (Brazil)', status: 'reviewed', translators: ['2xandrade'] },
	ruRU: { language: 'Russian', status: 'ai', translators: [] },
	trTR: { language: 'Turkish', status: 'ai', translators: ['mesutaltuncu', 'FurkanZhlp'], client: false },
	zhCN: { language: 'Chinese (simplified)', status: 'ai', translators: ['山猫'] },
	zhTW: { language: 'Chinese (traditional)', status: 'ai', translators: [] },
};

const LOCALE_CODES = Object.keys(LOCALES);
// The languages a game client exists in (AddOns-list texts, the game's names).
const CLIENT_LOCALE_CODES = LOCALE_CODES.filter((l) => LOCALES[l].client !== false);

function checkLocale(locale) {
	if (!LOCALES[locale]) throw new Error(`unknown locale "${locale}": one of ${LOCALE_CODES.join(', ')}`);
	return locale;
}

module.exports = { LOCALES, LOCALE_CODES, CLIENT_LOCALE_CODES, checkLocale };
