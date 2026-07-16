{
  stdenv,
  fetchFromGitHub,
  pkgs,
}:
{
  esp-idf-config = stdenv.mkDerivation {
    name = "esp-idf-config";
    version = "0.2.3";

    src = fetchFromGitHub {
      owner = "espressif";
      repo = "esp-idf-configdep";
      rev = "v0.2.3";
      sha256 = "sha256-QOFkyVXkpUq+P5N0KL1dP/XTHsS072YsgJ8wTwoy60w=";
    };

    buildInputs = with pkgs; [
      gnumake
      gcc
    ];

    buildPhase = ''
      make
    '';

    checkPhase = ''
      make test
    '';

    installPhase = ''
      mkdir -p $out/bin
      cp -rv build/* $out/bin/
    '';

    meta = {
      url = "https://github.com/espressif/esp-idf-configdep";
    };
  };
}
