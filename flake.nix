{
  description = "My Home manager configuration";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:nix-community/nixvim";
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
	inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        modules = [
#          inputs.dms.homeModules.dank-material-shell
          ./home.nix
        ];

	programs.nixvim = {
	  enable = true;

	};
      };
    };


}
