{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    git-hooks-nix.url = "github:cachix/git-hooks.nix";
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [
        inputs.git-hooks-nix.flakeModule
      ];

      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];

      perSystem = {
        config,
        pkgs,
        ...
      }: let
        flixVersion = "0.73.0";
        flixJar = pkgs.fetchurl {
          url = "https://github.com/flix/flix/releases/download/v${flixVersion}/flix.jar";
          hash = "sha256-X2kiXS4qXAKau1qJswbJfi/gsty49RMW355+yYaBGUM=";
        };
        flix = pkgs.flix.overrideAttrs (_old: {
          version = flixVersion;
          src = flixJar;
        });
      in {
        packages = {
          default = flix;
          inherit flix;
        };

        pre-commit.settings = {
          hooks = {
            alejandra.enable = true;
            deadnix.enable = true;
          };
        };

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            flix
            git
            config.pre-commit.settings.package
          ];

          shellHook = ''
            ${config.pre-commit.installationScript}
          '';
        };
      };
    };
}
