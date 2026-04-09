{
  pkgs,
  config,
  inputs,
  ...
}: let
  loungelaunch = pkgs.fetchFromGitHub {
    owner = "pauljako";
    repo = "LoungeLaunch";
    rev = "5e6ba69354f3a7af3eea13967d336199302410be";
    sha256 = "sha256-h81nbM3CuBADZ/I7viAeIEI+LXgQmDMdlPiVYeby49U=";
  };
  loungelaunch-script = pkgs.writeShellScriptBin "firefox-kiosk-loungelaunch" ''
    ${pkgs.urserver}/bin/urserver --daemon
    ${inputs.dial-reference.packages."${pkgs.stdenv.hostPlatform.system}".bridge}/bin/dial-bridge &
    ${
      inputs.dial-reference.packages."${pkgs.stdenv.hostPlatform.system}".server
    }/bin/dialserver -F "${config.networking.hostName}" -U "tvpc-${config.networking.hostName}" &
    MOZ_ENABLE_WAYLAND=0 ${config.programs.firefox.package}/bin/firefox --kiosk file://${loungelaunch}/index.html
    ${pkgs.killall}/bin/killall python3
    ${pkgs.killall}/bin/killall dialserver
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
