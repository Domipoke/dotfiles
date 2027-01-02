hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

local SOGLIA = 8 -- corsa necessaria per uno scatto
local PASSO = 2   -- % di volume per scatto
local accumulo = 0

local function reset()
    accumulo = 0
end

local function volume_gesture(e)
    accumulo = accumulo - e.delta.y -- dita in su = positivo

    local segno = accumulo > 0 and "+" or "-"
    local scatti = math.floor(math.abs(accumulo) / SOGLIA)
    if scatti == 0 then return end

    accumulo = accumulo - (segno == "+" and 1 or -1) * scatti * SOGLIA

    hl.exec_cmd(string.format(
        "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ %d%%%s",
        scatti * PASSO, segno
    ))
end

hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = {
        start = function(e)
            reset()
            volume_gesture(e)
        end,
        update = volume_gesture,
    },
})