'use strict';
// A profession guide's tip is one short line of why or a heads-up, never an order (docs/forge/professions.md,
// "Tips"): a sentence that opens with an action ("Loot each beast, then skin it.", "Use his Triage Bandages")
// belongs in a step or a goal. A spell's name opening a sentence (Pick Lock, Smelt Bronze) is no order.
const INSTRUCTION = /(?:^|[.:;!?]\s+)(?:loot|use|cast|skin|kill|craft|mine|gather|pick(?! lock)|right-click|click|equip|place|put|sit|wait|make|get|bring|hand in|take|stay|walk|fly|hearth|turn|read|find|look|follow|avoid|don't|do not|try|check|save|sell|collect|farm|grind|fill|stand|return|skip|ask|speak|accept|complete|run|remember|watch|move|stop)\b/i;
// A tip fits one line of the guide window at its default width (340 px): the window folds a longer one mid-word.
const TIP_MAX = 55;

module.exports = { INSTRUCTION, TIP_MAX };
