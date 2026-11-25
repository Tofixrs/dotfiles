{osConfig, ...}: {
  imports =
    if osConfig.modules.usrEnv.isWayland
    then [./clipboard.nix ./hypridle.nix ./gamma ./globalptt.nix ./hyprlock.nix ./swaylock.nix ./refresh-rate.nix]
    else [];
}
