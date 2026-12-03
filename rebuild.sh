#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ln -sfn "$DIR" ~/.dotfiles
# sudo's secure_path excludes nix-darwin's system profile bin directory, so
# a plain `sudo darwin-rebuild` fails with "command not found" even though
# darwin-rebuild resolves fine outside of sudo. Use the stable symlink
# nix-darwin maintains instead of relying on PATH under sudo.
exec sudo /run/current-system/sw/bin/darwin-rebuild switch --flake ~/.dotfiles#mac
