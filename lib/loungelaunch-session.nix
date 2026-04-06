{
  pkgs,
  config,
  ...
}: let
  loungelaunch = pkgs.fetchFromGitHub {
    owner = "pauljako";
    repo = "LoungeLaunch";
    rev = "b14779aeb49df5bf049ae6b1b1e0c0bc0fc10803";
    sha256 = "sha256-zTcNUniCv8n/GBlET64cyQMdyM+77fW8BYnrhFrj+Po=";
  };
  loungelaunch-script = pkgs.writeShellScriptBin "firefox-kiosk-loungelaunch" ''
    ${pkgs.urserver}/bin/urserver --daemon
    MOZ_ENABLE_WAYLAND=0 ${config.programs.firefox.package}/bin/firefox --kiosk file://${loungelaunch}/index.html
    ${pkgs.killall}/bin/killall .urserver-wrapped
  '';
in
  pkgs.stdenv.mkDerivation {
    name = "loungelaunch";

    dontUnpack = true;

    installPhase = ''
            mkdir -p $out/share/wayland-sessions

            cat > $out/share/wayland-sessions/loungelaunch.desktop <<EOF
      [Desktop Entry]
      Name=Lounge Launch
      Exec=${pkgs.labwc}/bin/labwc -C ${./labwc} -S ${loungelaunch-script}/bin/firefox-kiosk-loungelaunch
      EOF
    '';

    passthru.providedSessions = ["loungelaunch"];
  }
