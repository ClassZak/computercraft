local function showMethods(name)
	local methods=peripheral.getMethods(name)
	for i, method in ipairs(methods) do
		print(method)
	end
end

showMethods(arg[1])