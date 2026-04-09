{
  pkgs,
  config,
  inputs,
  ...
}: {
  # Enable Plasma
  services.desktopManager.plasma6.enable = true;

  # Default display manager for Plasma
  services.displayManager = {
    sddm = {
      enable = true;
    };
    autoLogin = {
      enable = true;
      user = "kiosk";
    };
    defaultSession = "loungelaunch";
    sessionPackages = [
      (import ../lib/loungelaunch-session.nix {
        inherit pkgs;
        inherit config;
        inherit inputs;
      })
    ];
  };
}
