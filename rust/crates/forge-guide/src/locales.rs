//! Port of tools/lib/i18n/locales.js.
//!
//! The languages of Polestar's interface (docs/TRANSLATING.md): the client
//! locales WoW: Forever ships besides English, and Turkish, which has no game
//! client (`client: false`: chosen with Polestar's Language setting; no
//! names, subzones or AddOns-list texts of its own, the game's names stay the
//! client's). Each has one file, Interface.lua in its language folder
//! addon/Polestar_<locale>, which Core/Locale.lua loads on a client in that
//! language or when the Language setting picks it. `status`: "reviewed" when a native speaker wrote or checked it
//! (tooling never fills or rewrites its translations; `i18n sync` only adds
//! the new keys commented out), "ai" when a machine made it (Options' About
//! says so on that client: ns.AI_LOCALES in Core/Init.lua, kept equal to this
//! list by the forge-i18n test the_lua_list_of_ai_made_locales_is_locales_rs). enUS and enGB read the English keys. Adapted
//! from Ding! by Yendi (@moust4ki), GPL-3.0:
//! https://github.com/moust4ki/DingGuideWoWForever

pub struct Locale {
	pub code: &'static str,
	pub language: &'static str,
	pub status: &'static str,
	pub translators: &'static [&'static str],
	/// A game client exists in this language (its names come from the client's tables).
	pub client: bool,
}

/// LOCALES, in its key order.
pub static LOCALES: [Locale; 10] = [
	Locale { code: "deDE", language: "German", status: "reviewed", translators: &["Cortexyn"], client: true },
	Locale { code: "esES", language: "Spanish (Spain)", status: "reviewed", translators: &["julen92"], client: true },
	Locale { code: "esMX", language: "Spanish (Latin America)", status: "reviewed", translators: &["CDVolvik"], client: true },
	Locale { code: "frFR", language: "French", status: "reviewed", translators: &["Yendi"], client: true },
	Locale { code: "koKR", language: "Korean", status: "ai", translators: &[], client: true },
	Locale { code: "ptBR", language: "Portuguese (Brazil)", status: "reviewed", translators: &["2xandrade"], client: true },
	Locale { code: "ruRU", language: "Russian", status: "ai", translators: &[], client: true },
	Locale { code: "trTR", language: "Turkish", status: "ai", translators: &["mesutaltuncu", "FurkanZhlp"], client: false },
	Locale { code: "zhCN", language: "Chinese (simplified)", status: "ai", translators: &["山猫"], client: true },
	Locale { code: "zhTW", language: "Chinese (traditional)", status: "ai", translators: &[], client: true },
];

/// Every interface language: what `forge i18n` and `forge guide compile` (Texts.lua) cover.
pub const LOCALE_CODES: [&str; 10] = ["deDE", "esES", "esMX", "frFR", "koKR", "ptBR", "ruRU", "trTR", "zhCN", "zhTW"];

/// The languages a game client exists in: the game's names and subzones (`forge data names`, `subzones`)
/// and the AddOns-list texts (`## Title-<locale>`), which only a client in that language shows.
pub const CLIENT_LOCALE_CODES: [&str; 9] = ["deDE", "esES", "esMX", "frFR", "koKR", "ptBR", "ruRU", "zhCN", "zhTW"];

/// `LOCALES[code]`.
pub fn locale(code: &str) -> Option<&'static Locale> {
	LOCALES.iter().find(|l| l.code == code)
}

pub fn check_locale(locale_code: &str) -> Result<&str, String> {
	if locale(locale_code).is_none() {
		return Err(format!("unknown locale \"{locale_code}\": one of {}", LOCALE_CODES.join(", ")));
	}
	Ok(locale_code)
}

/// `LOCALES[code].language` (panics on an unknown code, where the JS would throw).
pub fn language(code: &str) -> String {
	locale(code).unwrap_or_else(|| panic!("unknown locale \"{code}\"")).language.to_string()
}
