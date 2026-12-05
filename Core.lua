local ADDON_NAME, CG = ...

local _, PLAYER_CLASS = UnitClass("player")
local IS_RU = (GetLocale() == "ruRU")

local L = IS_RU and {
    SUBTITLE      = "Роль и целевая планка (- / +)",
    TITLE_SUFFIX  = "Трекер капов",
    THEME_TT      = "Нажми, чтобы переключить стиль окна",
    THEME_GOLD    = "Золото",
    THEME_SLATE   = "Графит",
    THEME_DARK    = "Уголь",
    THEME_EMERALD = "Изумруд",
    CAP_OVER      = "|cff33ff66КАП (+%.1f%s)|r",
    CAP_DONE      = "|cff33ff66КАП СОБРАН|r",
    CAP_NEAR      = "|cffffd100Еще %.1f%s|r",
    CAP_NEED      = "|cffff5555Нужно %.1f%s|r",
    CLOSES_CAP    = " |cff00ff96[ЗАКРЫВАЕТ КАП!]|r",
    BREAKS_CAP    = " |cffff3333[СОРВЁТ КАП: %.0f/%.0f!]|r",
    FEEDBACK_URL  = "Фидбек: boosty.to/good_day_wow",
    BTN_SAVE      = "Сохранить",
    BTN_LOAD      = "Мой пресет",
    BTN_RESET     = "По умолч.",
    BTN_AUTO      = "Авто-спек",
    BTN_SCALE     = "Масштаб %d%%",
    SCALE_TT      = "Масштаб окна: ЛКМ — крупнее, ПКМ — мельче (90–130%)",
    RATING_NEED   = "нужно ещё +%d рейт.",
    RATING_OVER   = "перекап +%d рейт.",
    MSG_AUTO_OK   = "|cff00ff96CapGuard:|r специализация определена: «%s» — планки подставлены автоматически.",
    MSG_AUTO_FAIL = "|cffffd100CapGuard:|r не удалось определить специализацию по талантам — выбери вкладку вручную.",
    MSG_SAVED     = "|cff00ff96CapGuard:|r настройки для спека «%s» сохранены в «Мой пресет».",
    MSG_LOADED_PR = "|cff00ff96CapGuard:|r загружен сохранённый пресет для «%s».",
    MSG_NO_PRESET = "|cffffd100CapGuard:|r для спека «%s» ещё нет сохранённого пресета.",
    MSG_RESET     = "|cff00ff96CapGuard:|r планки для «%s» сброшены по умолчанию (Forever 1.60).",
    MSG_HIDDEN    = "|cff00ff96CapGuard:|r панель скрыта (вернуть: /cg).",
    MSG_SHOWN     = "|cff00ff96CapGuard:|r панель включена.",
    MSG_LOADED    = "|cff00ff96CapGuard v2.0 загружен.|r Открой окно персонажа (C) или введи /cg",
    BTN_REPORT    = "Отчёт",
    REPORT_TT     = "Сводка по капам: клик — в чат, Shift+клик — в рейд или группу",
    REPORT_TITLE  = "|cff00ff96CapGuard:|r сводка по капам: «%s» — закрыто %d из %d",
    REPORT_LINE   = "  %s: %s / %s — %s",
    REPORT_OK     = "|cff33ff66кап собран|r",
    REPORT_NEED   = "|cffffd100ещё +%d рейт.|r",
    REPORT_NEED_RAW   = "|cffffd100ещё +%.1f%s|r",
    REPORT_CHAT_TITLE = "CapGuard: %s %d/%d",
    REPORT_CHAT_LINE  = "%s %s/%s %s",
    REPORT_CHAT_OK    = "кап собран",
    REPORT_CHAT_NEED  = "нужно +%d рейт.",
    REPORT_CHAT_NEED_RAW = "нужно +%.1f%s",
    MSG_REPORT_RAID  = "|cff00ff96CapGuard:|r сводка отправлена в рейд-чат.",
    MSG_REPORT_PARTY = "|cff00ff96CapGuard:|r сводка отправлена в чат группы.",
    MSG_REPORT_SOLO  = "|cffffd100CapGuard:|r ты не в группе — сводка выведена только локально.",
    ROW_TT_TITLE  = "|cff00ff96CapGuard:|r детали капа",
    ROW_TT_DONE   = "|cff33ff66Кап собран|r",
    ROW_TT_NEED_RATING = "Нужно ещё: |cffff5555+%d рейт.|r",
    ROW_TT_NEED   = "Нужно ещё: |cffff5555%.1f%s|r",
    BAG_TITLE     = "|cff9d9d9dПодходящее в сумках:|r",
    BAG_HINT      = "%s |cff00ff96(+%d %s)|r",
    BAG_NONE      = "|cff9d9d9dв сумках нет подходящего предмета|r",
    BAG_STAT_HIT  = "к меткости",
    BAG_STAT_SPELL_HIT = "к меткости закл.",
    BAG_STAT_CRIT = "к криту",
    BAG_STAT_SPELL_CRIT = "к криту закл.",
    BAG_STAT_DODGE = "к уклонению",
    BAG_STAT_AVOID = "укл./пар./блок",
    BAG_STAT_DEFENSE = "к защите",
    BAG_STAT_HEALING = "к лечению",
    SLOT_RING1    = "Кольцо 1",
    SLOT_RING2    = "Кольцо 2",
    SLOT_TRINKET1 = "Аксессуар 1",
    SLOT_TRINKET2 = "Аксессуар 2",
    SLOT_MAINHAND = "Правая рука",
    SLOT_OFFHAND  = "Левая рука",
    PAIR_NOTE     = "|cff9d9d9dсравнение со слотом: %s|r",
} or {
    SUBTITLE      = "Role & target threshold (- / +)",
    TITLE_SUFFIX  = "Cap Tracker",
    THEME_TT      = "Click to switch window theme",
    THEME_GOLD    = "Gold",
    THEME_SLATE   = "Slate",
    THEME_DARK    = "Dark",
    THEME_EMERALD = "Emerald",
    CAP_OVER      = "|cff33ff66CAP (+%.1f%s)|r",
    CAP_DONE      = "|cff33ff66CAP REACHED|r",
    CAP_NEAR      = "|cffffd100Need %.1f%s|r",
    CAP_NEED      = "|cffff5555Need %.1f%s|r",
    CLOSES_CAP    = " |cff00ff96[REACHES CAP!]|r",
    BREAKS_CAP    = " |cffff3333[BREAKS CAP: %.0f/%.0f!]|r",
    FEEDBACK_URL  = "Feedback: boosty.to/good_day_wow",
    BTN_SAVE      = "Save",
    BTN_LOAD      = "My Preset",
    BTN_RESET     = "Default",
    BTN_AUTO      = "Auto Spec",
    BTN_SCALE     = "Scale %d%%",
    SCALE_TT      = "Window scale: left click to enlarge, right click to shrink (90-130%)",
    RATING_NEED   = "need +%d more rating",
    RATING_OVER   = "overcap +%d rating",
    MSG_AUTO_OK   = "|cff00ff96CapGuard:|r specialization detected: [%s] — thresholds applied automatically.",
    MSG_AUTO_FAIL = "|cffffd100CapGuard:|r could not detect specialization from talents — pick a tab manually.",
    MSG_SAVED     = "|cff00ff96CapGuard:|r thresholds for [%s] saved to My Preset.",
    MSG_LOADED_PR = "|cff00ff96CapGuard:|r loaded saved preset for [%s].",
    MSG_NO_PRESET = "|cffffd100CapGuard:|r no saved preset found for [%s] yet.",
    MSG_RESET     = "|cff00ff96CapGuard:|r thresholds for [%s] reset to defaults (Forever 1.60).",
    MSG_HIDDEN    = "|cff00ff96CapGuard:|r panel hidden (restore: /cg).",
    MSG_SHOWN     = "|cff00ff96CapGuard:|r panel enabled.",
    MSG_LOADED    = "|cff00ff96CapGuard v2.0 loaded.|r Open Character Frame (C) or type /cg",
    BTN_REPORT    = "Report",
    REPORT_TT     = "Cap summary: click to print locally, Shift+click to send to raid or party",
    REPORT_TITLE  = "|cff00ff96CapGuard:|r cap summary: [%s] — %d of %d reached",
    REPORT_LINE   = "  %s: %s / %s — %s",
    REPORT_OK     = "|cff33ff66cap reached|r",
    REPORT_NEED   = "|cffffd100need +%d rating|r",
    REPORT_NEED_RAW   = "|cffffd100need +%.1f%s|r",
    REPORT_CHAT_TITLE = "CapGuard: %s %d/%d",
    REPORT_CHAT_LINE  = "%s %s/%s %s",
    REPORT_CHAT_OK    = "capped",
    REPORT_CHAT_NEED  = "need +%d rating",
    REPORT_CHAT_NEED_RAW = "need +%.1f%s",
    MSG_REPORT_RAID  = "|cff00ff96CapGuard:|r summary sent to raid chat.",
    MSG_REPORT_PARTY = "|cff00ff96CapGuard:|r summary sent to party chat.",
    MSG_REPORT_SOLO  = "|cffffd100CapGuard:|r you are not in a group — summary printed locally.",
    ROW_TT_TITLE  = "|cff00ff96CapGuard:|r cap details",
    ROW_TT_DONE   = "|cff33ff66Cap reached|r",
    ROW_TT_NEED_RATING = "Still need: |cffff5555+%d rating|r",
    ROW_TT_NEED   = "Still need: |cffff5555%.1f%s|r",
    BAG_TITLE     = "|cff9d9d9dUseful in bags:|r",
    BAG_HINT      = "%s |cff00ff96(+%d %s)|r",
    BAG_NONE      = "|cff9d9d9dno suitable item in bags|r",
    BAG_STAT_HIT  = "to hit",
    BAG_STAT_SPELL_HIT = "to spell hit",
    BAG_STAT_CRIT = "to crit",
    BAG_STAT_SPELL_CRIT = "to spell crit",
    BAG_STAT_DODGE = "to dodge",
    BAG_STAT_AVOID = "dodge/parry/block",
    BAG_STAT_DEFENSE = "to defense",
    BAG_STAT_HEALING = "to healing",
    SLOT_RING1    = "Ring 1",
    SLOT_RING2    = "Ring 2",
    SLOT_TRINKET1 = "Trinket 1",
    SLOT_TRINKET2 = "Trinket 2",
    SLOT_MAINHAND = "Main Hand",
    SLOT_OFFHAND  = "Off Hand",
    PAIR_NOTE     = "|cff9d9d9dcompared to: %s|r",
}

