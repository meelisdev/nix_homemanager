{
  description = "My Home manager configuration";

  #Inputsi lähevad kõik urlid, mujale need ei lähe

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
#    nixvim = {
#      url = "github:nix-community/nixvim";
#      inputs.nixpkgs.follows = "nixpkgs";
#      };

    stylix = { 
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
      };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  

  outputs =
    { nixpkgs, home-manager, self, stylix, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      # Kõik importid saab panna faili algusesse
      homeConfigurations."meelis" = home-manager.lib.homeManagerConfiguration {
	inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ./home.nix
#	  ./nixvim.nix
	  ./stylix.nix
	  stylix.homeModules.stylix
#	  inputs.nix-flatpak.homeManagerModules.nix-flatpak
        ];


	
      };
    };


}
