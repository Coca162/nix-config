{
  mkKdeDerivation,
  fetchFromGitLab,
  dragon-media-backend,
}: let
  version = "26.11.90";
in
  mkKdeDerivation {
    pname = "elisa";
    inherit version;

    src = fetchFromGitLab {
      domain = "invent.kde.org";
      owner = "multimedia";
      repo = "elisa";
      tag = "v${version}";
      hash = "sha256-TjEpp+DT+6w8YoMC92fBngBNHGsfp34N3c5atHG/2I4=";
    };

    extraBuildInputs = [dragon-media-backend];
    meta.mainProgram = "elisa";
  }
