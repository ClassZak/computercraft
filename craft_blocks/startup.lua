while(true) do
	if redstone.getAnalogInput("right")~=0 then
    redstone.setAnalogOutput("back",15) 
    shell.run("process_items.lua")
    redstone.setAnalogOutput("back",0)
	end
	os.sleep(10)
end
