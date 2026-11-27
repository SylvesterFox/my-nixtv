{config, pkgs, ...}:

{
	home.username = "dragofox";
	home.homeDirectory = "/home/dragofox";
	programs.git.enable = true;
	home.stateVersion = "26.05";
	programs.bash = {
		enable = true;
		shellAliases = {
		  title = "echo TV CONSOLE";
		};
	};
}
