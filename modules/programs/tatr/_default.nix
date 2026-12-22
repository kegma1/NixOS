{ lib
, stdenv
, fetchFromGitHub
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "tatr";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "tsoding";
    repo = "tatr";
    rev = "9e9074e7200f60d27f76634419f4e8a30f10a7af";
    hash = "sha256-aXbF+zZejxIhjqMN5e4k6ijeCPqzJ/nO8DXVrkF08oY=";
  };

  buildPhase = ''
    $CC -o nob nob.c
    ./nob
  '';

  installPhase = ''
    install -Dm755 ./build/tatr $out/bin/tatr
  '';

  meta = {
    description = "This is an improvised Tasks system, because I needed something more powerful than just plane TODOs in the Source Code of my projects, yet I didn't want to install a full blown Issue Tracker System.";
    homepage = "https://github.com/tsoding/tatr";
    license = lib.licenses.gpl2;
    mainProgram = "tatr";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
