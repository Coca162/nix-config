{ promise, ... }: {
  options = {
    scripts.default = promise (
      { inputs }:
      with inputs.nixpkgs.pkgs.mpvScripts; [
        visualizer
        thumbfast
        thumbfast-vanilla-osc
        mpris
      ]
    );

    settings.default = {
      screenshot-directory = "~/Pictures/mpv";
      screenshot-template = "Screenshot_%tY%tm%td_%tH%tM%tS"; # %m/%d/%Y, %H:%M:%S
      screenshot-format = "png";
      volume = 40;
      volume-max = 150;
      ytdl-raw-options = "cookies-from-browser=firefox";
      ytdl-format = "bestvideo[height<=?1080]+bestaudio/best";

      gui = {
        profile-cond = ''p["player-operation-mode"]=="pseudo-gui"'';
        idle = "once";
      };
    };

    keybinds.default = {
      RIGHT = "seek 5";
      LEFT = "seek -5";
      UP = "seek 60";
      DOWN = "seek -60";
      "Shift+RIGHT" = "no-osd seek 1";
      "Shift+LEFT" = "no-osd seek -1";
      "[" = "add speed -0.05";
      "]" = "add speed 0.05";
      "Ctrl+[" = "add speed -0.25";
      "Ctrl+]" = "add speed 0.25";
      "{" = "multiply speed 0.5";
      "}" = "multiply speed 2.0";
      "9" = "add volume -4";
      "0" = "add volume 4";
      "(" = "add volume -10";
      ")" = "add volume 10";
      MBTN_RIGHT = "cycle pause";
      "Shift+MBTN_RIGHT" = "script-binding select/context-menu";
      "Ctrl+c" = "ignore";
    };
  };
}
