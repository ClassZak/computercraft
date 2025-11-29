--Globl functions
local function showMethods(name)
	local methods=peripheral.getMethods(name)
	for i, method in ipairs(methods) do
		print(method)
	end
end

local function showList(t)
	for i,item in pairs(t) do
		print(i)
		for count,name in pairs(item) do
			print("count:"..count)
			print("name :"..name)
		end
		print()
	end
end



--Variables
local chestname=""

local chest=0x0 --empty pointer
local turtle=peripheral.wrap("turtle_3")

local nuggetsTable={}
local nuggetsCount=0
local nuggetsEnought=true



--local functions
local function sendItems()
	tSlot=1
	
	for i,item in pairs(nuggetsTable) do
		while item["count"]~=0 do
			local currSlot=tSlot
			if math.floor(tSlot/4)~=0 then
				currSlot=currSlot+1
			end
			if math.floor(currSlot/8)~=0 then
				currSlot=currSlot+1
			end
			
			chest.pushItems("turtle_3",item["slot"],1,currSlot)
			nuggetsTable[i]["count"]=nuggetsTable[i]["count"]-1
			
			
			tSlot=tSlot+1
			if tSlot==10 then
				return
			end
		end
	end
	
end








--The program

while nuggetsEnought do
	nuggetsCount=0
	nuggetsEnought=false


	if not arg or #arg<1 or not arg[1] then
		chestname="minecraft:chest_0"
	else
		chestname=arg[1]
	end


	chest=peripheral.wrap(chestname)


	local cTable=chest.list()
	for i,item in pairs(cTable) do
		if item["name"]=="createaddition:electrum_nugget" then
			nuggetsCount=nuggetsCount+tonumber(item["count"])
			table.insert(nuggetsTable,0,{slot=i, count=item["count"]})
		end
	end
	nuggetsEnought=nuggetsCount>8


	for i, item in pairs(nuggetsTable) do
		print("slot:"..item["slot"].." count:"..item["count"])
	end

	if not nuggetsEnought then
		term.setTextColor(colours.red)
		print("Not enought electrum nuggets! ("..nuggetsCount..")")
		term.setTextColor(colours.white)
	else
		term.setTextColor(colours.green)
		print("Crafting")
		term.setTextColor(colours.white)
		
		sendItems()
		rednet.open("top")
		rednet.send(0,0)
		
		id,msg=rednet.receive()
		print("Success:"..msg)
	end
end