local THEMES = {
    gold = {
        label      = L.THEME_GOLD,
        mainBg     = { 0.07, 0.07, 0.09, 0.96 },
        mainBorder = { 0.72, 0.58, 0.25, 1.0 },
        headerBg   = { 0.16, 0.13, 0.08, 0.95 },
        subText    = { 0.85, 0.78, 0.60 },
        cardBg     = { 0.12, 0.12, 0.15, 0.95 },
        cardBorder = { 0.28, 0.28, 0.33, 0.90 },
        tabIdleBg  = { 0.13, 0.13, 0.16, 0.95 },
        tabIdleBrd = { 0.35, 0.35, 0.40, 0.90 },
        tabActBg   = { 0.30, 0.22, 0.09, 1.0 },
        tabActBrd  = { 0.95, 0.78, 0.30, 1.0 },
        tabActTxt  = { 1.00, 0.92, 0.55 },
        rowHoverBg = { 0.24, 0.22, 0.16, 1.0 },
        accent     = { 0.72, 0.58, 0.25, 1.0 },
    },
    slate = {
        label      = L.THEME_SLATE,
        mainBg     = { 0.06, 0.08, 0.11, 0.97 },
        mainBorder = { 0.14, 0.56, 0.68, 1.0 },
        headerBg   = { 0.09, 0.13, 0.18, 0.96 },
        subText    = { 0.62, 0.82, 0.90 },
        cardBg     = { 0.09, 0.12, 0.17, 0.95 },
        cardBorder = { 0.18, 0.26, 0.35, 0.95 },
        tabIdleBg  = { 0.09, 0.12, 0.16, 0.95 },
        tabIdleBrd = { 0.20, 0.29, 0.38, 0.90 },
        tabActBg   = { 0.07, 0.34, 0.43, 1.0 },
        tabActBrd  = { 0.20, 0.78, 0.92, 1.0 },
        tabActTxt  = { 0.75, 0.96, 1.00 },
        rowHoverBg = { 0.12, 0.22, 0.29, 1.0 },
        accent     = { 0.16, 0.68, 0.82, 1.0 },
    },
    dark = {
        label      = L.THEME_DARK,
        mainBg     = { 0.05, 0.05, 0.06, 0.97 },
        mainBorder = { 0.36, 0.36, 0.40, 1.0 },
        headerBg   = { 0.10, 0.10, 0.11, 0.96 },
        subText    = { 0.72, 0.72, 0.76 },
        cardBg     = { 0.09, 0.09, 0.10, 0.95 },
        cardBorder = { 0.24, 0.24, 0.27, 0.90 },
        tabIdleBg  = { 0.10, 0.10, 0.11, 0.95 },
        tabIdleBrd = { 0.26, 0.26, 0.29, 0.90 },
        tabActBg   = { 0.20, 0.20, 0.23, 1.0 },
        tabActBrd  = { 0.62, 0.62, 0.68, 1.0 },
        tabActTxt  = { 1.00, 1.00, 1.00 },
        rowHoverBg = { 0.17, 0.17, 0.19, 1.0 },
        accent     = { 0.55, 0.55, 0.60, 1.0 },
    },
    emerald = {
        label      = L.THEME_EMERALD,
        mainBg     = { 0.05, 0.09, 0.07, 0.97 },
        mainBorder = { 0.20, 0.68, 0.45, 1.0 },
        headerBg   = { 0.08, 0.15, 0.11, 0.96 },
        subText    = { 0.64, 0.88, 0.74 },
        cardBg     = { 0.08, 0.13, 0.10, 0.95 },
        cardBorder = { 0.18, 0.34, 0.25, 0.95 },
        tabIdleBg  = { 0.08, 0.13, 0.10, 0.95 },
        tabIdleBrd = { 0.19, 0.36, 0.26, 0.90 },
        tabActBg   = { 0.10, 0.36, 0.23, 1.0 },
        tabActBrd  = { 0.28, 0.85, 0.56, 1.0 },
        tabActTxt  = { 0.80, 1.00, 0.88 },
        rowHoverBg = { 0.12, 0.24, 0.17, 1.0 },
        accent     = { 0.22, 0.76, 0.48, 1.0 },
    },
}
local THEME_ORDER = { "gold", "slate", "dark", "emerald" }

local function GetCurrentTheme()
    local key = (CapGuardCharDB and CapGuardCharDB.theme) or "gold"
    return THEMES[key] or THEMES.gold
end

local T = IS_RU and {
    WAR_PROT = "Защита", WAR_FURY = "Неистовство", WAR_ARMS = "Оружие",
    ROG_COMBAT = "Бой", ROG_ASSA = "Ликвидация", ROG_SUB = "Скрытность",
    HUN_MM = "Стрельба", HUN_BM = "Пов. зверей", HUN_SURV = "Выживание",
    MAG_FROST = "Лёд", MAG_FIRE = "Огонь", MAG_ARCANE = "Тайная",
    WLK_DESTRO = "Разрушение", WLK_AFFLI = "Колдовство", WLK_DEMO = "Демонол.",
    PRI_HOLY = "Свет", PRI_DISC = "Послуш.", PRI_SHADOW = "Тьма (ШП)",
    PAL_HOLY = "Свет", PAL_PROT = "Защита", PAL_RET = "Воздаяние",
    SHA_RESTO = "Исцеление", SHA_ELEM = "Стихии", SHA_ENH = "Совершен.",
    DRU_BEAR = "Медведь", DRU_CAT = "Кот", DRU_RESTO = "Исцеление", DRU_BAL = "Баланс",

    STAT_DEFENSE = "Защита (Антикрит)", STAT_DEF_SHORT = "Защита",
    STAT_HIT_BASE = "Меткость (навык 300)",
    STAT_HIT_TAL = "Меткость (с талантом)",
    STAT_HIT = "Меткость",
    STAT_RANGED_HIT = "Меткость (Дальн.)", STAT_SPELL_HIT = "Меткость закл.",
    STAT_SPELL_HIT_TAL = "Меткость закл. (Тал.)", STAT_AVOID = "Укл+Пар+Блок",
    STAT_CRIT_AGGRO = "Крит (Агро)", STAT_CRIT = "Шанс крита",
    STAT_RANGED_CRIT = "Крит (Дальн.)", STAT_SPELL_CRIT = "Крит закл.",
    STAT_HEALING = "Бонус лечения", STAT_DODGE = "Уклонение",
} or {
    WAR_PROT = "Protection", WAR_FURY = "Fury", WAR_ARMS = "Arms",
    ROG_COMBAT = "Combat", ROG_ASSA = "Assassination", ROG_SUB = "Subtlety",
    HUN_MM = "Marksmanship", HUN_BM = "Beast Mastery", HUN_SURV = "Survival",
    MAG_FROST = "Frost", MAG_FIRE = "Fire", MAG_ARCANE = "Arcane",
    WLK_DESTRO = "Destruction", WLK_AFFLI = "Affliction", WLK_DEMO = "Demonology",
    PRI_HOLY = "Holy", PRI_DISC = "Discipline", PRI_SHADOW = "Shadow",
    PAL_HOLY = "Holy", PAL_PROT = "Protection", PAL_RET = "Retribution",
    SHA_RESTO = "Restoration", SHA_ELEM = "Elemental", SHA_ENH = "Enhancement",
    DRU_BEAR = "Bear (Tank)", DRU_CAT = "Cat (DPS)", DRU_RESTO = "Restoration", DRU_BAL = "Balance",

    STAT_DEFENSE = "Defense (Anti-Crit)", STAT_DEF_SHORT = "Defense",
    STAT_HIT_BASE = "Hit (Skill 300)",
    STAT_HIT_TAL = "Hit Chance (Tal.)",
    STAT_HIT = "Hit Chance",
    STAT_RANGED_HIT = "Ranged Hit", STAT_SPELL_HIT = "Spell Hit",
    STAT_SPELL_HIT_TAL = "Spell Hit (Tal.)", STAT_AVOID = "Dodge+Parry+Block",
    STAT_CRIT_AGGRO = "Crit (Threat)", STAT_CRIT = "Crit Chance",
    STAT_RANGED_CRIT = "Ranged Crit", STAT_SPELL_CRIT = "Spell Crit",
    STAT_HEALING = "Bonus Healing", STAT_DODGE = "Dodge Chance",
}

local STAT_ICONS = {
    DEFENSE     = 134955,
    AVOID       = 132269,
    DODGE       = 132269,
    HIT         = 132212,
    RANGED_HIT  = 132212,
    SPELL_HIT   = 135739,
    CRIT        = 132275,
    RANGED_CRIT = 132275,
    SPELL_CRIT  = 135812,
    HEALING     = 135955,
}

local function ApplySolidBox(f, bgR, bgG, bgB, bgA, borderR, borderG, borderB, borderA, borderSize)
    local bs = borderSize or 1
    f.bgTex = f:CreateTexture(nil, "BACKGROUND")
    f.bgTex:SetAllPoints()
    f.bgTex:SetColorTexture(bgR, bgG, bgB, bgA)

    f.borderTop = f:CreateTexture(nil, "BORDER")
    f.borderTop:SetPoint("TOPLEFT", 0, 0)
    f.borderTop:SetPoint("TOPRIGHT", 0, 0)
    f.borderTop:SetHeight(bs)
    f.borderTop:SetColorTexture(borderR, borderG, borderB, borderA)

    f.borderBottom = f:CreateTexture(nil, "BORDER")
    f.borderBottom:SetPoint("BOTTOMLEFT", 0, 0)
    f.borderBottom:SetPoint("BOTTOMRIGHT", 0, 0)
    f.borderBottom:SetHeight(bs)
    f.borderBottom:SetColorTexture(borderR, borderG, borderB, borderA)

    f.borderLeft = f:CreateTexture(nil, "BORDER")
    f.borderLeft:SetPoint("TOPLEFT", 0, 0)
    f.borderLeft:SetPoint("BOTTOMLEFT", 0, 0)
    f.borderLeft:SetWidth(bs)
    f.borderLeft:SetColorTexture(borderR, borderG, borderB, borderA)

    f.borderRight = f:CreateTexture(nil, "BORDER")
    f.borderRight:SetPoint("TOPRIGHT", 0, 0)
    f.borderRight:SetPoint("BOTTOMRIGHT", 0, 0)
    f.borderRight:SetWidth(bs)
    f.borderRight:SetColorTexture(borderR, borderG, borderB, borderA)
end

local function SetBoxColors(f, bgR, bgG, bgB, bgA, borderR, borderG, borderB, borderA)
    if f.bgTex then f.bgTex:SetColorTexture(bgR, bgG, bgB, bgA) end
    if borderR and f.borderTop then
        f.borderTop:SetColorTexture(borderR, borderG, borderB, borderA)
