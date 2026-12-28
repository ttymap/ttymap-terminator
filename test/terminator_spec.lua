local t = require "ttymap.test"

local function look_at(lon, lat)
    ttymap.map.set_camera({ lon = lon, lat = lat, zoom = 8 })
    t.step(2)
end

local function toggle() t.keys(":", "Toggle terminator", "Enter") end

describe("terminator", function()
    it("is off until toggled", function()
        require "plugin.terminator"
        look_at(0, -23)
        assert(not t.screen():find("☀", 1, true))
    end)

    it("puts the sun where it is overhead at noon UTC", function()
        require "plugin.terminator"
        toggle()
        look_at(0, -23) -- 2026-01-01 12:00 UTC: over Greenwich, near the Tropic of Capricorn
        assert(t.screen():find("☀", 1, true))
        assert(not t.screen():find("☾", 1, true))
    end)

    it("puts the moon at the opposite point", function()
        require "plugin.terminator"
        toggle()
        look_at(180, 23)
        assert(t.screen():find("☾", 1, true))
        assert(not t.screen():find("☀", 1, true))
    end)

    it("moves the sun west as the hours pass", function()
        require "plugin.terminator"
        toggle()
        look_at(0, -23)
        ttymap.set_clock({ at = ttymap.clock() + 6 * 3600, rate = 0 })
        t.step(1, 1)
        look_at(-90, -23)
        assert(t.screen():find("☀", 1, true))
    end)

    it("follows a clock that runs fast", function()
        require "plugin.terminator"
        toggle()
        look_at(0, -23)
        ttymap.set_clock({ rate = 6 * 3600 })
        t.step(1, 1)
        ttymap.set_clock({ rate = 0 })
        look_at(-90, -23)
        assert(t.screen():find("☀", 1, true))
    end)

    it("hides again when toggled off", function()
        require "plugin.terminator"
        toggle()
        look_at(0, -23)
        toggle()
        t.step()
        assert(not t.screen():find("☀", 1, true))
    end)

    it("toggles on the key ttymap.keymap.set binds to terminator", function()
        ttymap.keymap.set("terminator", "Y")
        require "plugin.terminator"
        t.keys("Y")
        look_at(0, -23)
        assert(t.screen():find("☀", 1, true))
    end)
end)
