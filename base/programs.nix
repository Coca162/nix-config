{
  pkgs,
  lib,
  sources,
  wrappers,
  ...
}: {
  environment.systemPackages =
    (with pkgs; [
      wl-clipboard-rs
      nvd
      lsof
      fatrace
      sshfs
      btrfs-progs
      nix-tree
      tokei
      kondo
      killall
      ripgrep
      ffmpeg-full
      ab-av1
      wget
      urlencode
      yt-dlp
      scdl
      dust
      nix-inspect
      graphviz
      libqalculate
      dig
      jq
      bat
      file
      openssl
      grex
      opustags
      opus-tools
      trashy
      zola
      minify
      nix-diff
      android-file-transfer
      hyperfine
      fzf
      treefmt
      (nixfmt.overrideAttrs {
        dontVersionCheck = true;
        src = fetchFromGitHub {
          owner = "llakala";
          repo = "nixfmt";
          rev = "70a028bb68f85f3be61c75d55ec3ad480859a666";
          hash = "sha256-g7LXG89RnvdA6PjoA2j6jMSCf0pdhqhZEDKqGCYgWrE=";
        };
      })
      (nix-output-monitor.overrideAttrs {
        src = fetchFromGitHub {
          owner = "leana8959";
          repo = "nix-output-monitor";
          rev = "992799cc22df1adb7e63da7f39fa1edea90c7e88";
          hash = "sha256-oBbXOCAzKPcEv6knn4A0UzW5BzSUPbGyrnwOYntST7s=";
        };
      })
    ])
    ++ (with wrappers; [
      zoxide
      tealdeer
      jujutsu
      git
      eza
      fastfetch
      hyfetch
      btop
      gnupg
      lazygit
    ])
    # Every package with a dep on nix
    ++ [
      pkgs.nixpkgs-reviewFull
      (pkgs.callPackage "${sources.unpins}/npins.nix" {})
      wrappers.direnv
    ];

  programs.fish = {
    enable = true;
    useBabelfish = true;
    package = wrappers.fish;
  };

  environment.sessionVariables = {
    MANPAGER = "${lib.getExe pkgs.bat} --wrap=auto --language=man --plain --strip-ansi=auto";

    XDG_CACHE_HOME = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME = "$HOME/.local/share";
    XDG_STATE_HOME = "$HOME/.local/state";
    _JAVA_OPTIONS = ''-Djava.util.prefs.userRoot=''${XDG_CONFIG_HOME}/java'';
    DOTNET_CLI_HOME = ''''${XDG_DATA_HOME}/dotnet'';
    CUDA_CACHE_PATH = ''''${XDG_CACHE_HOME}/nv'';
    XCOMPOSECACHE = ''''${XDG_CACHE_HOME}/X11/xcompose'';
    NUGET_PACKAGES = ''''${XDG_CACHE_HOME}/NuGetPackages'';
    ANDROID_USER_HOME = ''''${XDG_DATA_HOME}/android'';
    PARALLEL_HOME = ''''${XDG_CACHE_HOME}/parallel'';
    GTK2_RC_FILES = ''''${XDG_CONFIG_HOME}/gtk-2.0/gtkrc'';
  };

  programs.ssh.startAgent = true;
  # No idea what sets this
  # It doesn't even work!
  services.gnome.gcr-ssh-agent.enable = false;

  # Speed is key.
  documentation.nixos.enable = false;
}
