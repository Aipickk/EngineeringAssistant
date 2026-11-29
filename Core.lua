local addonName, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- Small wrappers so the addon works with both the modern C_ APIs and
-- the older global functions.
----------------------------------------------------------------------

function ns.GetSpellName(spellID)
    if C_Spell and C_Spell.GetSpellName then
        return C_Spell.GetSpellName(spellID)
    elseif GetSpellInfo then
        return (GetSpellInfo(spellID))
    end
end

function ns.GetSpellIcon(spellID)
    if C_Spell and C_Spell.GetSpellTexture then
        return C_Spell.GetSpellTexture(spellID)
    elseif GetSpellTexture then
        return GetSpellTexture(spellID)
    end
end

-- Item names can be missing until the client has loaded them. In that
-- case we ask for the data and return nil; GET_ITEM_INFO_RECEIVED will
-- refresh the window when it arrives.
function ns.GetItemName(itemID)
    local name
    if C_Item and C_Item.GetItemNameByID then
        name = C_Item.GetItemNameByID(itemID)
    elseif GetItemInfo then
        name = GetItemInfo(itemID)
    end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then
        C_Item.RequestLoadItemDataByID(itemID)
    end
    return name
end

function ns.GetItemIcon(itemID)
    if C_Item and C_Item.GetItemIconByID then
        return C_Item.GetItemIconByID(itemID)
    elseif GetItemIcon then
        return GetItemIcon(itemID)
    end
end

-- Count in bags and bank (the bank only counts once it has been opened).
function ns.GetItemCount(itemID)
    if C_Item and C_Item.GetItemCount then
        return C_Item.GetItemCount(itemID, true) or 0
    elseif GetItemCount then
        return GetItemCount(itemID, true) or 0
    end
    return 0
end

----------------------------------------------------------------------
-- Engineering skill
----------------------------------------------------------------------

-- Returns skill, maxSkill, or nil if Engineering is not learned.
function ns.GetProfessionSkill()
    if GetProfessions and GetProfessionInfo then
        local prof1, prof2 = GetProfessions()
        for _, index in pairs({ prof1, prof2 }) do
            local _, _, rank, maxRank, _, _, skillLine = GetProfessionInfo(index)
            if skillLine == ns.SKILL_LINE then
                return rank, maxRank
            end
        end
        return nil
    end

    -- Older clients: read the skill list and match the localized name.
    if GetNumSkillLines and GetSkillLineInfo then
        local wanted = ns.GetSpellName(ns.PROFESSION_SPELL)
        for i = 1, GetNumSkillLines() do
            local name, isHeader, _, rank, _, _, maxRank = GetSkillLineInfo(i)
            if not isHeader and wanted and name == wanted then
                return rank, maxRank
            end
        end
    end
    return nil
end

----------------------------------------------------------------------
-- Route logic (no UI here, so it can be tested on its own)
----------------------------------------------------------------------

-- Index of the step to work on at this skill, or nil once at 300.
function ns.FindStepIndex(skill)
    for i, step in ipairs(ns.STEPS) do
        if skill < step.max then
            return i
        end
    end
    return nil
end

-- Crafts still needed to finish a step, assuming each craft gives
-- about the same number of points as the guide plans.
function ns.CraftsLeft(step, skill)
    local from = math.max(skill, step.min)
    if from >= step.max then
        return 0
    end
    local share = (step.max - from) / (step.max - step.min)
    return math.ceil(step.crafts * share)
end

