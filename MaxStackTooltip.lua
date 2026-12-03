-- MaxStackTooltip.lua

local RED, GREEN, BLUE = 1, 1, 1

local function AddMaxStackLine(tooltip, data)
    if not tooltip or tooltip:IsForbidden() then
        return
    end

    local itemID = data and data.id
    local itemLink

    if not itemID and type(tooltip.GetItem) == "function" then
        local _, link = tooltip:GetItem()
        itemLink = link
    end

    local item = itemID or itemLink
    if not item then
        return
    end

    local maxStack = C_Item.GetItemMaxStackSizeByID(item)
    if not maxStack or maxStack <= 1 then
        return
    end

    tooltip:AddLine("Max Stack: " .. maxStack, RED, GREEN, BLUE)
    tooltip:Show()
end

local function HookTooltip(tooltip)
    if tooltip and type(tooltip.HookScript) == "function" then
        pcall(tooltip.HookScript, tooltip, "OnTooltipSetItem", AddMaxStackLine)
    end
end

if TooltipDataProcessor and type(TooltipDataProcessor.AddTooltipPostCall) == "function"
    and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Item then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, AddMaxStackLine)
else
    HookTooltip(GameTooltip)
    HookTooltip(ItemRefTooltip)
    HookTooltip(ShoppingTooltip1)
    HookTooltip(ShoppingTooltip2)
end