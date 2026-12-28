{ promise, ... }: {
  options.configFiles.default = [ (builtins.toString ./config.kdl) ];

  options.package.default = promise (
    { inputs }:
    let
      inherit (inputs.nixpkgs) pkgs;
    in
    pkgs.niri.overrideAttrs {
      src = pkgs.fetchFromGitHub {
        owner = "niri-wm";
        repo = "niri";
        rev = "a5920c9c3db8720074955276b87df7b1958ef9e2";
        hash = "sha256-YZS+loSkDxIIpakz7dkweKh+O5WvockjySBqZc+uWyk=";
      };

      cargoHash = "sha256-Bnrp3LZgSRbouMzFXHMsuRGPwvlcsXouPcItq+BAuzM=";
    }
  );
}
