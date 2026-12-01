{
	description = "Smart TV nix";
	inputs = {
	    nixpkgs.url = "nixpkgs/nixos-unstable";
	    home-manager = {
		url =  "github:nix-community/home-manager/release-26.05";
        	inputs.nixpkgs.follows = "nixpkgs";
	    };
	    happ-nixos.url = "git+https://codeberg.org/VOXEL0798/happ.flake.git";
            zapret-discord-youtube.url = "github:kartavkun/zapret-discord-youtube";
	};
	
	outputs = { self, nixpkgs, home-manager, happ-nixos, zapret-discord-youtube,  ...}@inputs: {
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
		    happ-nixos.nixosModules.default
        	    {
          	      services.happ.enable = true;
        	    }
		    zapret-discord-youtube.nixosModules.withTestTools
        	    {

		   
          		services.zapret-discord-youtube = {
            			enable = true;
            			configName = "general (FAKE_TLS_AUTO_ALT3)";  # Или любой конфиг из папки configs (general, general(ALT), general (SIMPLE FAKE) и т.д.)

            			# Game Filter: "null" (отключен), "all" (TCP+UDP), "tcp" (только TCP), "udp" (только UDP)
            			gameFilter = "null";  # или "all", "tcp", "udp"

            			# Подмена активных фейков (аналог пункта "Заменить активные фейки" в utils-zapret).
            			# Режим 1: ИМЯ .bin из репозитория Flowseal, файлы качаются сами
            			# activeDiscordFake = "tls_clienthello_4pda_to.bin";
            			# activeGameFake = "quic_initial_tencent_com.bin";
            			# Режим 2: СВОЙ фейк по пути в вашей репе конфигов (например через home-manager)
            			# activeDiscordFake = ../my-fakes/discord.bin;
            			# activeGameFake = ../my-fakes/game.bin;
            			# Подмена применяется при nixos-rebuild switch

            			# Добавляем кастомные домены в list-general-user.txt
            			listGeneral = [ "rutracker.ru" "rutor.info" "nnmclub.to" "megapeer.vip" "bigfangroup.org" "rutracker.org" "e621.net" ];

            			# Добавляем домены в list-exclude-user.txt (исключения)
            			listExclude = [ "ubisoft.com" "origin.com" ];

            			# Добавляем IP адреса в ipset-all.txt
           			 ipsetAll = [ "192.168.1.0/24" "10.0.0.1" ];

            			# Добавляем IP адреса в ipset-exclude-user.txt (исключения)
            			ipsetExclude = [ "203.0.113.0/24" ];

          			};
        	    }	
			
      		];	
    };
		
  };

}