f.borderBottom:SetColorTexture(borderR, borderG, borderB, borderA)
f.borderLeft:SetColorTexture(borderR, borderG, borderB, borderA)
f.borderRight:SetColorTexture(borderR, borderG, borderB, borderA)
end
end
local CLASS_PRESETS = {
WARRIOR = {
{ id = "tank", name = T.WAR_PROT, caps = {
{ stat = "DEFENSE", label = T.STAT_DEFENSE,    target = 440, step = 5, unit = "" },
{ stat = "HIT",     label = T.STAT_HIT_BASE,   target = 8,   step = 1, unit = "%" },
{ stat = "AVOID",   label = T.STAT_AVOID,      target = 45,  step = 1, unit = "%" },
{ stat = "CRIT",    label = T.STAT_CRIT_AGGRO, target = 15,  step = 1, unit = "%" },
}},
{ id = "fury", name = T.WAR_FURY, caps = {
{ stat = "HIT",     label = T.STAT_HIT_BASE,   target = 8,   step = 1, unit = "%" },
{ stat = "CRIT",    label = T.STAT_CRIT,       target = 28,  step = 1, unit = "%" },
}},
{ id = "arms", name = T.WAR_ARMS, caps = {
{ stat = "HIT",     label = T.STAT_HIT_BASE,   target = 8,   step = 1, unit = "%" },
{ stat = "CRIT",    label = T.STAT_CRIT,       target = 25,  step = 1, unit = "%" },
}},
},
ROGUE = {
{ id = "combat", name = T.ROG_COMBAT, caps = {
{ stat = "HIT",     label = T.STAT_HIT_TAL,    target = 3,   step = 1, unit = "%" },
{ stat = "CRIT",    label = T.STAT_CRIT,       target = 28,  step = 1, unit = "%" },
}},
{ id = "assa", name = T.ROG_ASSA, caps = {
{ stat = "HIT",     label = T.STAT_HIT,        target = 8,   step = 1, unit = "%" },
{ stat = "CRIT",    label = T.STAT_CRIT,       target = 28,  step = 1, unit = "%" },
}},
{ id = "sub", name = T.ROG_SUB, caps = {
{ stat = "HIT",     label = T.STAT_HIT,        target = 8,   step = 1, unit = "%" },
{ stat = "CRIT",    label = T.STAT_CRIT,       target = 25,  step = 1, unit = "%" },
}},
},
HUNTER = {
{ id = "mm", name = T.HUN_MM, caps = {
{ stat = "RANGED_HIT",  label = T.STAT_RANGED_HIT,  target = 8,  step = 1, unit = "%" },
{ stat = "RANGED_CRIT", label = T.STAT_RANGED_CRIT, target = 28, step = 1, unit = "%" },
}},
{ id = "bm", name = T.HUN_BM, caps = {
{ stat = "RANGED_HIT",  label = T.STAT_RANGED_HIT,  target = 8,  step = 1, unit = "%" },
{ stat = "RANGED_CRIT", label = T.STAT_RANGED_CRIT, target = 25, step = 1, unit = "%" },
}},
{ id = "surv", name = T.HUN_SURV, caps = {
{ stat = "RANGED_HIT",  label = T.STAT_RANGED_HIT,  target = 8,  step = 1, unit = "%" },
{ stat = "RANGED_CRIT", label = T.STAT_RANGED_CRIT, target = 30, step = 1, unit = "%" },
}},
},
MAGE = {
{ id = "frost", name = T.MAG_FROST, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT_TAL, target = 11, step = 1, unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 25, step = 1, unit = "%" },
}},
{ id = "fire", name = T.MAG_FIRE, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT,     target = 17, step = 1, unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 30, step = 1, unit = "%" },
}},
{ id = "arcane", name = T.MAG_ARCANE, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT_TAL, target = 7,  step = 1, unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 25, step = 1, unit = "%" },
}},
},
WARLOCK = {
{ id = "destro", name = T.WLK_DESTRO, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT,     target = 17, step = 1, unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 20, step = 1, unit = "%" },
}},
{ id = "affli", name = T.WLK_AFFLI, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT_TAL, target = 7,  step = 1, unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 15, step = 1, unit = "%" },
}},
{ id = "demo", name = T.WLK_DEMO, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT,     target = 17, step = 1, unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 18, step = 1, unit = "%" },
}},
},
PRIEST = {
{ id = "holy", name = T.PRI_HOLY, caps = {
{ stat = "HEALING",    label = T.STAT_HEALING,       target = 500, step = 25, unit = "" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 15,  step = 1,  unit = "%" },
}},
{ id = "disc", name = T.PRI_DISC, caps = {
{ stat = "HEALING",    label = T.STAT_HEALING,       target = 450, step = 25, unit = "" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 15,  step = 1,  unit = "%" },
}},
{ id = "shadow", name = T.PRI_SHADOW, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT_TAL, target = 7,   step = 1,  unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 15,  step = 1,  unit = "%" },
}},
},
PALADIN = {
{ id = "holy", name = T.PAL_HOLY, caps = {
{ stat = "HEALING",    label = T.STAT_HEALING,       target = 500, step = 25, unit = "" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 18,  step = 1,  unit = "%" },
}},
{ id = "prot", name = T.PAL_PROT, caps = {
{ stat = "DEFENSE",    label = T.STAT_DEF_SHORT,     target = 440, step = 5,  unit = "" },
{ stat = "HIT",        label = T.STAT_HIT,           target = 8,   step = 1,  unit = "%" },
{ stat = "AVOID",      label = T.STAT_AVOID,         target = 45,  step = 1,  unit = "%" },
}},
{ id = "ret", name = T.PAL_RET, caps = {
{ stat = "HIT",        label = T.STAT_HIT,           target = 8,   step = 1,  unit = "%" },
{ stat = "CRIT",       label = T.STAT_CRIT,          target = 22,  step = 1,  unit = "%" },
}},
},
SHAMAN = {
{ id = "resto", name = T.SHA_RESTO, caps = {
{ stat = "HEALING",    label = T.STAT_HEALING,       target = 500, step = 25, unit = "" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 15,  step = 1,  unit = "%" },
}},
{ id = "elem", name = T.SHA_ELEM, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT,     target = 17,  step = 1,  unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 22,  step = 1,  unit = "%" },
}},
{ id = "enh", name = T.SHA_ENH, caps = {
{ stat = "HIT",        label = T.STAT_HIT,           target = 8,   step = 1,  unit = "%" },
{ stat = "CRIT",       label = T.STAT_CRIT,          target = 24,  step = 1,  unit = "%" },
}},
},
DRUID = {
{ id = "bear", name = T.DRU_BEAR, caps = {
{ stat = "DEFENSE",    label = T.STAT_DEF_SHORT,     target = 415, step = 5,  unit = "" },
{ stat = "HIT",        label = T.STAT_HIT,           target = 8,   step = 1,  unit = "%" },
{ stat = "DODGE",      label = T.STAT_DODGE,         target = 30,  step = 1,  unit = "%" },
}},
{ id = "cat", name = T.DRU_CAT, caps = {
{ stat = "HIT",        label = T.STAT_HIT,           target = 8,   step = 1,  unit = "%" },
{ stat = "CRIT",       label = T.STAT_CRIT,          target = 28,  step = 1,  unit = "%" },
}},
{ id = "resto", name = T.DRU_RESTO, caps = {
{ stat = "HEALING",    label = T.STAT_HEALING,       target = 500, step = 25, unit = "" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 15,  step = 1,  unit = "%" },
}},
{ id = "balance", name = T.DRU_BAL, caps = {
{ stat = "SPELL_HIT",  label = T.STAT_SPELL_HIT,     target = 17,  step = 1,  unit = "%" },
{ stat = "SPELL_CRIT", label = T.STAT_SPELL_CRIT,    target = 22,  step = 1,  unit = "%" },
}},
},
}
local function IsSecret(val)
return issecretvalue and issecretvalue(val) or false
end
local function SafeCall(fn, ...)
if not fn then return nil end
local ok, res = pcall(fn, ...)
if ok and res ~= nil and not IsSecret(res) then return res end
return nil
end
local function GetCurrentStatValue(statKey)
if statKey == "HIT" then
return SafeCall(GetHitModifier) or 0
elseif statKey == "RANGED_HIT" then
return SafeCall(GetRangedHitModifier) or SafeCall(GetHitModifier) or 0
elseif statKey == "SPELL_HIT" then
return SafeCall(GetSpellHitModifier) or 0
elseif statKey == "CRIT" then
return SafeCall(GetCritChance) or 0
elseif statKey == "RANGED_CRIT" then
return SafeCall(GetRangedCritChance) or SafeCall(GetCritChance) or 0
elseif statKey == "SPELL_CRIT" then
local maxCrit = 0
for school = 2, 7 do
local c = SafeCall(GetSpellCritChance, school) or 0
if c > maxCrit then maxCrit = c end
end
return maxCrit
elseif statKey == "DODGE" then
return SafeCall(GetDodgeChance) or 0
elseif statKey == "AVOID" then
local d = SafeCall(GetDodgeChance) or 0
local p = SafeCall(GetParryChance) or 0
local b = SafeCall(GetBlockChance) or 0
return d + p + b
elseif statKey == "DEFENSE" then
if UnitDefense then
local ok, base, mod = pcall(UnitDefense, "player")
if ok and base and not IsSecret(base) then
return base + ((mod and not IsSecret(mod)) and mod or 0)
end
end
return (UnitLevel("player") or 1) * 5
elseif statKey == "HEALING" then
return SafeCall(GetSpellBonusHealing) or 0
end
return 0
end
local function GetActivePreset()
local list = CLASS_PRESETS[PLAYER_CLASS] or CLASS_PRESETS.WARRIOR
local idx = (CapGuardCharDB and CapGuardCharDB.presetIndex) or 1
return list[idx] or list[1]
end
local function GetCapTarget(presetId, statKey, defaultTarget)
if not CapGuardCharDB or not CapGuardCharDB.customTargets then return defaultTarget end
local key = presetId .. ":" .. statKey
return CapGuardCharDB.customTargets[key] or defaultTarget
end
-- Сколько единиц рейтинга нужно на 1% (для Защиты — на 1 очко навыка).
-- Базовая планка: Forever 1.60, 60 уровень (TBC-конвертация рейтинга).
local RATING_PER_UNIT = {
HIT = 10, RANGED_HIT = 10, SPELL_HIT = 8,
CRIT = 14, RANGED_CRIT = 14, SPELL_CRIT = 14,
DODGE = 12, AVOID = 12, DEFENSE = 1.5,
}
-- Если движок отдаёт CombatRating, коэффициент считаем точным по текущей экипировке
local CR_FOR_STAT = {
DODGE = 3, HIT = 6, RANGED_HIT = 7,
SPELL_HIT = 8, CRIT = 9, RANGED_CRIT = 10, SPELL_CRIT = 11,
}
local function GetRatingPerUnit(statKey)
local cr = CR_FOR_STAT[statKey]
if cr and GetCombatRating and GetCombatRatingBonus then
local rating = SafeCall(GetCombatRating, cr)
local bonus = SafeCall(GetCombatRatingBonus, cr)
if rating and bonus and rating > 0 and bonus > 0 then
local per = rating / bonus
if per >= 2 and per <= 60 then return per end
end
end
return RATING_PER_UNIT[statKey]
end
-- Порядок вкладок талантов (ванильные деревья) -> id пресета из CLASS_PRESETS
local TALENT_TAB_TO_PRESET = {
WARRIOR = { "arms", "fury", "tank" },
PALADIN = { "holy", "prot", "ret" },
HUNTER  = { "bm", "mm", "surv" },
ROGUE   = { "assa", "combat", "sub" },
PRIEST  = { "disc", "holy", "shadow" },
SHAMAN  = { "elem", "enh", "resto" },
MAGE    = { "arcane", "fire", "frost" },
WARLOCK = { "affli", "demo", "destro" },
DRUID   = { "balance", "bear", "resto" },
}
-- Современные specID (не зависят от локали) -> id пресета
local SPEC_ID_TO_PRESET = {
[62] = "arcane", [63] = "fire", [64] = "frost",
[65] = "holy", [66] = "prot", [70] = "ret",
[71] = "arms", [72] = "fury", [73] = "tank",
[253] = "bm", [254] = "mm", [255] = "surv",
[256] = "disc", [257] = "holy", [258] = "shadow",
[259] = "assa", [260] = "combat", [261] = "sub",
[262] = "elem", [263] = "enh", [264] = "resto",
[265] = "affli", [266] = "demo", [267] = "destro",
[102] = "balance", [103] = "cat", [104] = "bear", [105] = "resto",
}
local function FindPresetIndexById(presetId)
if not presetId then return nil end
local list = CLASS_PRESETS[PLAYER_CLASS] or {}
for i, pr in ipairs(list) do
if pr.id == presetId then return i end
end
return nil
end
-- === Современные таланты (C_ClassTalents / C_Traits) ===
-- На движке WoW: Forever таланты живут в конфигурации C_Traits: одно дерево класса
-- с тремя ветками (левая / средняя / правая), вложенные очки лежат в
-- nodeInfo.ranksPurchased. Старые GetTalentTabInfo/GetTalentInfo здесь отдают нули,
-- поэтому они оставлены только запасным путём.
local BRANCH_COUNT = 3

