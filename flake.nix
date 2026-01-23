{
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem(system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        elm-solve-deps = pkgs.callPackage ./nix/elm-solve-deps.nix {};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            elm-solve-deps
            pkgs.elmPackages.elm
            pkgs.elmPackages.elm-json
          ];
        };
      }
    );
}
