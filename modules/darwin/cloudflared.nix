# Cloudflare Tunnel: lets chosen local services be reached from the internet
# without opening router ports. Which hostname goes to which local port is set
# in the Cloudflare dashboard (Zero Trust > Networks > Tunnels), not here.
#
# The token is a secret, so it lives outside Nix (the store is world-readable):
#   ~/.config/cloudflared/token   (chmod 600)
{ pkgs, user, ... }:
let
  home = "/Users/${user}";
in
{
  environment.systemPackages = [ pkgs.cloudflared ];

  launchd.daemons.cloudflared.serviceConfig = {
    ProgramArguments = [
      "${pkgs.cloudflared}/bin/cloudflared"
      "tunnel"
      "--no-autoupdate"
      "run"
      "--token-file"
      "${home}/.config/cloudflared/token"
    ];
    UserName = user;
    RunAtLoad = true;
    KeepAlive = true;
    StandardOutPath = "${home}/Library/Logs/cloudflared.log";
    StandardErrorPath = "${home}/Library/Logs/cloudflared.log";
  };
}
