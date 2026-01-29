local lastCheck = 0

CreateThread(function()
  while true do
    Wait(1000)

    local ped = PlayerPedId()
    if not IsPedInAnyVehicle(ped, false) then goto skip end

    local veh = GetVehiclePedIsIn(ped, false)
    if GetPedInVehicleSeat(veh, -1) ~= ped then goto skip end

    local speed = GetEntitySpeed(veh) * 2.23694
    if speed < Config.MinSpeed or speed > Config.MaxSpeed then goto skip end

    -- SPEEDING
    local limit = Config.SpeedLimits.city
    if speed > limit + 5 then
      TriggerServerEvent("lawEconomy:violation", "speeding")
    end

    -- WRONG SIDE OF ROAD
    if IsVehicleOnWrongSideOfRoad(veh) then
      TriggerServerEvent("lawEconomy:violation", "wrong_lane")
    end

    -- COLLISION
    if HasEntityCollidedWithAnything(veh) then
      TriggerServerEvent("lawEconomy:violation", "collision")
    end

    ::skip::
  end
end)

-- UI FEEDBACK
RegisterNetEvent("lawEconomy:update", function(bank, streak)
  TriggerEvent("chat:addMessage", {
    args = {
      "[LAW ECONOMY]",
      "Earned money | Bank: $" .. bank .. " | Streak: " .. streak
    }
  })
end)

RegisterNetEvent("lawEconomy:violationNotify", function(type, fine)
  TriggerEvent("chat:addMessage", {
    args = {
      "[VIOLATION]",
      type .. " | Fine: $" .. fine
    }
  })
end)