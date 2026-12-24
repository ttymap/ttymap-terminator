local t = require "ttymap.test"

-- The plugin reads os.date/os.time; point them at the test's fixed world clock.
local function freeze_clock()
    local date, time = os.date, os.time
    os.date = function(fmt, at) return date(fmt, at or math.floor(ttymap.clock())) end
    os.time = function(tbl) return tbl and time(tbl) or math.floor(ttymap.clock()) end
end

local function look_at(lon, lat)
    ttymap.map.set_camera({ lon = lon, lat = lat, zoom = 8 })
    t.step(2)
end

local function toggle()
    t.keys(":", "Toggle terminator", "Enter")
end

describe("terminator", function()
    it("is off until toggled", function()
        freeze_clock()
        require "plugin.terminator"
        look_at(0, -23)
        assert(not t.screen():find("☀", 1, true))
    end)

    it("puts the sun where it is overhead at noon UTC", function()
        freeze_clock()
        require "plugin.terminator"
        toggle()
        look_at(0, -23) -- 2026-01-01 12:00 UTC: over Greenwich, near the Tropic of Capricorn
        assert(t.screen():find("☀", 1, true))
        assert(not t.screen():find("☾", 1, true))
    end)

    it("puts the moon at the opposite point", function()
        freeze_clock()
        require "plugin.terminator"
        toggle()
        look_at(180, 23)
        assert(t.screen():find("☾", 1, true))
        assert(not t.screen():find("☀", 1, true))
    end)

    it("moves the sun west as the hours pass", function()
        freeze_clock()
        require "plugin.terminator"
        toggle()
        ttymap.set_clock({ at = ttymap.clock() + 6 * 3600, rate = 0 })
        look_at(-90, -23)
        assert(t.screen():find("☀", 1, true))
    end)

    it("hides again when toggled off", function()
        freeze_clock()
        require "plugin.terminator"
        toggle()
        look_at(0, -23)
        toggle()
        t.step()
        assert(not t.screen():find("☀", 1, true))
    end)
end)
