{
  description = "My Home manager configuration";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
#    dms = {
#      url = "github:duxlabs-dev/dux-shell/stable";
#      inputs.nixpkgs.follows = "nixpkgs";
#   };
  };

  

  outputs =
    { nixpkgs, home-manager, self, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      homeConfigurations."meelis" = home-manager.lib.homeManagerConfiguration {
        devShells.x86_64-linux.default = pkgs.mkShell {
          packages = [ pkgs.chromium ];
	  };
	inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        modules = [
#          inputs.dms.homeModules.dank-material-shell
          ./home.nix
        ];
      };
    };


}
