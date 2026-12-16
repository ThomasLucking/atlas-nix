# GitHub Actions runner that deploys the Discord bot (Build-an-AI/Build-an-AI)
# into Kiri on every merge. CI itself runs on GitHub's machines, not here.
#
# Not nix-darwin's services.github-runners: that requires nix.enable, which is
# off because Determinate manages Nix.
#
# The registration (a secret) lives outside Nix, in the state directory below.
# To register again, remove the runner in the repo's Settings > Actions >
# Runners, delete .runner and .credentials* there, then:
#   RUNNER_ROOT=~/.local/state/github-runner/build-an-ai <github-runner>/bin/config.sh \
#     --unattended --disableupdate --url https://github.com/Build-an-AI/Build-an-AI \
#     --name mac-mini --labels build-an-ai --work <state dir>/_work --token <token>
#
# GitHub stops sending jobs to runners that are too old, and this one can't
# update itself: if deploys stay queued, run `nix flake update nixpkgs`.
{ pkgs, user, ... }:
let
  home = "/Users/${user}";
  stateDir = "${home}/.local/state/github-runner/build-an-ai";
in
{
  launchd.daemons.github-runner-build-an-ai = {
    path = with pkgs; [
      bash
      coreutils
      git
      gnutar
      gzip
      docker-client
    ];
    environment = {
      # Docker finds the Kiri context and the compose plugin through HOME.
      HOME = home;
      RUNNER_ROOT = stateDir;
    };
    serviceConfig = {
      ProgramArguments = [
        "${pkgs.github-runner}/bin/Runner.Listener"
        "run"
        "--startuptype"
        "service"
      ];
      # Kiri's socket belongs to this user.
      UserName = user;
      WorkingDirectory = stateDir;
      RunAtLoad = true;
      KeepAlive = true;
      ThrottleInterval = 30;
      StandardOutPath = "${home}/Library/Logs/github-runner.log";
      StandardErrorPath = "${home}/Library/Logs/github-runner.log";
    };
  };
}
