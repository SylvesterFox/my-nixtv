{ pkgs, ... }:

{
  networking.firewall.allowedTCPPorts = [ 7476 ];
}
