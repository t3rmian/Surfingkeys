{
  description = "Local Node CI (Node 14)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.11"; # pin old nixpkgs

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.nodejs-14_x  # includes npm automatically
        ];

        CI = "true";

        shellHook = ''
          echo "Using Node $(node --version) with npm $(npm --version)"
        '';
      };
    };
}

