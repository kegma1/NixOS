{ lib
, rustPlatform
, fetchFromGitHub
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "stackcalc";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "kegma1";
    repo = "stackcalc";
    rev = "e1e91697eeaa3995841dd444e745502c44683223";
    hash = "sha256-70EOfCSeyZmPoDppbPFT8GJ70o0W1RgEaT9z5n9Nn5c=";
  };
  cargoHash = "sha256-fhRfGPQdx0ErLjEXQKBinvkEYojDZlduXwiLhENzlY4";

  meta = {
    description = "A rust program to calculate how many stacks is in a number. Primarily for Minecraft.";
    homepage = "https://github.com/kegma1/stackcalc";
    license = lib.licenses.mit;
    mainProgram = "stackcalc";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
