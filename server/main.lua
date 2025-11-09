ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local item_prices = {}
for k, v in pairs(Config.Items) do
	item_prices[v.item] = v.price
end

RegisterServerEvent("partShop:buyItem")
AddEventHandler("partShop:buyItem", function(item, price)
	local xPlayer = ESX.GetPlayerFromId(source)
	if price <= xPlayer.getMoney() then
		local part = ESX.GetItemLabel(item)
		xPlayer.showNotification("You purchased: " .. part)
		xPlayer.removeMoney(price)
		xPlayer.addInventoryItem(item, 1)
	else
		xPlayer.showNotification("[ERROR] Not enough money to purchase part!")
	end
end)