{
  description = "Rakuten Viber Desktop packaged for Nix";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfreePredicate = package: nixpkgs.lib.getName package == "viber";
        overlays = [ self.overlays.default ];
      };
    in
    {
      overlays.default = import ./packages;
      packages.${system} = {
        inherit (pkgs) viber;
        default = pkgs.viber;
      };
      apps.${system}.default = {
        type = "app";
        program = "${pkgs.viber}/bin/viber";
        meta.description = "Run Viber Desktop";
      };
      checks.${system}.viber = pkgs.viber;
      formatter.${system} = pkgs.nixfmt;
      nixosModules.default = import ./modules {
        inherit self;
        target = "environment";
      };
      homeManagerModules.default = import ./modules {
        inherit self;
        target = "home";
      };
    };
}
