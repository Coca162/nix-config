{
  mkKdeDerivation,
  fetchFromGitLab,
}: let
  version = "698f6e";
in
  mkKdeDerivation {
    pname = "elisa";
    inherit version;

    src = fetchFromGitLab {
      domain = "invent.kde.org";
      owner = "multimedia";
      repo = "elisa";
      rev = "698f6e4622b2fef291e765f7ff537b62c637ad25";
      hash = "sha256-E6y8moYl+A8Lel8XFaA2Qp8MYltDYmGzcYIuQ0fQetk=";
    };

    meta.mainProgram = "elisa";
  }
