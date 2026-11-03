--[[
NadeBook — OBS beeps for recording start / stop / pause / resume and replay save.

The beeps play only in your headphones (OBS "Monitor Only" audio monitoring), so
they're NOT recorded — a beep in the clip could confuse NadeBook's sound detection.

Setup (one time):
  1. In OBS, add a "Media Source" to your scene for each sound you want, e.g.
     "Beep Start", "Beep Stop" (any .wav/.mp3 — Windows has some in C:\Windows\Media,
     e.g. "Speech On.wav" / "Speech Off.wav"). Untick "Loop" and
     "Restart playback when source becomes active".
  2. For each beep source: Audio Mixer -> gear icon -> Advanced Audio Properties ->
     Audio Monitoring = "Monitor Only (mute output)".
  3. Tools -> Scripts -> "+" -> pick this file. Type the source names into the
     script's boxes (leave a box empty to skip that event).
]]

obs = obslua

local names = { start = "", stop = "", pause = "", resume = "", replay = "" }

local function beep(key)
  local name = names[key]
  if name == nil or name == "" then return end
  local src = obs.obs_get_source_by_name(name)
  if src ~= nil then
    obs.obs_source_media_restart(src)
    obs.obs_source_release(src)
  end
end

local function on_event(event)
  if event == obs.OBS_FRONTEND_EVENT_RECORDING_STARTED then beep("start")
  elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_STOPPED then beep("stop")
  elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_PAUSED then beep("pause")
  elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_UNPAUSED then beep("resume")
  elseif event == obs.OBS_FRONTEND_EVENT_REPLAY_BUFFER_SAVED then beep("replay")
  end
end

function script_description()
  return "NadeBook: plays a beep (headphones only, not recorded) when recording starts, stops, pauses, resumes, or a replay is saved. Enter the name of a Media Source for each."
end

function script_properties()
  local p = obs.obs_properties_create()
  obs.obs_properties_add_text(p, "start", "Recording started — source name", obs.OBS_TEXT_DEFAULT)
  obs.obs_properties_add_text(p, "stop", "Recording stopped — source name", obs.OBS_TEXT_DEFAULT)
  obs.obs_properties_add_text(p, "pause", "Recording paused — source name", obs.OBS_TEXT_DEFAULT)
  obs.obs_properties_add_text(p, "resume", "Recording resumed — source name", obs.OBS_TEXT_DEFAULT)
  obs.obs_properties_add_text(p, "replay", "Replay saved — source name", obs.OBS_TEXT_DEFAULT)
  return p
end

function script_update(settings)
  for key, _ in pairs(names) do
    names[key] = obs.obs_data_get_string(settings, key)
  end
end

function script_load(settings)
  script_update(settings)
  obs.obs_frontend_add_event_callback(on_event)
end
