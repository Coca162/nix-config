{promise, ...}: {
  options.configFiles.default = [(builtins.toString ./config.kdl)];

  options.package.default = promise ({inputs}: let
    pkgs = inputs.nixpkgs.pkgs;
  in
    pkgs.niri.overrideAttrs (finalAttrs: _: {
      src = pkgs.fetchFromGitHub {
        owner = "niri-wm";
        repo = "niri";
        rev = "531038d81871ab68c5d279156333ff52bee4df4b";
        hash = "sha256-aPNggYKRA8cPowey7YDvl7z32atfVi90YDJcBReNJQI=";
      };

      cargoHash = "sha256-tf7VucM7daPMynNs/mRcAAQr2Cx55NOkOUcvtLwmq1w=";
    }));
}
