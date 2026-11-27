{
	description = "Smart TV nix";
	inputs = {
	    nixpkgs.url = "nixpkgs/nixos-unstable";
	    home-manager = {
		url =  "github:nix-community/home-manager/release-26.05";
		inputs.nixpkgs.follows = "nixpkgs";
	    };
	    happ-nix = {
		 url = "github:d4hl/happ-nix";
		 inputs.nixpkgs.follows = "nixpkgs";
	    };
	};
	
	outputs = { self, nixpkgs, home-manager, ...}@inputs: {
	  	  nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem {
		  system = "x86_64-linux";
		  specialArgs = {
        		inherit inputs;
      		  };
		  modules = [
		     ./configuration.nix
		     home-manager.nixosModules.home-manager{
		     	home-manager = {
				useGlobalPkgs = true;
				useUserPackages = true;
				users.dragofox = import ./home.nix;
				backupFileExtension = "backup";
			};
                     }
                     inputs.happ-nix.nixosModules.default
		     ./modules/network.nix
			
		   ];	
		 };
		
	    };

}

