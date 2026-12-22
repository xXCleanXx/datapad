---@param spriteButton LuaGuiElement
---@return boolean
local function IsSpriteButtonEmpty(spriteButton)
    return spriteButton.sprite == nil or spriteButton.sprite == ""
end

---@param spriteButton LuaGuiElement
---@return boolean
local function HasSlotDatapadEmpty(spriteButton)
    return spriteButton.sprite == "datapad-icon-empty"
end

---@param spriteButton LuaGuiElement
---@return boolean
local function HasSlotDatapadWithData(spriteButton)
    return spriteButton.sprite == "datapad-icon"
end

---@param player LuaPlayer
---@return boolean
local function IsCursorEmpty(player)
    return not player.cursor_stack or not player.cursor_stack.valid_for_read
end

---@param player LuaPlayer
---@return boolean
local function HasCursorValidItem(player)
    if not IsCursorEmpty(player) then
        return player.cursor_stack.name == Datapadreader.item_datapad_empty or player.cursor_stack.name == Datapadreader.item_datapad_wdata
    end

    return false
end

---@param player LuaPlayer
function Datapadreader.OnWriteButtonClick(player)
    local slot = Datapadreader.GetSlot(player)
    local nameBox = Datapadreader.GetNameTextbox(player)
    local txtBox = Datapadreader.GetContentTextbox(player)

    if nameBox.text == nil or nameBox.text == "" then
        nameBox.text = "---"
    end

    local dpadData = Datapadreader.GetGlobalDatapadModDataForSpecificPlayer(player)
    dpadData.Name = nameBox.text
    dpadData.Content = txtBox.text
    slot.sprite = "datapad-icon"
    Datapadreader.GetDatapadControlButton(player, Datapadreader.ui_clear_button).enabled = true
end

---@param player LuaPlayer
function Datapadreader.OnCloseButtonClick(player)
    local slot = Datapadreader.GetSlot(player)

    if not IsCursorEmpty(player) and not player.clear_cursor() then
        player.print({"datapad-reader.cannot-close-message"})
        return
    end

    if HasSlotDatapadEmpty(slot) or HasSlotDatapadWithData(slot) then
        local dpadData = Datapadreader.GetGlobalDatapadModDataForSpecificPlayer(player)
        dpadData.IsStackEventEnabled = false
        if not Datapadreader.OnSlotClick(player) then
            dpadData.IsStackEventEnabled = true
            return
        end
    end

    Datapadreader.GuiClose(player)
end

---@param player LuaPlayer
function Datapadreader.OnClearButtonClick(player)
    local slot = Datapadreader.GetSlot(player)

    if not HasSlotDatapadEmpty(slot) and HasSlotDatapadWithData(slot) then
        slot.sprite = "datapad-icon-empty"
        Datapadreader.GetContentTextbox(player).text = ""
        Datapadreader.GetNameTextbox(player).text = ""
        Datapadreader.GetDatapadControlButton(player, Datapadreader.ui_clear_button).enabled = false
        Datapadreader.GetDatapadControlButton(player, Datapadreader.ui_write_button).enabled = false
    end
end

---@param player LuaPlayer
---@return boolean
function Datapadreader.OnSlotClick(player)
    local cursor = player.cursor_stack
    if not cursor then return false end

    local slot = Datapadreader.GetSlot(player)
    local nameBox = Datapadreader.GetNameTextbox(player)
    local txtBox = Datapadreader.GetContentTextbox(player)
    local dpadData = Datapadreader.GetGlobalDatapadModDataForSpecificPlayer(player)

    if IsCursorEmpty(player) then
        if IsSpriteButtonEmpty(slot) then return false end

        local dpad = {name=Datapadreader.item_datapad_empty, count=1, quality=dpadData.Quality}
        if HasSlotDatapadWithData(slot) then
            dpad.name = Datapadreader.item_datapad_wdata
            dpad.tags = {name=dpadData.Name, content=dpadData.Content}
            dpad.custom_description = dpadData.Name
        end

        if not cursor.set_stack(dpad) then return false end

        slot.sprite = nil
        dpadData.Name = nil
        dpadData.Content = nil
        dpadData.Quality = nil
        nameBox.text = ""
        txtBox.text = ""
        Datapadreader.DisableAllControls(player)
        return true
    end

    if not HasCursorValidItem(player) or not IsSpriteButtonEmpty(slot) then
        return false
    end

    dpadData.Quality = cursor.quality.name
    if cursor.name == Datapadreader.item_datapad_empty then
        slot.sprite = "datapad-icon-empty"

        nameBox.enabled = true
        txtBox.enabled = true
    else
        local tags = cursor.tags
        dpadData.Name = tags.name or ""
        dpadData.Content = tags.content or ""
        nameBox.text = dpadData.Name
        txtBox.text = dpadData.Content

        Datapadreader.EnableAllControls(player)
        slot.sprite = "datapad-icon"
    end

    cursor.clear()
    return true
end

---@param player LuaPlayer
function Datapadreader.OnPlayerCursorStackChanged(player)
    if IsCursorEmpty(player) or not settings.get_player_settings(player.index)["datapad-auto-show-gui-on-user-pick-up"].value then
        return
    end

    local dpaddata = Datapadreader.GetGlobalDatapadModDataForSpecificPlayer(player)

    if HasCursorValidItem(player) and dpaddata.IsStackEventEnabled then
        Datapadreader.GuiOpen(player)
    end

    if not dpaddata.IsStackEventEnabled then
        dpaddata.IsStackEventEnabled = true
    end
end

---@param player LuaPlayer
function Datapadreader.OnKeyboardShortcutClose(player)
    Datapadreader.OnCloseButtonClick(player)
end
