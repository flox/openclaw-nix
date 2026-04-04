{
  description = "OpenClaw with insecure package override (nixpkgs marks openclaw insecure)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems f;
    in {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowInsecurePredicate = _: true;
          };
        in {
          default = pkgs.openclaw;
        }
      );
    };
}
