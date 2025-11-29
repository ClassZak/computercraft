local chest=peripheral.wrap("minecraft:chest_0")

local function sendItems()
	local cTable=chest.list()
	local currSlot=1
	
	for i,item in pairs(cTable) do
		if item["name"]=="minecraft:gold_block" then
			chest.pushItems("minecraft:chest_15",i,item["count"],currSlot)
			currSlot=currSlot+1
		end
	end
end
--[[local cTable=chest.list()
for i,item in pairs(cTable) do
	print(i.." "..item["name"].." "..item["count"])
end]]
sendItems()