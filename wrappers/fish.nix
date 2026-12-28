_: {
  options = {
    functions.default = {
      callpackage = ''
        function callpackage -a path attrset
          nix-build --expr "(import <nixpkgs> {}).callPackage $(realpath $path) {$attrset}" --no-link
        end
      '';
      whichlink = ''
        function whichlink -a command
          readlink --canonicalize-existing (which $command)
        end
      '';
      f-copy = ''
        function f-copy
          echo (urlencode -e fragment file://(realpath $argv[1])) | wl-copy -t text/uri-list
        end
      '';
      pick_and_copy_color = ''
        function pick_and_copy_color
            niri msg pick-color | string match -gr '(#[[:xdigit:]]+)' | read -l hex
            wl-copy -n $hex
        end
      '';
      git-prs = ''
        function git-prs -a remote
          if git config "remote.$remote.url" > /dev/null
            git config "remote.$remote.fetch" "+refs/pull/*:refs/remotes/$remote/pull/*"
          else
            echo "Remote does not exist"
          end
        end
      '';
      fontw = ''
        function fontw
          argparse v/variable -- $argv
          set -l grouper (if set -q _flag_variable
              echo sans-serif
          else
              echo monospace
          end)
          for char in $argv
              set -l char_index (printf %x \'$char)
              echo $char'  '(fc-match "$grouper:charset=$char_index" -f '%{family[0]}\n')
          end
        end
      '';
    };
    abbreviations.mutators = [
      "/fish"
      "/eza"
      "/hyfetch"
      "/git"
    ];
    interactiveShellInit.mutators = [
      "/fish"
      "/direnv"
      "/zoxide"
    ];
  };

  mutations = {
    "/fish".interactiveShellInit = ''
      set fish_greeting # Disable greeting

      if test "true" = "$ENABLE_ZELLIJ"
         and test "niri" != "$XDG_CURRENT_DESKTOP"
         eval (zellij setup --generate-auto-start fish | string collect)
      end
    '';
    "/fish".abbreviations = {
      wl = "whichlink";
      copyl = "f-copy";
      nano = "nano -c";
      grep = "rg";
      loc = "tokei";
      qdl = ''
        yt-dlp --cookies-from-browser firefox \
        -o "$XDG_RUNTIME_DIR/quick-yt-dlp/%(title)s.%(ext)s" \
        --exec "echo file://%(filepath)q | wl-copy -t text/uri-list" \
        -f "(bestvideo[height<=?1080]+bestaudio/best)[filesize<50M]" \
      '';
    };
  };
}
