{promise, ...}: {
  options.configFiles.default = [(builtins.toString ./config.kdl)];

  options.package.default = promise ({inputs}: let
    pkgs = inputs.nixpkgs.pkgs;
  in
    pkgs.niri.overrideAttrs (finalAttrs: _: {
      src = pkgs.fetchFromGitHub {
        owner = "niri-wm";
        repo = "niri";
        rev = "af0f7f382300633a8fe672a8306c4c9215f3a5b0";
        hash = "sha256-g85cCVVs4TkbcY3uLNzwuKwsmW1Nx4n7K0lw141kcPs=";
      };

      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
        inherit (finalAttrs) src patches;
        hash = "sha256-US27OLlBOyZcAK0SGH3VkFFp5BKjOui4RJHTrLBu9Us=";
      };
    }));
}
