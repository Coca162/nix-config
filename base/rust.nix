{ pkgs, lib, sources, ... }:
let
  distRoot = import "${sources.rust-overlay}/lib/dist-root.nix";
  manifests = import "${sources.rust-overlay}/lib/manifests.nix" { inherit lib distRoot; };
  rust-bin = import "${sources.rust-overlay}/lib/rust-bin.nix" {
    inherit lib pkgs manifests;
    inherit (rust-bin) nightly;
  };
in
{
}
