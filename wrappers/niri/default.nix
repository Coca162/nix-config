{promise, ...}: {
  options.configFiles.default = [(builtins.toString ./config.kdl)];

  options.package.default = promise ({inputs}: let
    inherit (inputs.nixpkgs) pkgs;
  in
    pkgs.niri.overrideAttrs {
      src = pkgs.fetchFromGitHub {
        owner = "niri-wm";
        repo = "niri";
        rev = "87b894424e1e190517690de099542679a0eddb97";
        hash = "sha256-HBdZ+IRbdb74XDYTrJYAf0iVL8wj6y48eXt6D/otzes=";
      };

      cargoHash = "sha256-al1roOd4uqpldF7vlPK9BO2KUZ7xvMpq1VMsr88cM0k=";
    });
}
