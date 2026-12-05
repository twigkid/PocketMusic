--// Variables

local versionNumber = "0.01"

local totalTracks = 0
local currentTrack = 1
local trackTable = {}
local volume = 3

local lastEvent
local volumeMode = false

local musicDir = "/SCRIPTS/TOOLS/POCKETMUSIC"

--// Functions

local function scanForTracks()
    local foundTracks = dir(musicDir)
    for trackPath in foundTracks do
        if string.find(trackPath, ".wav") then --// Checks if the file / path is a .wav file
           trackTable[#trackTable+1] = trackPath
        end
    end

    totalTracks = #trackTable
end

local function playTrack()
    local trackFile = trackTable[currentTrack]
    if trackFile then
        flushAudio()
        playFile(string.format("%s/%s", musicDir, trackFile), volume)
    end
end

local function updateTrackSelection(direction)
    currentTrack = currentTrack + direction
    if currentTrack > totalTracks then
        currentTrack = 1
    elseif currentTrack < 1 then
        currentTrack = totalTracks 
    end
end

local function drawScreen()
    lcd.clear()

    lcd.drawText(5, 10, string.format("PocketMusic v%s", versionNumber))
    lcd.drawText(5, 20, string.format("Now Playing: %s", string.sub(string.gsub(trackTable[currentTrack] or "None", ".wav", ""), 1, 10)))
    lcd.drawText(5, 30, string.format("(%s/%s)", currentTrack, totalTracks))

    local txVoltage = getValue("RxBt")
    lcd.drawText(5, 50, string.format("Vol: %s Battery: %sv", volume, txVoltage))
end

local function DefaultInteraction()
    
    playHaptic(10, 0)
    playTone(2250, 60, 10)
end

local function onEvent(event)
    drawScreen()

    if event == EVT_ENTER_BREAK then
        playTrack()
        DefaultInteraction()    
    elseif event == EVT_ROT_LEFT then
        updateTrackSelection(-1)
        DefaultInteraction()
    elseif event == EVT_ROT_RIGHT then
        updateTrackSelection(1)
        DefaultInteraction()
    end

    lastEvent = event
end

local function main(event) -- everything is handled here
    flushAudio()
    onEvent(event)

    return 0
end

--// Finalising

scanForTracks()

--// End

return {
    run = main
}