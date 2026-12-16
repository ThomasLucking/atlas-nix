# mini-monitor: dashboard for this Mac and its services, on port 3020. It listens
# only on localhost and the NetBird address, because it has no login.
#
# Runs the last committed version of ~/repos/mini-monitor. To install a newer one:
#   nix flake update mini-monitor --flake ~/atlas-nix
# then switch. Its services.toml and .env (the Discord webhook, a secret) are read
# from the repo, so changing those only needs a restart:
#   sudo launchctl kickstart -k system/org.nixos.mini-monitor
{ pkgs, user, mini-monitor, ... }:
let
  home = "/Users/${user}";
in
{
  launchd.daemons.mini-monitor = {
    # Used for container readings and for redeploying.
    path = with pkgs; [
      docker-client
      git
      gh
    ];
    environment = {
      # Docker finds the Kiri context and the compose plugin through HOME, gh its login.
      HOME = home;
      MINI_MONITOR_CONFIG = "${home}/repos/mini-monitor/services.toml";
      MINI_MONITOR_DATA = "${home}/.local/state/mini-monitor";
    };
    serviceConfig = {
      ProgramArguments = [ "${mini-monitor.packages.aarch64-darwin.default}/bin/mini-monitor" ];
      # Kiri's socket belongs to this user.
      UserName = user;
      RunAtLoad = true;
      KeepAlive = true;
      ThrottleInterval = 30;
      StandardOutPath = "${home}/Library/Logs/mini-monitor.log";
      StandardErrorPath = "${home}/Library/Logs/mini-monitor.log";
    };
  };
}