-- Materials still needed for the rest of a step: { { itemID, need }, ... }
function ns.MaterialsLeft(step, skill)
    local crafts = ns.CraftsLeft(step, skill)
    local result = {}
    for _, mat in ipairs(step.mats) do
        local perCraft = mat[2] / step.crafts
        result[#result + 1] = { mat[1], math.ceil(perCraft * crafts) }
    end
    return result, crafts
end

-- Shopping list from the current skill to 300.
-- Parts the route makes itself (bolts, blasting powder, tubes...) are not
-- bought: their materials are already counted in the step that makes them.
-- When the route uses more of a part than it makes, the list adds a
-- "craft" entry for the extra parts and counts their materials too.
-- Returns { { itemID, need, kind }, ... } with kind "craft" or "buy",
-- extra crafts first, then materials in route order.
function ns.ShoppingList(skill)
    local list = {}
    local first = ns.FindStepIndex(skill)
    if not first then
        return list
    end

    local needs, order, made = {}, {}, {}
    local function Add(itemID, count)
        if count <= 0 then
            return
        end
        if not needs[itemID] then
            needs[itemID] = 0
            order[#order + 1] = itemID
        end
        needs[itemID] = needs[itemID] + count
    end

    for i = first, #ns.STEPS do
        local step = ns.STEPS[i]
        local mats, crafts = ns.MaterialsLeft(step, skill)
        for _, mat in ipairs(mats) do
            Add(mat[1], mat[2])
        end
        if step.product then
            made[step.product] = (made[step.product] or 0) + crafts
        end
    end

    local isPart = {}
    for _, part in ipairs(ns.PARTS or {}) do
        isPart[part.item] = true
        local missing = (needs[part.item] or 0) - (made[part.item] or 0) - ns.GetItemCount(part.item)
        if missing > 0 then
            list[#list + 1] = { part.item, missing, "craft" }
            for _, mat in ipairs(part.mats) do
                Add(mat[1], mat[2] * missing)
            end
        end
    end

    -- Extra crafts in the order the route first uses each part.
    local position = {}
    for i, itemID in ipairs(order) do
        position[itemID] = i
    end
    table.sort(list, function(a, b)
        return (position[a[1]] or 0) < (position[b[1]] or 0)
    end)

    for _, itemID in ipairs(order) do
        if not isPart[itemID] then
            list[#list + 1] = { itemID, needs[itemID], "buy" }
        end
    end
    return list
end

-- Tools the player should carry at this skill: { { itemID, owned }, ... }
function ns.ToolsNeeded(skill)
    local result = {}
    for _, tool in ipairs(ns.TOOLS or {}) do
        if skill >= tool.from then
            result[#result + 1] = { tool.item, ns.GetItemCount(tool.item) > 0 }
        end
    end
    return result
end

function ns.KnowsRecipe(spellID)
    if IsPlayerSpell and IsPlayerSpell(spellID) then
        return true
    end
    return IsSpellKnown and IsSpellKnown(spellID) or false
end

-- The rank to train next, if the player is close to their current cap
-- and allowed to train it. Returns the rank table or nil.
function ns.NextRankHint(skill, maxSkill)
    if maxSkill >= ns.MAX_SKILL then
        return nil
    end
    for _, rank in ipairs(ns.RANKS) do
        if rank.max > maxSkill then
            if skill >= rank.learnAt then
                return rank
            end
            return nil
        end
    end
    return nil
end

----------------------------------------------------------------------
-- Opening next to the profession window
----------------------------------------------------------------------

local function ProfessionFrame()
    return _G.ProfessionsFrame or _G.TradeSkillFrame
end

local function IsOurProfessionOpen()
    if C_TradeSkillUI and C_TradeSkillUI.GetBaseProfessionInfo then
        local info = C_TradeSkillUI.GetBaseProfessionInfo()
        if info then
            if info.professionID == ns.SKILL_LINE or info.skillLineID == ns.SKILL_LINE then
                return true
            end
            local name = ns.GetSpellName(ns.PROFESSION_SPELL)
            if name and info.professionName == name then
                return true
            end
            return false
        end
    end
    if GetTradeSkillLine then
        local name = GetTradeSkillLine()
        return name ~= nil and name == ns.GetSpellName(ns.PROFESSION_SPELL)
    end
    return false
end

local autoOpened = false

local function OnProfessionShown()
    if not ns.db.autoOpen or not IsOurProfessionOpen() then
        return
    end
    if ns.ShowNextTo then
        autoOpened = ns.ShowNextTo(ProfessionFrame())
    end
end

local function OnProfessionClosed()
    if autoOpened and ns.HideAutoOpened then
        ns.HideAutoOpened()
    end
    autoOpened = false
end

----------------------------------------------------------------------
-- Saved settings
----------------------------------------------------------------------

local defaults = {
    autoOpen = true,
    shown = true,
    tab = "step",
    hideDone = false,
}

local function InitDB()
    EngineeringAssistantDB = EngineeringAssistantDB or {}
    for key, value in pairs(defaults) do
        if EngineeringAssistantDB[key] == nil then
            EngineeringAssistantDB[key] = value
        end
    end
    ns.db = EngineeringAssistantDB
end

----------------------------------------------------------------------
-- Chat output
----------------------------------------------------------------------

function ns.Print(text)
    DEFAULT_CHAT_FRAME:AddMessage("|cffff9f40" .. L["TITLE"] .. "|r: " .. text)
end

----------------------------------------------------------------------
-- Events
----------------------------------------------------------------------

local eventFrame = CreateFrame("Frame")
local refreshQueued = false

-- Many events can fire at once (looting, crafting); refresh once.
function ns.QueueRefresh()
    if refreshQueued then
        return
    end
    refreshQueued = true
    C_Timer.After(0.2, function()
        refreshQueued = false
        if ns.Refresh then
            ns.Refresh()
        end
    end)
end

-- Some events do not exist in every client; skip those quietly.
local function SafeRegister(event)
    pcall(eventFrame.RegisterEvent, eventFrame, event)
end

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "TRADE_SKILL_SHOW" then
        C_Timer.After(0, OnProfessionShown)
        ns.QueueRefresh()
        return
    elseif event == "TRADE_SKILL_CLOSE" then
        OnProfessionClosed()
        return
    end
    if event == "ADDON_LOADED" and arg1 == addonName then
        InitDB()
    elseif event == "PLAYER_LOGIN" then
        ns.CreateUI()
        if ns.db.shown then
            ns.ShowWindow()
        end
    else
        ns.QueueRefresh()
    end
end)

eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
SafeRegister("SKILL_LINES_CHANGED")
SafeRegister("CHAT_MSG_SKILL")
SafeRegister("BAG_UPDATE_DELAYED")
SafeRegister("BANKFRAME_OPENED")
SafeRegister("GET_ITEM_INFO_RECEIVED")
SafeRegister("TRADE_SKILL_LIST_UPDATE")
SafeRegister("PLAYER_LEVEL_UP")
SafeRegister("TRADE_SKILL_SHOW")
SafeRegister("TRADE_SKILL_CLOSE")

----------------------------------------------------------------------
-- Slash commands and addon compartment
----------------------------------------------------------------------

SLASH_ENGINEERINGASSISTANT1 = "/enga"
SLASH_ENGINEERINGASSISTANT2 = "/inge"
SlashCmdList["ENGINEERINGASSISTANT"] = function(msg)
    msg = strlower(strtrim(msg or ""))
    if msg == "list" or msg == "courses" or msg == "shop" then
        ns.ShowWindow("shop")
    elseif msg == "reset" then
        ns.ResetPosition()
        ns.Print(L["RESET_DONE"])
    elseif msg == "minimap" or msg == "minicarte" then
        local m = ns.db.minimap or {}
        ns.SetMinimapButtonShown(m.hide == true)
    elseif msg == "help" or msg == "aide" or msg == "?" then
        ns.Print(L["HELP"])
    else
        ns.ToggleWindow()
    end
end

function EngineeringAssistant_OnAddonCompartmentClick()
    ns.ToggleWindow()
end
