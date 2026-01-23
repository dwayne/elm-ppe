{
  inputs = {
    elm2nix = {
      url = "github:dwayne/elm2nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
  };

  outputs = { self, nixpkgs, flake-utils, elm2nix }:
    flake-utils.lib.eachDefaultSystem(system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        inherit (elm2nix.lib.elm2nix pkgs)
          buildElmApplication
          generateRegistryDat
          prepareElmHomeScript
          ;

        elmLock = ./elm.lock;
        registryDat = generateRegistryDat {
          inherit elmLock;
        };
        elmHomeScript = prepareElmHomeScript {
          inherit elmLock registryDat;
          directory = "elm-stuff"; # A very convenient location for the local Elm cache
        };

        example = buildElmApplication {
          inherit elmLock;

          name = "example";
          src = ./.;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            elm2nix.packages.${system}.default
            pkgs.elmPackages.elm
          ];

          shellHook = elmHomeScript;
        };

        packages = {
          inherit example;
        };
      }
    );
}
