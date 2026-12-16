# atlas-nix

nix-darwin + home-manager config for the Mac mini.

| Host | Config name | Gets |
|---|---|---|
| Mac mini | `Thomass-Mac-mini` | shared packages + dotfiles + always-on power settings |

## Everyday use

```sh
sudo darwin-rebuild switch --flake ~/atlas-nix   # apply changes
nix flake update --flake ~/atlas-nix              # bump all inputs, then switch
sudo darwin-rebuild --rollback                    # undo the last switch
```

Flakes only see files tracked by git, so `git add` new files before switching.

## Fresh Mac

1. Install Nix: `curl -fsSL https://install.determinate.systems/nix | sh -s -- install`
2. Clone this repo to `~/atlas-nix`.
3. First switch (darwin-rebuild isn't installed yet):
   `sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/atlas-nix`
4. Optional: make Nix's fish your login shell: `chsh -s /run/current-system/sw/bin/fish`

## Service logs

Kiri (container engine, not managed by Nix): `~/.kiri/daemon.log`
Status: `launchctl list | grep dev.kiri`

## Where data lives

- Kiri settings: `~/.kiri`
- Kiri VM disk (images, volumes): `~/Library/Application Support/Kiri`
