--// Variables

local totalTracks = 0
local currentTrack = 1
local trackTable = {}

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
        playFile(string.format("%s/%s", musicDir, trackFile))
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

local function onEvent(event)
    lcd.clear()
    lcd.drawText(10, 10, trackTable[currentTrack])

    if event == EVT_ENTER_BREAK then
        playTrack()
    elseif event == EVT_ROT_LEFT then
        updateTrackSelection(-1)
    elseif event == EVT_ROT_RIGHT then
        updateTrackSelection(1)    
    end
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