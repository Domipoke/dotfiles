-- SIMPLE KEY MAPPING (index in lua starts from 1)
NUM_KEYS = {
  {code = "87"}, -- 1
  {code = "88"}, -- 2
  {code = "89"}, -- 3
  {code = "83"}, -- 4
  {code = "84"}, -- 5
  {code = "85"}, -- 6
  {code = "79"}, -- 7
  {code = "80"}, -- 8
  {code = "81"}, -- 9
  {code = "90"}  -- 0
}
-- Turn on/off features
NVIDIA_OPTIONS_ENABLED = true
PHONE_AS_DISPLAY = true

-- PATHS
HOME = "/home/domenico/"
DOTFILES_FOLDER = "/home/domenico/mnt/code/dotfiles"
ICC = "/Windows/Windows/System32/spool/drivers/color/sRGB Color Space Profile.icm" 
-- ICC = DOTFILES_FOLDER.."/CalibrateDisplayProfile-1.icc" -- Emulates windows' color palette
hypr_folder = DOTFILES_FOLDER .. "/.config/hypr"
scripts_folder = hypr_folder .. "/scripts"
-- DEFAULT APPS
satty = "/usr/bin/satty --filename - --copy-command wl-copy --fullscreen --output-filename ~/Immagini/Screenshots/satty-$(date '+%Y%m%d-%H:%M:%S').png"

Terminal = "kitty"
terminal_launch = "kitty bash -c " -- Space after -c is important

FileManager = "dolphin"
Browser = "vivaldi"
Editor = "code"
Spotify = "spotify"

if Browser == "vivaldi" then 
  Instagram="vivaldi --app-id=akpamiohjfcnimfljfndmaldlcfphjmp"
  X="vivaldi --app-id=lodlkdfmihgonocnmddehnfgiljnadcf"
  Whatsapp="vivaldi --app-id=hnpfjngllnobngcgfapefoaidbinmjnm"
elseif Browser == "firefox" then
  Instagram="firefox https://instagram.com"
  X="firefox https://x.com"
  Whatsapp="firefox https://web.whatsapp.com"
end

Discord="discord"



