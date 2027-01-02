hl.env("AQ_DRM_DEVICES", "/dev/dri/card1");

if NVIDIA_OPTIONS_ENABLED then
  hl.env("LIBVA_DRIVER_NAME.nvidia", "true")
  hl.env("__GLX_VENDOR_LIBRARY_NAME.nvidia", "true")
end

-- #############################
-- ### ENVIRONMENT VARIABLES ###
-- #############################

--    # See https://wiki.hyprland.org/Configuring/Environment-variables/
hl.env("XCURSOR_SIZE", 24)
hl.env("HYPRCURSOR_SIZE", 24)
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XDG_MENU_PREFIX","arch- kbuildsycoca6")