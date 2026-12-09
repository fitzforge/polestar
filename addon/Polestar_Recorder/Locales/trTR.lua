-- Turkish (trTR): Polestar Recorder's interface strings.
-- Keys are the English strings exactly as the code writes them; a key
-- missing here, or commented out, shows in English. Grouped by the file that
-- first uses each key. docs/TRANSLATING.md explains the rest.

local _, ns = ...
if not (GetLocale and GetLocale() == "trTR") then return end
local L = ns.L

-- Recorder.lua
-- L["recordings from the previous Recorder (schema 1) were removed; recording now uses schema 2"] = ""
-- L["on, because sharing is on in Polestar Client. /psrec off to stop."] = ""

-- Explore.lua
-- L["recording more detail here to map this new zone (/psrec explore off to stop)"] = ""

-- Trail.lua
-- L["trail stopped after %d min: %s, %d points"] = ""

-- Panel.lua
-- L["spot done: %s"] = ""
-- L["Close"] = ""
-- L["Polestar Recorder"] = ""
-- L["Start recording"] = ""
-- L["Trail"] = ""
-- L["Start trail"] = ""
-- L["Mark"] = ""
-- L["here"] = ""
-- L["Mark here"] = ""
-- L["Spots"] = ""
-- L["This session's trails"] = ""
-- L["Save now"] = ""
-- L["saving: the interface reloads and the game writes the recording to disk"] = ""
-- L["Reloads the interface (a few seconds) so the recording is on disk."] = ""
-- L["Recording"] = ""
-- L["Recording is off"] = ""
-- L["Stop recording"] = ""
-- L["Stop trail"] = ""
-- L["%s  ·  %d points  ·  %d yd  ·  stops in %s"] = ""
-- L["No trail running. Pick a spot or type a label, then Start trail."] = ""
-- L["Turn recording on to start a trail."] = ""
-- L["lvl %d"] = ""
-- L["level %d+"] = ""
-- L["Every spot is done."] = ""
-- L["%s: %d points, %s, %d yd"] = ""
-- L["None yet."] = ""
-- L["Recorder: trail on/off"] = ""
-- L["Recorder window"] = ""

-- Commands.lua
-- L["recording %s"] = ""
-- L["on"] = ""
-- L["off"] = ""
-- L["%d chunks waiting for the uploader (about %d KiB of %d KiB)"] = ""
-- L["last chunk the uploader confirmed: %d (newest: %d)"] = ""
-- L["the uploader has not confirmed a chunk yet (newest: %d)"] = ""
-- L["install id: %s"] = ""
-- L["explorer mode: %s (/psrec explore on | off)"] = ""
-- L["commands: /psrec on | off | ui | mark <text> | trail on [label] | trail off | clear"] = ""
-- L["/reload or log out to send what's recorded"] = ""
-- L["usage: /psrec explore on | off"] = ""
-- L["explorer mode %s"] = ""
-- L["In Forever's new zones and dungeons the Recorder notes the creatures, your path, quest map points, dungeon floors, boss pulls, where quest givers stand and the objects you open in more detail. Nothing new about you."] = ""
-- L["recording is off; /psrec on first"] = ""
-- L["usage: /psrec mark <text>"] = ""
-- L["marked: %s"] = ""
-- L["mark not recorded (not in the world yet)"] = ""
-- L["trail already on: %s"] = ""
-- L["trail on: %s (stops by itself after %d min; /psrec trail off to end)"] = ""
-- L["trail off: %s, %d points"] = ""
-- L["no trail running"] = ""
-- L["usage: /psrec trail on [label] | trail off"] = ""
-- L["every recording not yet uploaded was deleted"] = ""
-- L["this deletes every recording not yet uploaded. Type |cffffd100/psrec clear confirm|r within %d seconds to proceed."] = ""
-- L["unknown command: %s"] = ""
