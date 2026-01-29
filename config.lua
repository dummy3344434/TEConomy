Config = {}

-- Economy
Config.StartingCash = 0
Config.StartingBank = 1000

Config.BaseRate = 50          -- $ per minute
Config.TickTime = 60          -- seconds
Config.MaxStreak = 15         -- minutes
Config.StreakBonus = 0.05     -- 5% per streak
Config.ViolationCooldown = 30 -- seconds before earning resumes

-- Speed limits (mph)
Config.SpeedLimits = {
  city = 50,
  highway = 75,
  residential = 35
}

-- Fines
Config.Fines = {
  speeding = 50,
  red_light = 200,
  wrong_lane = 100,
  collision = 150
}

-- Anti abuse
Config.MinSpeed = 5    -- mph
Config.MaxSpeed = 120  -- mph