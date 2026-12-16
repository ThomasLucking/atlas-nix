# CLI tools on every Mac. Replaces these Homebrew formulae:
# ansible, docker, docker-buildx, docker-compose, node@24, wget.
# (tree is in modules/home/packages.nix.)
# (fish, gh and helix are set up in modules/home.)
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ansible
    docker-client
    docker-buildx
    docker-compose
    nodejs_24
    wget
    mosh  # server side for `mosh` clients (UDP 60000–61000)
  ];

  # Puts Nix's paths into fish's environment and lets fish be a login shell.
  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];
}
