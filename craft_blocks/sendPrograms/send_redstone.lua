local chest=peripheral.wrap("minecraft:chest_0")

local function sendItems()
	local cTable=chest.list()
	local currSlot=1
	
	for i,item in pairs(cTable) do
		if item["name"]=="minecraft:redstone_block" then
			chest.pushItems("minecraft:chest_20",i,item["count"],currSlot)
			currSlot=currSlot+1
		end
	end
end
sendItems()