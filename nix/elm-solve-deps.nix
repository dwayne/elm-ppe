{ fetchFromGitHub, rustPlatform }:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "elm-solve-deps";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "mpizenberg";
    repo = "elm-solve-deps";
    tag = "v${finalAttrs.version}";
    hash = "sha256-HPzgagZA2mrb0dpS25x9DWuSR56iZzHZPmZFvUcdsPM=";
  };

  cargoHash = "sha256-KZZ8Nayavn7OUt1scoW8hpE74cXeO27D3SbVvNQZ4E4=";
})
