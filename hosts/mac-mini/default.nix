# Mac mini: the always-on machine. Containers run in Kiri (/Applications/Kiri.app),
# which installs its own launchd agent (dev.kiri.daemon) and is not managed by Nix.
{ ... }:
{
  imports = [
    ../../modules/darwin/server.nix
    ../../modules/darwin/cloudflared.nix
    ../../modules/darwin/github-runner.nix
    ../../modules/darwin/mini-monitor.nix
  ];

  # Hostname is deliberately not managed here: changing it would also rename
  # the machine in Tailscale. Set networking.hostName if you ever want Nix to own it.
}