-- Возвращает плоский список прокачанных узлов активной конфигурации талантов
local function CollectTraitNodes()
    if not (C_ClassTalents and C_Traits) then return nil end
    if not (C_ClassTalents.GetActiveConfigID and C_Traits.GetConfigInfo
        and C_Traits.GetTreeNodes and C_Traits.GetNodeInfo) then
        return nil
    end

    local okCfg, configID = pcall(C_ClassTalents.GetActiveConfigID)
    if not okCfg or not configID then return nil end

    local okInfo, configInfo = pcall(C_Traits.GetConfigInfo, configID)
    if not okInfo or type(configInfo) ~= "table" or type(configInfo.treeIDs) ~= "table" then
        return nil
    end

    local nodes = {}
    local scanned = false
    for _, treeID in ipairs(configInfo.treeIDs) do
        local okNodes, nodeIDs = pcall(C_Traits.GetTreeNodes, treeID)
        if okNodes and type(nodeIDs) == "table" then
            for _, nodeID in ipairs(nodeIDs) do
                local okNode, nodeInfo = pcall(C_Traits.GetNodeInfo, configID, nodeID)
                if okNode and type(nodeInfo) == "table" then
                    local ranks = nodeInfo.ranksPurchased
                    if type(ranks) == "number" and not IsSecret(ranks) then
                        scanned = true
                        if ranks > 0 then
                            local posX = nodeInfo.posX
                            if IsSecret(posX) then posX = nil end
                            nodes[#nodes + 1] = {
                                treeID    = treeID,
                                subTreeID = (type(nodeInfo.subTreeID) == "number") and nodeInfo.subTreeID or nil,
                                posX      = (type(posX) == "number") and posX or nil,
                                ranks     = ranks,
                                name      = (type(nodeInfo.name) == "string") and nodeInfo.name or nil,
                            }
                        end
                    end
                end
            end
        end
    end

    if not scanned then return nil end
    return nodes
end

