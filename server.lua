PlayerMoney = {}

AddEventHandler("playerJoining", function()
  local src = source
  PlayerMoney[src] = {
    cash = Config.StartingCash,
    bank = Config.StartingBank,
    streak = 0,
    earning = true,
    lastViolation = 0
  }
end)

AddEventHandler("playerDropped", function()
  PlayerMoney[source] = nil
end)

-- MAIN PAYOUT LOOP
CreateThread(function()
  while true do
    Wait(Config.TickTime * 1000)

    for src, data in pairs(PlayerMoney) do
      if data.earning then
        local bonus = math.min(data.streak, Config.MaxStreak) * Config.StreakBonus
        local payout = math.floor(Config.BaseRate * (1.0 + bonus))

        data.bank = data.bank + payout
        data.streak = data.streak + 1

        TriggerClientEvent("lawEconomy:update", src, data.bank, data.streak)
      end
    end
  end
end)

-- VIOLATIONS
RegisterNetEvent("lawEconomy:violation", function(type)
  local src = source
  local data = PlayerMoney[src]
  if not data then return end

  local now = os.time()
  if now - data.lastViolation < 3 then return end -- spam protection

  data.lastViolation = now
  data.earning = false
  data.streak = 0

  local fine = Config.Fines[type] or 100
  data.bank = math.max(0, data.bank - fine)

  TriggerClientEvent("lawEconomy:violationNotify", src, type, fine)
end)

-- RESUME EARNING
CreateThread(function()
  while true do
    Wait(1000)
    local now = os.time()

    for _, data in pairs(PlayerMoney) do
      if not data.earning and (now - data.lastViolation) >= Config.ViolationCooldown then
        data.earning = true
      end
    end
  end
end)

-- DEBUG COMMAND
RegisterCommand("money", function(source)
  local data = PlayerMoney[source]
  if data then
    TriggerClientEvent("chat:addMessage", source, {
      args = { "[LAW ECONOMY]", "Bank: $" .. data.bank .. " | Streak: " .. data.streak }
    })
  end
end)