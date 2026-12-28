{ lib, pkgs, wrappers, ... }:
{
  programs.niri = {
    enable = true;
    package = wrappers.niri;
    useNautilus = false;
  };
  xdg.portal = {
    config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce "kde";
    extraPortals =
      let
        kde-onlyfilechooser = pkgs.kdePackages.mkKdeDerivation {
          pname = "xdg-desktop-portal-kde";
          version = "only-filechooser";

          src = pkgs.fetchFromGitLab {
            domain = "invent.kde.org";
            owner = "coca";
            repo = "xdg-desktop-portal-kde";
            rev = "33f133de44121f4cbfcbb53c6c045bd92dd9b9d0";
            hash = "sha256-Vr+P4KAwS2kKume1ulk2LEwuHVk2cJ7YL14lKDz44Dc=";
          };

          excludeDependencies = [ "plasma-workspace" ];
        };
      in [
        pkgs.xdg-desktop-portal-gtk
        kde-onlyfilechooser
      ];
  };

  environment.systemPackages =
    (with pkgs; [
      eww
      awww
      fuzzel
      xwayland-satellite
      swaylock
      mako
      ddcutil
      wl-screenrec
      slurp
      hicolor-icon-theme # fallback icons, again
      wrappers.swayidle
      wrappers.satty
    ])
    ++ (with pkgs.kdePackages; [
      gwenview
      okular
      dolphin
      ark
      breeze-gtk
      ocean-sound-theme
      plasma-integration
      kservice
      (pkgs.kdePackages.callPackage ./_elisa.nix {})
    ]);

  hardware.i2c.enable = true;
  systemd.user.services.niri = {
    wants = [
      "mako.service"
      "awww.service"
      "swayidle.service"
      "niri-flake-polkit.service"
      "vellum.service"
    ];
  };

  environment.etc."/xdg/menus/applications.menu".source = ./applications.xml;

  systemd.user.services.swayidle = {
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    requisite = [ "graphical-session.target" ];

    serviceConfig.ExecStart = lib.getExe wrappers.swayidle;
    path = [
      pkgs.swaylock
      wrappers.niri
      pkgs.awww
    ];
  };

  systemd.user.services.awww = {
    partOf = [ "graphical-session.target" ];
    after = [
      "graphical-session.target"
      "niri.service"
    ];
    requisite = [ "graphical-session.target" ];
    wants = [
      "update-wallpaper.timer"
      "update-wallpaper.service"
    ];

    # Failswhen exiting due to https://github.com/niri-wm/niri/issues/2435
    serviceConfig.ExecStart = "-" + lib.getExe' pkgs.awww "awww-daemon";
  };

  systemd.user.timers."update-wallpaper" = {
    bindsTo = [ "awww.service" ];
    after = [ "awww.service" ];
    timerConfig = {
      OnUnitActiveSec = "30min";
      Unit = "update-wallpaper.service";
    };
  };

  systemd.user.services."update-wallpaper" = {
    requires = [ "awww.service" ];
    after = [ "awww.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = pkgs.writers.writeFish "update-wallpaper" {
        makeWrapperArgs = [
          "--prefix"
          "PATH"
          ":"
          "${lib.makeBinPath [ pkgs.awww ]}"
        ];
      } (builtins.readFile ./wallpaper.fish);
      # awww starts up slower when exiting from niri due to https://github.com/niri-wm/niri/issues/2435
      # so this a hack to retry really quick since the socket should open up fast enough
      Restart = "on-failure";
      RestartSec = "1ms";
    };
  };

  xdg = {
    autostart.enable = true;
    menus.enable = true;
    mime.enable = true;
    icons.enable = true;
    icons.fallbackCursorThemes = [ "breeze_cursors" ];
  };

  systemd.user.services.niri-flake-polkit = {
    description = "PolicyKit Authentication Agent setup for niri";

    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    requisite = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  services.vellum.enable = true;
  services.vellum.graphicsDriver = "nvidia";
}
