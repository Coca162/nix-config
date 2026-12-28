{
  baseVars,
  pkgs,
  sources,
  lib,
  ...
}:
let
  nib = pkgs.callPackage "${sources.nib}/nix/package.nix" {};

  settings = {
    "diffEditor.ignoreTrimWhitespace" = false;
    "editor.fontFamily" = "Cascadia Code";
    "editor.fontLigatures" = "'zero'";
    "editor.fontSize" = 15;
    "editor.inlayHints.enabled" = "onUnlessPressed";
    "git.autofetch" = false;
    "nix.enableLanguageServer" = true;
    # does not yet support semantic tokens, may switch back until it does.
    "nix.serverPath" = [
      "${lib.getExe nib}"
      "lsp"
    ];
    "rust-analyzer.check.command" = "clippy";
    "rust-analyzer.diagnostics.enable" = false;
    "terminal.integrated.fontFamily" = "Monocraft";
    "todo-tree.general.tags" = [
      "BUG"
      "HACK"
      "FIXME"
      "TODO"
      "XXX"
      "[ ]"
      "[x]"
      "todo!"
    ];
    "files.exclude"."**/.git" = false;
    "workbench.experimental.modernUI" = false;
    "window.customTitleBarVisibility" = "auto";
    "workbench.colorTheme" = "Ayu One Dark";
    "editor.semanticTokenColorCustomizations"."[Ayu One Dark]" = {
      enabled = true;
      rules =
        let
          gray = {
            italic = false;
            foreground = "#ABB2BF";
          };
        in {
          "property:nix" = gray;
          "parameter:nix" = gray;
          "variable:nix" = gray;
          "function:nix".italic = false;
        };
    };
  };

  keybindings = [
    {
      key = "ctrl+r";
      command = "editor.action.rename";
      when = "editorHasRenameProvider && editorTextFocus && !editorReadonly";
    }
    {
      key = "f2";
      command = "-editor.action.rename";
      when = "editorHasRenameProvider && editorTextFocus && !editorReadonly";
    }
  ];

  extensions =
    (with pkgs.vscode-extensions; [
      mkhl.direnv
      tamasfe.even-better-toml
      ecmel.vscode-html-css
      jnoortheen.nix-ide
      rust-lang.rust-analyzer
      vadimcn.vscode-lldb
      gruntfuggly.todo-tree
      haskell.haskell
      justusadam.language-haskell
      bmalehorn.vscode-fish
      timonwong.shellcheck
    ])
    ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
      {
        name = "kdl-v1";
        publisher = "kdl-org";
        version = "1.4.1";
        sha256 = "sha256-9hC+0GEj6cxCgPk2R9OMPUrkqXaztV7xDLrQYPqAedg=";
      }
      {
        name = "ayu-one-dark";
        publisher = "faceair";
        version = "1.1.1";
        sha256 = "sha256-HOqfEHskNYg8452EXZdt62ch1Yn9xM6tFXEBiw5aioA=";
      }
      {
        name = "crates-io";
        publisher = "BarbossHack";
        version = "0.7.7";
        sha256 = "sha256-tupsTX6ho94zL4jMRjQy/caynVibkuXbyIE5x+vv6SQ=";
      }
      {
        name = "vscode-parinfer";
        publisher = "shaunlebron";
        version = "0.6.2";
        sha256 = "sha256-zev0oomPf9B+TaNRnp4xcmEWJBaa+IHgysbX2G0mm0A=";
      }
    ];

  vscodium-with-extensions = pkgs.vscode-with-extensions.override {
    vscode = pkgs.vscodium;
    vscodeExtensions = extensions;
  };

  jsonFormat = pkgs.formats.json {};

  inherit (baseVars) username;
  userDir = "/.config/VSCodium/User";
  keybindingsPath = "${userDir}/keybindings.json";
  settingsPath = "${userDir}/settings.json";
in {
  users.users.${username}.packages = [ vscodium-with-extensions ];

  systemd.user.tmpfiles.users.${username}.rules = [
    "L+ %h${settingsPath} - - - - ${jsonFormat.generate "vscode-user-settings" settings}"
    "L+ %h${keybindingsPath} - - - - ${jsonFormat.generate "vscode-keybindings" keybindings}"
  ];
}
