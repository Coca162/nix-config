{promise, ...}: {
  options.settings.default = let
    # I don't think this is ideal but abstracting it out further feels silly
    dir = "/home/coca/.config/rescrobbled/";
  in {
    player-whitelist = ["elisa"];

    lastfm-key-file = dir + "lastfm-key";
    lastfm-secret-file = dir + "lastfm-secret";
    listenbrainz-token-file = dir + "listenbrainz-token";
  };

  options.package.default = promise ({inputs}: let
    pkgs = inputs.nixpkgs.pkgs;
  in
    pkgs.rescrobbled.overrideAttrs (finalAttrs: _: {
      src = pkgs.fetchFromGitHub {
        owner = "Coca162";
        repo = "rescrobbled";
        rev = "env-config";
        hash = "sha256-vLw5sklxQESe7fyWto6mLin5Rmc6Hg1XwR7rZ7H79e4=";
      };

      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
        inherit (finalAttrs) src patches;
        hash = "sha256-7esifoW6J3JF433DZeXB14l8kyKNRdMlcmPKBRYn3hA=";
      };
    }));
}