-- Раскладывает узлы по трём веткам: сначала по subTreeID (если движок его отдаёт),
-- иначе делит диапазон posX на левую / среднюю / правую треть дерева.
-- Возвращает { [1] = очки, [2] = очки, [3] = очки } или nil, если данных нет.
local function GetBranchPointsFromTraits(nodes)
    if not nodes or #nodes == 0 then return nil end

    local groups, groupCount = {}, 0
    local sumX, sumCount = {}, {}
    for _, node in ipairs(nodes) do
        local key = node.subTreeID
        if key then
            if not groups[key] then
                groups[key] = 0
                sumX[key] = 0
                sumCount[key] = 0
                groupCount = groupCount + 1
            end
            groups[key] = groups[key] + node.ranks
            sumX[key] = sumX[key] + (node.posX or 0)
            sumCount[key] = sumCount[key] + 1
        end
    end

    local points = {}
    if groupCount == BRANCH_COUNT then
        local keys = {}
        for key in pairs(groups) do keys[#keys + 1] = key end
        table.sort(keys, function(a, b)
            local ax = sumCount[a] > 0 and sumX[a] / sumCount[a] or 0
            local bx = sumCount[b] > 0 and sumX[b] / sumCount[b] or 0
            return ax < bx
        end)
        for i = 1, BRANCH_COUNT do
            points[i] = groups[keys[i]] or 0
        end
        return points
    end

    local minX, maxX = nil, nil
    for _, node in ipairs(nodes) do
        local x = node.posX
        if x then
            if not minX or x < minX then minX = x end
            if not maxX or x > maxX then maxX = x end
        end
    end
    if not minX or not maxX or maxX - minX <= 0 then return nil end

    local span = maxX - minX
    points = { 0, 0, 0 }
    for _, node in ipairs(nodes) do
        local x = node.posX
        if not x then
            -- узел без координат не теряем: считаем его средней ветке
            points[2] = points[2] + node.ranks
        else
            local rel = (x - minX) / span
            local branch = 1
            if rel >= 2 / 3 then
                branch = 3
            elseif rel >= 1 / 3 then
                branch = 2
            end
            points[branch] = points[branch] + node.ranks
        end
    end
    return points
end

-- У ферал-друида одно дерево на две роли: смотрим, куда вложены очки
local FERAL_TALENTS = {
bear = {
en = { ["Thick Hide"] = true, ["Feral Charge"] = true, ["Survival of the Fittest"] = true },
ru = { ["Толстая шкура"] = true, ["Звериный рывок"] = true, ["Выживание сильнейших"] = true },
},
cat = {
en = { ["Ferocity"] = true, ["Feral Aggression"] = true, ["Feline Swiftness"] = true, ["Blood Frenzy"] = true },
ru = { ["Свирепость"] = true, ["Звериная агрессия"] = true, ["Кошачья стремительность"] = true, ["Кровавое бешенство"] = true },
},
}
local function DetectFeralRole()
    local loc = IS_RU and "ru" or "en"

    -- Современные таланты: роль различаем по названиям взятых узлов C_Traits
    local traitNodes = CollectTraitNodes()
    if traitNodes then
        local bear, cat = 0, 0
        for _, node in ipairs(traitNodes) do
            local name = node.name
            if name then
                if FERAL_TALENTS.bear[loc][name] then bear = bear + node.ranks end
                if FERAL_TALENTS.cat[loc][name] then cat = cat + node.ranks end
            end
        end
        if bear > cat then return "bear" end
        if cat > bear then return "cat" end
    end

    -- Запасной путь: старые плоские функции талантов
    if GetTalentInfo then
        local oldBear, oldCat = 0, 0
        for i = 1, 20 do
            local ok, name, _, _, _, rank = pcall(GetTalentInfo, 2, i)
            if not ok or type(name) ~= "string" then break end
            if type(rank) == "number" and rank > 0 then
                if FERAL_TALENTS.bear[loc][name] then oldBear = oldBear + rank end
                if FERAL_TALENTS.cat[loc][name] then oldCat = oldCat + rank end
            end
        end
        if oldBear > oldCat then return "bear" end
        if oldCat > oldBear then return "cat" end
    end

    local form = SafeCall(GetShapeshiftForm)
    if form == 1 then return "bear" end
    if form == 3 then return "cat" end
    return nil
end
-- ID активной специализации современным API (C_SpecializationInfo), со старым фолбэком
local function GetCurrentSpecID()
    if C_SpecializationInfo and C_SpecializationInfo.GetSpecialization
        and C_SpecializationInfo.GetSpecializationInfo then
        local ok, specIndex = pcall(C_SpecializationInfo.GetSpecialization)
        if ok and type(specIndex) == "number" and specIndex > 0 then
            local ok2, specID = pcall(C_SpecializationInfo.GetSpecializationInfo, specIndex)
            if ok2 and type(specID) == "number" and specID > 0 then return specID end
        end
    end
    if GetSpecialization and GetSpecializationInfo then
        local ok, specIndex = pcall(GetSpecialization)
        if ok and type(specIndex) == "number" and specIndex > 0 then
            local ok2, specID = pcall(GetSpecializationInfo, specIndex)
            if ok2 and type(specID) == "number" and specID > 0 then return specID end
        end
    end
    return nil
end
-- Пресет по вложенным очкам ветки дерева талантов (C_Traits)
local function DetectSpecPresetIndexFromTraits()
    local points = GetBranchPointsFromTraits(CollectTraitNodes())
    if not points then return nil end
    local bestBranch, bestPoints = nil, 0
    for branch = 1, BRANCH_COUNT do
        local pts = points[branch] or 0
        if pts > bestPoints then
            bestBranch, bestPoints = branch, pts
        end
    end
    if not bestBranch or bestPoints <= 0 then return nil end
    local map = TALENT_TAB_TO_PRESET[PLAYER_CLASS]
    local presetId = map and map[bestBranch]
    if not presetId then return nil end
    if PLAYER_CLASS == "DRUID" and presetId == "bear" then
        presetId = DetectFeralRole() or presetId
    end
    return FindPresetIndexById(presetId)
end
-- Индекс пресета: очки веток C_Traits -> старые вкладки талантов -> активный specID
local function DetectSpecPresetIndex()
    local traitIdx = DetectSpecPresetIndexFromTraits()
    if traitIdx then return traitIdx end

    local tabs = SafeCall(GetNumTalentTabs)
    if tabs and tabs > 0 and GetTalentTabInfo then
        local bestTab, bestPoints = nil, 0
        for tab = 1, tabs do
            local ok, _, _, points = pcall(GetTalentTabInfo, tab)
            if ok and type(points) == "number" and points > bestPoints then
                bestTab, bestPoints = tab, points
            end
        end
        if bestTab and bestPoints > 0 then
            local map = TALENT_TAB_TO_PRESET[PLAYER_CLASS]
            local presetId = map and map[bestTab]
            if PLAYER_CLASS == "DRUID" and presetId == "bear" then
                presetId = DetectFeralRole() or presetId
            end
            local idx = FindPresetIndexById(presetId)
            if idx then return idx end
        end
    end

    local specID = GetCurrentSpecID()
    if specID then
        local specIdx = FindPresetIndexById(SPEC_ID_TO_PRESET[specID])
        if specIdx then return specIdx end
    end
    return nil
end
-- Ширина окна по умолчанию 350 px: строкам капов хватает места и под текст
-- рейтинга, и под кнопки «- / +» — они больше не наезжают друг на друга.
local PANEL_W = 350
local ROW_W = PANEL_W - 20
local ROW_H = 64
local ROW_STEP = 68

-- Масштаб окна: 90–130% с шагом 10%, выбор хранится в CapGuardCharDB.scale
local SCALE_STEPS = { 90, 100, 110, 120, 130 }

local function GetSavedScalePercent()
    local raw = tonumber(CapGuardCharDB and CapGuardCharDB.scale) or 100
    if raw > 0 and raw <= 2 then raw = raw * 100 end -- на случай, если сохранён множитель
    local best, bestDiff = 100, math.huge
    for _, pct in ipairs(SCALE_STEPS) do
        local diff = math.abs(pct - raw)
        if diff < bestDiff then best, bestDiff = pct, diff end
    end
    return best
end

local function GetScaleIndex()
    local pct = GetSavedScalePercent()
    for i, value in ipairs(SCALE_STEPS) do
        if value == pct then return i end
    end
    return 2
end

-- Окно живёт справа от окна персонажа; смещение меняется только при подгонке под экран
local PANEL_OFFSET_X, PANEL_OFFSET_Y = 56, -12
local panelOffX, panelOffY = PANEL_OFFSET_X, PANEL_OFFSET_Y

local panel = CreateFrame("Frame", "CapGuardPanel", CharacterFrame)
panel:SetSize(PANEL_W, 406)
panel:SetPoint("TOPLEFT", CharacterFrame, "TOPRIGHT", panelOffX, panelOffY)
panel:SetFrameStrata("HIGH")
ApplySolidBox(panel, 0.07, 0.07, 0.09, 0.96, 0.72, 0.58, 0.25, 1, 2)

-- После смены масштаба/размера возвращаем окно в границы экрана,
-- сохраняя привязку к окну персонажа (сдвигаем только смещение).
local function ClampPanelToScreen()
    if not panel:IsShown() then return end
    local frameScale = panel:GetEffectiveScale()
    if not frameScale or frameScale <= 0 then return end
    local left, right = panel:GetLeft(), panel:GetRight()
    local top, bottom = panel:GetTop(), panel:GetBottom()
    if not left or not right or not top or not bottom then return end
    local screenW = GetScreenWidth() / frameScale
    local screenH = GetScreenHeight() / frameScale
    local margin = 6
    local width, height = right - left, top - bottom
    local newLeft, newTop = left, top
    if newLeft + width > screenW - margin then newLeft = screenW - margin - width end
    if newLeft < margin then newLeft = margin end
    if newTop < height + margin then newTop = height + margin end
    if newTop > screenH - margin then newTop = screenH - margin end
    local dx, dy = newLeft - left, newTop - top
    if math.abs(dx) > 0.5 or math.abs(dy) > 0.5 then
        panelOffX = panelOffX + dx
        panelOffY = panelOffY + dy
        panel:ClearAllPoints()
        panel:SetPoint("TOPLEFT", CharacterFrame, "TOPRIGHT", panelOffX, panelOffY)
    end
end
local headerBg = panel:CreateTexture(nil, "ARTWORK")
headerBg:SetPoint("TOPLEFT", 2, -2)
headerBg:SetPoint("TOPRIGHT", -2, -2)
headerBg:SetHeight(44)
headerBg:SetColorTexture(0.16, 0.13, 0.08, 0.95)
local headerLine = panel:CreateTexture(nil, "OVERLAY")
headerLine:SetPoint("TOPLEFT", 2, -46)
headerLine:SetPoint("TOPRIGHT", -2, -46)
headerLine:SetHeight(1)
headerLine:SetColorTexture(0.72, 0.58, 0.25, 0.9)
local logoIcon = panel:CreateTexture(nil, "OVERLAY")
logoIcon:SetSize(28, 28)
logoIcon:SetPoint("TOPLEFT", 12, -10)
logoIcon:SetTexture(134955)
local pTitle = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
pTitle:SetPoint("LEFT", logoIcon, "RIGHT", 8, 6)
pTitle:SetText("CapGuard 2.0")
local pSub = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
pSub:SetPoint("TOPLEFT", pTitle, "BOTTOMLEFT", 0, -2)
pSub:SetTextColor(0.85, 0.78, 0.6)
pSub:SetText(L.SUBTITLE)
local hideBtn = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
hideBtn:SetPoint("TOPRIGHT", -2, -2)
hideBtn:SetScript("OnClick", function()
CapGuardCharDB.hidden = true
panel:Hide()
print(L.MSG_HIDDEN)
end)
-- Тумблер тем оформления в шапке окна
local themeBtn = CreateFrame("Button", nil, panel)
themeBtn:SetSize(74, 20)
themeBtn:SetPoint("RIGHT", hideBtn, "LEFT", -2, 0)
ApplySolidBox(themeBtn, 0.13, 0.13, 0.16, 0.95, 0.72, 0.58, 0.25, 0.9, 1)
themeBtn.swatch = themeBtn:CreateTexture(nil, "ARTWORK")
themeBtn.swatch:SetSize(8, 8)
themeBtn.swatch:SetPoint("LEFT", 6, 0)
themeBtn.swatch:SetColorTexture(0.72, 0.58, 0.25, 1)
themeBtn.text = themeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
themeBtn.text:SetPoint("LEFT", themeBtn.swatch, "RIGHT", 4, 0)
themeBtn.text:SetPoint("RIGHT", -4, 0)
themeBtn.text:SetJustifyH("LEFT")
themeBtn.text:SetText(L.THEME_GOLD)
themeBtn:SetScript("OnEnter", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.rowHoverBg[1], t.rowHoverBg[2], t.rowHoverBg[3], 1, t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
GameTooltip:SetOwner(self, "ANCHOR_TOP")
GameTooltip:AddLine(L.THEME_TT, 1, 1, 1)
GameTooltip:Show()
end)
themeBtn:SetScript("OnLeave", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
GameTooltip:Hide()
end)
-- Кнопка масштаба окна: ЛКМ — крупнее, ПКМ — мельче (90–130%)
local scaleBtn = CreateFrame("Button", nil, panel)
scaleBtn:SetSize(84, 20)
scaleBtn:SetPoint("RIGHT", themeBtn, "LEFT", -4, 0)
ApplySolidBox(scaleBtn, 0.13, 0.13, 0.16, 0.95, 0.72, 0.58, 0.25, 0.9, 1)
scaleBtn.text = scaleBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
scaleBtn.text:SetPoint("CENTER", 0, 0)
scaleBtn.text:SetText(string.format(L.BTN_SCALE, GetSavedScalePercent()))
scaleBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
scaleBtn:SetScript("OnEnter", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.rowHoverBg[1], t.rowHoverBg[2], t.rowHoverBg[3], 1, t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
GameTooltip:SetOwner(self, "ANCHOR_TOP")
GameTooltip:AddLine(L.SCALE_TT, 1, 1, 1)
GameTooltip:Show()
end)
scaleBtn:SetScript("OnLeave", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
GameTooltip:Hide()
end)
scaleBtn:SetScript("OnClick", function(_, button)
local idx = GetScaleIndex()
if button == "RightButton" then
idx = idx - 1
else
idx = idx + 1
end
if idx < 1 then idx = 1 end
if idx > #SCALE_STEPS then idx = #SCALE_STEPS end
CapGuardCharDB.scale = SCALE_STEPS[idx]
CG.ApplyScale()
end)
local tabButtons = {}
local function BuildRoleTabs()
for _, b in ipairs(tabButtons) do b:Hide() end
local presets = CLASS_PRESETS[PLAYER_CLASS] or CLASS_PRESETS.WARRIOR
local totalW = ROW_W
local gap = 4
local width = math.floor((totalW - gap * (#presets - 1)) / #presets)
for i, pr in ipairs(presets) do
local btn = tabButtons[i]
if not btn then
btn = CreateFrame("Button", nil, panel)
ApplySolidBox(btn, 0.13, 0.13, 0.16, 0.95, 0.35, 0.35, 0.4, 0.9, 1)
btn.text = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
btn.text:SetPoint("CENTER", 0, 0)
tabButtons[i] = btn
end
btn:SetSize(width, 24)
btn:SetPoint("TOPLEFT", 10 + (i - 1) * (width + gap), -52)
btn.text:SetText(pr.name)
btn:SetScript("OnClick", function()
CapGuardCharDB.presetIndex = i
CapGuardCharDB.specAutoDone = true
CG.UpdatePanel()
end)
btn:Show()
end
end
-- Панель кнопок: Авто-спек / Сохранить / Мой пресет / По умолчанию
local function CreateActionBtn(parent, text, w, xOffset, r, g, b)
local btn = CreateFrame("Button", nil, parent)
btn:SetSize(w, 20)
btn:SetPoint("TOPLEFT", xOffset, -80)
ApplySolidBox(btn, 0.14, 0.14, 0.17, 0.95, r, g, b, 0.85, 1)
btn.text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
btn.text:SetPoint("CENTER", 0, 0)
btn.text:SetText(text)
btn:SetScript("OnEnter", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.rowHoverBg[1], t.rowHoverBg[2], t.rowHoverBg[3], 1, t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
end)
btn:SetScript("OnLeave", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, r, g, b, 0.85)
end)
return btn
end
local autoSpecBtn = CreateActionBtn(panel, L.BTN_AUTO, 76, 10, 0.25, 0.55, 0.85)
local savePresetBtn = CreateActionBtn(panel, L.BTN_SAVE, 80, 90, 0.25, 0.75, 0.4)
local loadPresetBtn = CreateActionBtn(panel, L.BTN_LOAD, 86, 174, 0.72, 0.58, 0.25)
local resetPresetBtn = CreateActionBtn(panel, L.BTN_RESET, 76, 264, 0.65, 0.35, 0.35)
savePresetBtn:SetScript("OnClick", function()
local preset = GetActivePreset()
if not CapGuardCharDB.savedProfiles then CapGuardCharDB.savedProfiles = {} end
local prof = {}
for _, cap in ipairs(preset.caps) do
prof[cap.stat] = GetCapTarget(preset.id, cap.stat, cap.target)
end
CapGuardCharDB.savedProfiles[preset.id] = prof
print(string.format(L.MSG_SAVED, preset.name))
CG.UpdatePanel()
end)
loadPresetBtn:SetScript("OnClick", function()
local preset = GetActivePreset()
local prof = CapGuardCharDB.savedProfiles and CapGuardCharDB.savedProfiles[preset.id]
if not prof then
print(string.format(L.MSG_NO_PRESET, preset.name))
return
end
for _, cap in ipairs(preset.caps) do
if prof[cap.stat] then
CapGuardCharDB.customTargets[preset.id .. ":" .. cap.stat] = prof[cap.stat]
end
end
print(string.format(L.MSG_LOADED_PR, preset.name))
CG.UpdatePanel()
end)
resetPresetBtn:SetScript("OnClick", function()
local preset = GetActivePreset()
for _, cap in ipairs(preset.caps) do
CapGuardCharDB.customTargets[preset.id .. ":" .. cap.stat] = nil
end
print(string.format(L.MSG_RESET, preset.name))
CG.UpdatePanel()
end)
autoSpecBtn:SetScript("OnClick", function()
CG.AutoDetectSpec(true)
end)
local barRows = {}
-- Создаются позже, но нужны внутри ApplyTheme/UpdatePanel — поэтому объявлены заранее
local reportBtn
local ShowCapRowTooltip
function CG.ApplyTheme()
local t = GetCurrentTheme()
SetBoxColors(panel, t.mainBg[1], t.mainBg[2], t.mainBg[3], t.mainBg[4], t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], t.mainBorder[4])
headerBg:SetColorTexture(t.headerBg[1], t.headerBg[2], t.headerBg[3], t.headerBg[4])
headerLine:SetColorTexture(t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
pSub:SetTextColor(t.subText[1], t.subText[2], t.subText[3])
SetBoxColors(themeBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
themeBtn.swatch:SetColorTexture(t.accent[1], t.accent[2], t.accent[3], 1)
themeBtn.text:SetText(t.label)
SetBoxColors(savePresetBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, 0.25, 0.75, 0.4, 0.85)
SetBoxColors(loadPresetBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
SetBoxColors(resetPresetBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, 0.65, 0.35, 0.35, 0.85)
SetBoxColors(autoSpecBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.accent[1], t.accent[2], t.accent[3], 0.9)
SetBoxColors(scaleBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
scaleBtn.text:SetTextColor(t.subText[1], t.subText[2], t.subText[3])
if reportBtn then
SetBoxColors(reportBtn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
reportBtn.text:SetTextColor(t.subText[1], t.subText[2], t.subText[3])
end
end
-- Применяет сохранённый масштаб окна и подгоняет его в границы экрана
function CG.ApplyScale()
local pct = GetSavedScalePercent()
CapGuardCharDB.scale = pct
panel:SetScale(pct / 100)
if scaleBtn and scaleBtn.text then
scaleBtn.text:SetText(string.format(L.BTN_SCALE, pct))
end
ClampPanelToScreen()
end
themeBtn:SetScript("OnClick", function()
local cur = (CapGuardCharDB and CapGuardCharDB.theme) or "gold"
local nextKey = THEME_ORDER[1]
for i = 1, #THEME_ORDER do
if THEME_ORDER[i] == cur then
nextKey = THEME_ORDER[(i % #THEME_ORDER) + 1]
break
end
end
CapGuardCharDB.theme = nextKey
CG.ApplyTheme()
CG.UpdatePanel()
end)
function CG.UpdatePanel()
if not panel:IsShown() then return end
local t = GetCurrentTheme()
local preset = GetActivePreset()
local activeIdx = (CapGuardCharDB and CapGuardCharDB.presetIndex) or 1
for i, btn in ipairs(tabButtons) do
if i == activeIdx then
SetBoxColors(btn, t.tabActBg[1], t.tabActBg[2], t.tabActBg[3], t.tabActBg[4], t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], t.tabActBrd[4])
btn.text:SetTextColor(t.tabActTxt[1], t.tabActTxt[2], t.tabActTxt[3])
else
SetBoxColors(btn, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], t.tabIdleBg[4], t.tabIdleBrd[1], t.tabIdleBrd[2], t.tabIdleBrd[3], t.tabIdleBrd[4])
btn.text:SetTextColor(0.75, 0.75, 0.75)
end
end
local hasSaved = CapGuardCharDB.savedProfiles and CapGuardCharDB.savedProfiles[preset.id] ~= nil
loadPresetBtn.text:SetTextColor(hasSaved and t.tabActTxt[1] or 0.5, hasSaved and t.tabActTxt[2] or 0.5, hasSaved and t.tabActTxt[3] or 0.5)
for _, row in ipairs(barRows) do row:Hide() end
for idx, cap in ipairs(preset.caps) do
local row = barRows[idx]
if not row then
row = CreateFrame("Frame", nil, panel)
row:SetSize(ROW_W, ROW_H)
-- По наведению на строку показываем детали капа и подсказку из сумок
row:EnableMouse(true)
row:SetScript("OnEnter", function(self)
if ShowCapRowTooltip then ShowCapRowTooltip(self) end
end)
row:SetScript("OnLeave", function()
GameTooltip:Hide()
end)
ApplySolidBox(row, t.cardBg[1], t.cardBg[2], t.cardBg[3], t.cardBg[4], t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], t.cardBorder[4], 1)
row.stripe = row:CreateTexture(nil, "OVERLAY")
row.stripe:SetSize(4, ROW_H - 8)
row.stripe:SetPoint("LEFT", 3, 0)
row.stripe:SetColorTexture(0.5, 0.5, 0.5, 1)
row.iconFrame = CreateFrame("Frame", nil, row)
row.iconFrame:SetSize(34, 34)
row.iconFrame:SetPoint("LEFT", row.stripe, "RIGHT", 6, 0)
ApplySolidBox(row.iconFrame, 0.05, 0.05, 0.07, 1, 0.65, 0.52, 0.25, 1, 1)
row.icon = row.iconFrame:CreateTexture(nil, "ARTWORK")
row.icon:SetPoint("TOPLEFT", 2, -2)
row.icon:SetPoint("BOTTOMRIGHT", -2, 2)
row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
-- Ярус 1: название статы и правый статус («Нужно 235.0») на одной высоте
row.label = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
row.label:SetPoint("TOPLEFT", 55, -4)
row.status = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
row.status:SetPoint("TOPRIGHT", -8, -4)
-- Ярус 2: строка дефицита/перекапа рейтинга — отдельная полоса прямо над прогрессом
row.ratingText = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
row.ratingText:SetPoint("TOPLEFT", 55, -20)
row.ratingText:SetWidth(ROW_W - 118)
row.ratingText:SetJustifyH("LEFT")
row.ratingText:SetTextColor(0.82, 0.86, 0.92)
row.plusBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
row.plusBtn:SetSize(22, 18)
row.plusBtn:SetPoint("BOTTOMRIGHT", -6, 6)
row.plusBtn:SetFrameLevel(row:GetFrameLevel() + 5)
row.plusBtn:SetText("+")
row.minusBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
row.minusBtn:SetSize(22, 18)
row.minusBtn:SetPoint("RIGHT", row.plusBtn, "LEFT", -2, 0)
row.minusBtn:SetFrameLevel(row:GetFrameLevel() + 5)
row.minusBtn:SetText("-")
-- Ярус 3: полоска прогресса и кнопки «- / +» на одной нижней линии
row.bar = CreateFrame("StatusBar", nil, row)
row.bar:SetHeight(18)
row.bar:SetPoint("BOTTOMLEFT", 55, 6)
row.bar:SetPoint("BOTTOMRIGHT", row.minusBtn, "BOTTOMLEFT", -5, 0)
row.bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
row.bar:SetMinMaxValues(0, 100)
row.barBg = row.bar:CreateTexture(nil, "BACKGROUND")
row.barBg:SetAllPoints()
row.barBg:SetColorTexture(0.06, 0.06, 0.08, 0.95)
row.barText = row.bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
row.barText:SetPoint("CENTER")
barRows[idx] = row
end
SetBoxColors(row, t.cardBg[1], t.cardBg[2], t.cardBg[3], t.cardBg[4], t.cardBorder[1], t.cardBorder[2], t.cardBorder[3], t.cardBorder[4])
row:SetPoint("TOPLEFT", 10, -106 - (idx - 1) * ROW_STEP)
row.icon:SetTexture(STAT_ICONS[cap.stat] or 134955)
local cur = GetCurrentStatValue(cap.stat)
local target = GetCapTarget(preset.id, cap.stat, cap.target)
local pct = target > 0 and math.min(100, (cur / target) * 100) or 100
-- Дефицит/перекап в очках рейтинга (для Защиты — рейтинг защиты)
local perUnit = GetRatingPerUnit(cap.stat)
local needRating = perUnit and math.max(1, math.ceil((target - cur) * perUnit - 0.001)) or nil
local overRating = perUnit and math.floor((cur - target) * perUnit + 0.001) or nil
row.label:SetText(cap.label)
-- Строка рейтинга всегда светло-серая: читается на любой теме и не сливается с полоской
row.ratingText:SetTextColor(0.82, 0.86, 0.92)
row.bar:SetValue(pct)
if cur >= target then
row.bar:SetStatusBarColor(0.18, 0.85, 0.35, 1)
row.stripe:SetColorTexture(0.2, 0.9, 0.4, 1)
SetBoxColors(row.iconFrame, 0.05, 0.05, 0.07, 1, 0.2, 0.9, 0.4, 1)
local over = cur - target
row.status:SetText(over >= 0.1 and string.format(L.CAP_OVER, over, cap.unit) or L.CAP_DONE)
if overRating and overRating >= 1 then
row.ratingText:SetText(string.format(L.RATING_OVER, overRating))
else
row.ratingText:SetText("")
end
elseif pct >= 75 then
row.bar:SetStatusBarColor(0.95, 0.75, 0.15, 1)
row.stripe:SetColorTexture(1, 0.78, 0.15, 1)
SetBoxColors(row.iconFrame, 0.05, 0.05, 0.07, 1, 0.95, 0.75, 0.15, 1)
row.status:SetText(string.format(L.CAP_NEAR, target - cur, cap.unit))
if needRating then
row.ratingText:SetText(string.format(L.RATING_NEED, needRating))
else
row.ratingText:SetText("")
end
else
row.bar:SetStatusBarColor(0.9, 0.28, 0.28, 1)
row.stripe:SetColorTexture(0.9, 0.28, 0.28, 1)
SetBoxColors(row.iconFrame, 0.05, 0.05, 0.07, 1, 0.9, 0.28, 0.28, 1)
row.status:SetText(string.format(L.CAP_NEED, target - cur, cap.unit))
if needRating then
row.ratingText:SetText(string.format(L.RATING_NEED, needRating))
else
row.ratingText:SetText("")
end
end
if cap.unit == "%" then
row.barText:SetText(string.format("%.1f%% / %.0f%%", cur, target))
else
row.barText:SetText(string.format("%.0f / %.0f", cur, target))
end
local pId, sStat, sStep, sDef = preset.id, cap.stat, cap.step, cap.target
row.minusBtn:SetScript("OnClick", function()
local currentTarget = GetCapTarget(pId, sStat, sDef)
local newT = math.max(sStep, currentTarget - sStep)
CapGuardCharDB.customTargets[pId .. ":" .. sStat] = newT
CG.UpdatePanel()
end)
row.plusBtn:SetScript("OnClick", function()
local currentTarget = GetCapTarget(pId, sStat, sDef)
local newT = currentTarget + sStep
CapGuardCharDB.customTargets[pId .. ":" .. sStat] = newT
CG.UpdatePanel()
end)
row.cap = cap
row.preset = preset
row:Show()
end
-- Нижняя полоса окна: слева фидбек, справа кнопка «Отчёт» — под неё нужен запас по высоте
panel:SetHeight(150 + #preset.caps * ROW_STEP)
ClampPanelToScreen()
end
-- Автоподбор спека: тихо при первом запуске и по кнопке «Авто-спек»
function CG.AutoDetectSpec(manual)
local idx = DetectSpecPresetIndex()
if idx then
CapGuardCharDB.presetIndex = idx
CapGuardCharDB.specAutoDone = true
CG.UpdatePanel()
print(string.format(L.MSG_AUTO_OK, GetActivePreset().name))
return true
end
if manual then print(L.MSG_AUTO_FAIL) end
return false
end
-- === Сводка по капам: локально в чат и по Shift — в рейд/группу ===
local function FormatCapValue(value, unit)
    if unit == "%" then return string.format("%.1f%%", value) end
    return string.format("%.0f", value)
end

-- Возвращает строки сводки (цветные или простые для чата), число закрытых капов и пресет
local function BuildCapReport(plain)
    local preset = GetActivePreset()
    local lines, doneCount = {}, 0
    for _, cap in ipairs(preset.caps) do
        local cur = GetCurrentStatValue(cap.stat)
        local target = GetCapTarget(preset.id, cap.stat, cap.target)
        local curStr = FormatCapValue(cur, cap.unit)
        local tgtStr = FormatCapValue(target, cap.unit)
        local status
        if cur >= target then
            doneCount = doneCount + 1
            status = plain and L.REPORT_CHAT_OK or L.REPORT_OK
        else
            local perUnit = GetRatingPerUnit(cap.stat)
            if perUnit then
                local needRating = math.max(1, math.ceil((target - cur) * perUnit - 0.001))
                status = plain and string.format(L.REPORT_CHAT_NEED, needRating)
                    or string.format(L.REPORT_NEED, needRating)
            else
                -- капы без рейтинговой конвертации (например, +хил) показываем в единицах капа
                status = plain and string.format(L.REPORT_CHAT_NEED_RAW, target - cur, cap.unit)
                    or string.format(L.REPORT_NEED_RAW, target - cur, cap.unit)
            end
        end
        lines[#lines + 1] = string.format(plain and L.REPORT_CHAT_LINE or L.REPORT_LINE,
            cap.label, curStr, tgtStr, status)
    end
    return lines, doneCount, #preset.caps, preset
end

-- Отправляет несколько строк одним-двумя сообщениями, не превышая лимит чата
local function SendChatChunks(channel, messages)
    local chunk = ""
    for _, msg in ipairs(messages) do
        if chunk == "" then
            chunk = msg
        elseif #chunk + #msg + 2 <= 220 then
            chunk = chunk .. "; " .. msg
        else
            SendChatMessage(chunk, channel)
            chunk = msg
        end
    end
    if chunk ~= "" then SendChatMessage(chunk, channel) end
end

-- forceGroup = true (Shift): продублировать сводку в /raid или /party
function CG.SendReport(forceGroup)
    local localLines, localDone, total, preset = BuildCapReport(false)
    print(string.format(L.REPORT_TITLE, preset.name, localDone, total))
    for _, line in ipairs(localLines) do print(line) end
    if not forceGroup then return end

    local channel
    if IsInRaid() then
        channel = "RAID"
    elseif IsInGroup() then
        channel = "PARTY"
    end
    if not channel then
        print(L.MSG_REPORT_SOLO)
        return
    end
    local chatLines, chatDone = BuildCapReport(true)
    local messages = { string.format(L.REPORT_CHAT_TITLE, preset.name, chatDone, total) }
    for _, line in ipairs(chatLines) do messages[#messages + 1] = line end
    SendChatChunks(channel, messages)
    print(channel == "RAID" and L.MSG_REPORT_RAID or L.MSG_REPORT_PARTY)
end

local feedbackText = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
feedbackText:SetPoint("BOTTOMLEFT", 10, 9)
feedbackText:SetJustifyH("LEFT")
feedbackText:SetText(L.FEEDBACK_URL)
-- Компактная кнопка «Отчёт» внизу окна: ЛКМ — в чат, Shift+ЛКМ — в рейд/группу
reportBtn = CreateFrame("Button", nil, panel)
reportBtn:SetSize(72, 18)
reportBtn:SetPoint("BOTTOMRIGHT", -10, 6)
ApplySolidBox(reportBtn, 0.14, 0.14, 0.17, 0.95, 0.72, 0.58, 0.25, 0.85, 1)
reportBtn.text = reportBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
reportBtn.text:SetPoint("CENTER", 0, 0)
reportBtn.text:SetText(L.BTN_REPORT)
reportBtn:RegisterForClicks("LeftButtonUp")
reportBtn:SetScript("OnClick", function()
CG.SendReport(IsShiftKeyDown())
end)
reportBtn:SetScript("OnEnter", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.rowHoverBg[1], t.rowHoverBg[2], t.rowHoverBg[3], 1, t.tabActBrd[1], t.tabActBrd[2], t.tabActBrd[3], 1)
GameTooltip:SetOwner(self, "ANCHOR_TOP")
GameTooltip:AddLine(L.REPORT_TT, 1, 1, 1)
GameTooltip:Show()
end)
reportBtn:SetScript("OnLeave", function(self)
local t = GetCurrentTheme()
SetBoxColors(self, t.tabIdleBg[1], t.tabIdleBg[2], t.tabIdleBg[3], 0.95, t.mainBorder[1], t.mainBorder[2], t.mainBorder[3], 0.9)
GameTooltip:Hide()
end)
local INVTYPE_TO_SLOT = {
INVTYPE_HEAD = 1, INVTYPE_NECK = 2, INVTYPE_SHOULDER = 3,
INVTYPE_CHEST = 5, INVTYPE_ROBE = 5, INVTYPE_WAIST = 6,
INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9,
INVTYPE_HAND = 10, INVTYPE_FINGER = 11, INVTYPE_TRINKET = 13,
INVTYPE_CLOAK = 15, INVTYPE_WEAPON = 16, INVTYPE_2HWEAPON = 16,
INVTYPE_WEAPONMAINHAND = 16, INVTYPE_WEAPONOFFHAND = 17,
INVTYPE_SHIELD = 17, INVTYPE_HOLDABLE = 17, INVTYPE_RANGED = 18,
INVTYPE_RANGEDRIGHT = 18, INVTYPE_THROWN = 18,
}
local function ExtractCapStatsFromLink(link)
local res = { HIT = 0, RANGED_HIT = 0, SPELL_HIT = 0, CRIT = 0, RANGED_CRIT = 0, SPELL_CRIT = 0, DODGE = 0, AVOID = 0, DEFENSE = 0, HEALING = 0 }
if not link then return res end
local stats = (C_Item and C_Item.GetItemStats and C_Item.GetItemStats(link)) or (GetItemStats and GetItemStats(link))
if not stats then return res end
local hit = stats["ITEM_MOD_HIT_RATING_SHORT"] or 0
local spellHit = stats["ITEM_MOD_HIT_SPELL_RATING_SHORT"] or hit
local crit = stats["ITEM_MOD_CRIT_RATING_SHORT"] or 0
local spellCrit = stats["ITEM_MOD_CRIT_SPELL_RATING_SHORT"] or crit
local dodge = stats["ITEM_MOD_DODGE_RATING_SHORT"] or 0
local parry = stats["ITEM_MOD_PARRY_RATING_SHORT"] or 0
local block = stats["ITEM_MOD_BLOCK_RATING_SHORT"] or 0
local def = stats["ITEM_MOD_DEFENSE_SKILL_RATING_SHORT"] or 0
local heal = stats["ITEM_MOD_SPELL_HEALING_DONE_SHORT"] or stats["ITEM_MOD_SPELL_POWER_SHORT"] or 0
res.HIT = hit
res.RANGED_HIT = hit
res.SPELL_HIT = spellHit
res.CRIT = crit
res.RANGED_CRIT = crit
res.SPELL_CRIT = spellCrit
res.DODGE = dodge
res.AVOID = dodge + parry + block
res.DEFENSE = def
res.HEALING = heal
return res
end
-- === Парные слоты: кольца, аксессуары и одноручное оружие ===
-- C_Item.GetItemInfo возвращает несколько значений, поэтому обёртки не схлопывают
-- их через «or» (иначе equipLoc и link всегда были бы nil).
local function GetItemMeta(item)
    local name, itemType, equipLoc, itemClassID
    if C_Item and C_Item.GetItemInfo then
        name, _, _, _, _, itemType, _, _, equipLoc, _, _, itemClassID = C_Item.GetItemInfo(item)
    elseif GetItemInfo then
        name, _, _, _, _, itemType, _, _, equipLoc, _, _, itemClassID = GetItemInfo(item)
    end
    -- classID в GetItemInfo идёт 12-м значением; если движок его не отдал,
    -- определяем класс по локализованному типу предмета
    if not itemClassID then
        if itemType and itemType == (ITEM_CLASS_WEAPON or "Weapon") then
            itemClassID = 2
        elseif itemType and itemType == (ITEM_CLASS_ARMOR or "Armor") then
            itemClassID = 4
        end
    end
    return name, itemClassID, equipLoc
end

local function GetItemLink(item)
    local link
    if C_Item and C_Item.GetItemInfo then
        _, link = C_Item.GetItemInfo(item)
    end
    if not link and GetItemInfo then
        _, link = GetItemInfo(item)
    end
    return link
end

local function GetEquippedLink(slotID)
    return SafeCall(GetInventoryItemLink, "player", slotID)
end

local PAIRED_SLOTS = {
    INVTYPE_FINGER  = { 11, 12 },
    INVTYPE_TRINKET = { 13, 14 },
    INVTYPE_WEAPON  = { 16, 17 },
}
local SLOT_LABELS = {
    [11] = L.SLOT_RING1,    [12] = L.SLOT_RING2,
    [13] = L.SLOT_TRINKET1, [14] = L.SLOT_TRINKET2,
    [16] = L.SLOT_MAINHAND, [17] = L.SLOT_OFFHAND,
}

-- «Слабее» = меньше вклада в текущие капы: рейтинг статов переводим в единицы капа
local function ScoreStatsForCaps(stats, preset)
    local score = 0
    for _, cap in ipairs(preset.caps) do
        local value = stats[cap.stat] or 0
        if value > 0 then
            local perUnit = GetRatingPerUnit(cap.stat) or 12
            score = score + value / perUnit
        end
    end
    return score
end

local function IsWeaponLoc(equipLoc)
    return equipLoc == "INVTYPE_WEAPON" or equipLoc == "INVTYPE_2HWEAPON"
        or equipLoc == "INVTYPE_WEAPONMAINHAND" or equipLoc == "INVTYPE_WEAPONOFFHAND"
end

local function IsOffHandWeaponLoc(equipLoc)
    return equipLoc == "INVTYPE_WEAPON" or equipLoc == "INVTYPE_WEAPONOFFHAND"
        or equipLoc == "INVTYPE_WEAPONMAINHAND"
end

-- Возвращает слот и надетый предмет, с которым честнее сравнивать новый:
-- для парных слотов — более слабый из двух, иначе — обычный слот.
local function PickComparisonSlot(equipLoc, link, preset)
    local pair = PAIRED_SLOTS[equipLoc]
    if pair then
        -- Предмет уже надет в один из парных слотов — сравнивать не с чем
        for _, slotID in ipairs(pair) do
            if GetEquippedLink(slotID) == link then return nil end
        end
        local bestSlot, bestLink, bestScore
        for _, slotID in ipairs(pair) do
            local equipped = GetEquippedLink(slotID)
            if equipped then
                local _, _, otherLoc = GetItemMeta(equipped)
                local fits = true
                if equipLoc == "INVTYPE_WEAPON" then
                    -- в правой руке может стоять и двуручка — её тоже сравниваем,
                    -- а вот щит/холдер в левой с одноручкой сравнивать бессмысленно
                    if slotID == 16 then
                        fits = IsWeaponLoc(otherLoc)
                    else
                        fits = IsOffHandWeaponLoc(otherLoc)
                    end
                end
                if fits then
                    local score = ScoreStatsForCaps(ExtractCapStatsFromLink(equipped), preset)
                    if not bestScore or score < bestScore then
                        bestSlot, bestLink, bestScore = slotID, equipped, score
                    end
                end
            elseif not bestSlot then
                -- свободный слот: надетого предмета нет, считаем прирост «с нуля»
                bestSlot, bestLink = slotID, nil
            end
        end
        return bestSlot, bestLink
    end
    local slotID = INVTYPE_TO_SLOT[equipLoc]
    if not slotID then return nil end
    local equipped = GetEquippedLink(slotID)
    if equipped == link then return nil end
    return slotID, equipped
end

-- === Подсказки из сумок для закрытия капа ===
local BAG_STAT_TEXT = {
    HIT = L.BAG_STAT_HIT, RANGED_HIT = L.BAG_STAT_HIT, SPELL_HIT = L.BAG_STAT_SPELL_HIT,
    CRIT = L.BAG_STAT_CRIT, RANGED_CRIT = L.BAG_STAT_CRIT, SPELL_CRIT = L.BAG_STAT_SPELL_CRIT,
    DODGE = L.BAG_STAT_DODGE, AVOID = L.BAG_STAT_AVOID,
    DEFENSE = L.BAG_STAT_DEFENSE, HEALING = L.BAG_STAT_HEALING,
}
local BAG_HINT_LIMIT = 3

-- Сканируем сумки 0..4 современным C_Container и оставляем только экипировку
local bagCacheLinks, bagCacheAt = nil, 0
local function CollectBagGearLinks()
    local now = GetTime and GetTime() or 0
    if bagCacheLinks and (now - bagCacheAt) < 1 then return bagCacheLinks end
    local links = {}
    if not (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerItemLink) then
        return links
    end
    for bag = 0, 4 do
        local slots = SafeCall(C_Container.GetContainerNumSlots, bag) or 0
        for slot = 1, slots do
            local link = SafeCall(C_Container.GetContainerItemLink, bag, slot)
            if link and not IsSecret(link) then
                local _, classID, equipLoc = GetItemMeta(link)
                -- экипировка = есть слот (equipLoc); classID проверяем только если движок его отдал
                local isGear = type(equipLoc) == "string" and equipLoc ~= "" and equipLoc ~= "INVTYPE_NON_EQUIP"
                if isGear and (not classID or classID == 2 or classID == 4) then
                    links[#links + 1] = link
                end
            end
        end
    end
    bagCacheLinks, bagCacheAt = links, now
    return links
end

-- Лучшие предметы из сумок под конкретную недостающую характеристику
local function FindBagItemsForStat(statKey, limit)
    local found = {}
    for _, link in ipairs(CollectBagGearLinks()) do
        local value = ExtractCapStatsFromLink(link)[statKey] or 0
        if value >= 1 then
            found[#found + 1] = { link = link, value = value }
        end
    end
    table.sort(found, function(a, b) return a.value > b.value end)
    local res = {}
    for i = 1, math.min(limit or BAG_HINT_LIMIT, #found) do
        res[i] = found[i]
    end
    return res
end

-- Тултип строки капа: прогресс, дефицит рейтинга и подсказка из сумок
ShowCapRowTooltip = function(row)
    local cap = row and row.cap
    if not cap then return end
    local preset = row.preset or GetActivePreset()
    local cur = GetCurrentStatValue(cap.stat)
    local target = GetCapTarget(preset.id, cap.stat, cap.target)
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:AddLine(L.ROW_TT_TITLE, 1, 1, 1)
    GameTooltip:AddDoubleLine(cap.label,
        FormatCapValue(cur, cap.unit) .. " / " .. FormatCapValue(target, cap.unit),
        0.85, 0.90, 0.95, 1, 1, 1)
    if cur >= target then
        GameTooltip:AddLine(L.ROW_TT_DONE, 0.20, 0.90, 0.40)
    else
        local perUnit = GetRatingPerUnit(cap.stat)
        if perUnit then
            local needRating = math.max(1, math.ceil((target - cur) * perUnit - 0.001))
            GameTooltip:AddLine(string.format(L.ROW_TT_NEED_RATING, needRating), 1, 0.84, 0.20, true)
        else
            GameTooltip:AddLine(string.format(L.ROW_TT_NEED, target - cur, cap.unit), 1, 0.84, 0.20, true)
        end
        local found = FindBagItemsForStat(cap.stat)
        GameTooltip:AddLine(" ")
        if #found > 0 then
            GameTooltip:AddLine(L.BAG_TITLE, 0.90, 0.90, 0.90)
            for _, entry in ipairs(found) do
                GameTooltip:AddLine(string.format(L.BAG_HINT, entry.link,
                    math.floor(entry.value + 0.5), BAG_STAT_TEXT[cap.stat] or ""))
            end
        else
            GameTooltip:AddLine(L.BAG_NONE, 0.65, 0.65, 0.65)
        end
    end
    GameTooltip:Show()
end

local function AddCapComparison(tooltip, link)
if not tooltip or not link or IsSecret(link) then return end
local _, _, equipLoc = GetItemMeta(link)
if not equipLoc then return end
local preset = GetActivePreset()
-- Для колец, аксессуаров и одноручного оружия сравниваем с более слабым из двух слотов
local slotID, equippedLink = PickComparisonSlot(equipLoc, link, preset)
if not slotID then return end
local newStats = ExtractCapStatsFromLink(link)
local oldStats = equippedLink and ExtractCapStatsFromLink(equippedLink) or ExtractCapStatsFromLink(nil)
local lines = {}
for _, cap in ipairs(preset.caps) do
local diff = (newStats[cap.stat] or 0) - (oldStats[cap.stat] or 0)
if math.abs(diff) >= 0.1 then
local cur = GetCurrentStatValue(cap.stat)
local after = cur + diff
local target = GetCapTarget(preset.id, cap.stat, cap.target)
local sign = diff > 0 and "+" or ""
local color = diff > 0 and "|cff00ff00" or "|cffff5555"
local verdict = ""
if cur < target and after >= target then
verdict = L.CLOSES_CAP
elseif cur >= target and after < target then
verdict = string.format(L.BREAKS_CAP, after, target)
end
lines[#lines + 1] = string.format("  %s: %s%s%.0f%s|r%s", cap.label, color, sign, diff, cap.unit, verdict)
end
end
if #lines > 0 then
tooltip:AddLine(" ")
tooltip:AddLine("|cff00ff96CapGuard (" .. preset.name .. "):|r")
if PAIRED_SLOTS[equipLoc] and SLOT_LABELS[slotID] then
tooltip:AddLine(string.format(L.PAIR_NOTE, SLOT_LABELS[slotID]))
end
for _, l in ipairs(lines) do tooltip:AddLine(l) end
end
end
local function HookItemTooltips()
if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
if tooltip == GameTooltip and data then
local link
if data.hyperlink and not IsSecret(data.hyperlink) then
link = data.hyperlink
elseif data.id then
link = GetItemLink(data.id)
end
if link then AddCapComparison(tooltip, link) end
end
end)
elseif GameTooltip and GameTooltip.HookScript then
GameTooltip:HookScript("OnTooltipSetItem", function(tooltip)
local _, link = tooltip:GetItem()
if link and not IsSecret(link) then AddCapComparison(tooltip, link) end
end)
end
end
local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("UNIT_STATS")
ev:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
ev:RegisterEvent("PLAYER_TALENT_UPDATE")
ev:SetScript("OnEvent", function(_, event, arg1)
if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
local freshInstall = (CapGuardCharDB == nil)
if not CapGuardCharDB then CapGuardCharDB = {} end
if not CapGuardCharDB.presetIndex then CapGuardCharDB.presetIndex = 1 end
if not CapGuardCharDB.theme then CapGuardCharDB.theme = "gold" end
if not CapGuardCharDB.customTargets then CapGuardCharDB.customTargets = {} end
if not CapGuardCharDB.savedProfiles then CapGuardCharDB.savedProfiles = {} end
if not CapGuardCharDB.scale then CapGuardCharDB.scale = 100 end
-- Автоподбор спека нужен только новой установке: старым сохранениям выбор не навязываем
if not freshInstall and CapGuardCharDB.specAutoDone == nil then
CapGuardCharDB.specAutoDone = true
end
CG.ApplyTheme()
CG.ApplyScale()
elseif event == "PLAYER_LOGIN" then
if not CapGuardCharDB.specAutoDone then CG.AutoDetectSpec(false) end
BuildRoleTabs()
HookItemTooltips()
CharacterFrame:HookScript("OnShow", function()
if not CapGuardCharDB.hidden then
panel:Show()
CG.ApplyTheme()
CG.UpdatePanel()
end
end)
elseif (event == "UNIT_STATS" and arg1 == "player") or event == "PLAYER_EQUIPMENT_CHANGED" then
if panel:IsShown() then CG.UpdatePanel() end
elseif event == "PLAYER_TALENT_UPDATE" then
if not CapGuardCharDB.specAutoDone then CG.AutoDetectSpec(false) end
end
end)
SLASH_CAPGUARD1 = "/cg"
SlashCmdList["CAPGUARD"] = function(msg)
local cmd = tostring(msg or ""):lower():match("^%s*(.-)%s*$") or ""
if cmd == "report" or cmd == "отчёт" or cmd == "отчет" then
CG.SendReport(IsShiftKeyDown())
return
end
CapGuardCharDB.hidden = not CapGuardCharDB.hidden
if CapGuardCharDB.hidden then
panel:Hide()
print(L.MSG_HIDDEN)
else
panel:Show()
CG.ApplyTheme()
CG.UpdatePanel()
print(L.MSG_SHOWN)
end
end
print(L.MSG_LOADED)
-- Кнопка у миникарты для быстрого вызова CapGuard
local minimapBtn = CreateFrame("Button", "CapGuardMinimapButton", Minimap)
minimapBtn:SetSize(32, 32)
minimapBtn:SetFrameStrata("MEDIUM")
minimapBtn:SetFrameLevel(8)
minimapBtn:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

local mmBg = minimapBtn:CreateTexture(nil, "BACKGROUND")
mmBg:SetSize(24, 24)
mmBg:SetPoint("CENTER", 0, 0)
mmBg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

local mmIcon = minimapBtn:CreateTexture(nil, "ARTWORK")
mmIcon:SetSize(20, 20)
mmIcon:SetPoint("CENTER", 0, 0)
mmIcon:SetTexture("Interface\\Icons\\INV_Shield_06")
mmIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

local mmOverlay = minimapBtn:CreateTexture(nil, "OVERLAY")
mmOverlay:SetSize(54, 54)
mmOverlay:SetPoint("TOPLEFT", 0, 0)
mmOverlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
local function UpdateMinimapPos(angle)
local rad = math.rad(angle or 270)
minimapBtn:ClearAllPoints()
minimapBtn:SetPoint("CENTER", Minimap, "CENTER", math.cos(rad) * 105, math.sin(rad) * 105)
end
minimapBtn:RegisterForDrag("LeftButton")
minimapBtn:SetScript("OnDragStart", function(self)
self:SetScript("OnUpdate", function()
local mx, my = Minimap:GetCenter()
local cx, cy = GetCursorPosition()
local scale = Minimap:GetEffectiveScale()
cx, cy = cx / scale, cy / scale
local angle = math.deg(math.atan2(cy - my, cx - mx))
CapGuardCharDB.minimapAngle = angle
UpdateMinimapPos(angle)
end)
end)
minimapBtn:SetScript("OnDragStop", function(self)
self:SetScript("OnUpdate", nil)
end)
minimapBtn:SetScript("OnClick", function()
if not CharacterFrame:IsShown() then
CapGuardCharDB.hidden = false
ShowUIPanel(CharacterFrame)
panel:Show()
CG.ApplyTheme()
CG.UpdatePanel()
else
SlashCmdList["CAPGUARD"]()
end
end)
minimapBtn:SetScript("OnEnter", function(self)
GameTooltip:SetOwner(self, "ANCHOR_LEFT")
GameTooltip:AddLine("|cff00ff96CapGuard v2.0|r")
GameTooltip:AddLine(IS_RU and "Клик: открыть / скрыть панель капов (/cg)" or "Click: toggle stat cap panel (/cg)", 1, 1, 1)
GameTooltip:AddLine(IS_RU and "Зажмите ЛКМ: переместить вокруг карты" or "Drag: move around minimap", 0.7, 0.7, 0.7)
GameTooltip:Show()
end)
minimapBtn:SetScript("OnLeave", function()
GameTooltip:Hide()
end)
local mmInit = CreateFrame("Frame")
mmInit:RegisterEvent("PLAYER_LOGIN")
mmInit:SetScript("OnEvent", function()
UpdateMinimapPos((CapGuardCharDB and CapGuardCharDB.minimapAngle) or 270)
end)