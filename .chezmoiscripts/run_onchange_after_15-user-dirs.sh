#!/bin/bash
# Creates the XDG user directories declared in ~/.config/user-dirs.dirs.
set -euo pipefail

mkdir -p -- "$HOME"/{Desktop,Downloads,Templates,Public,Documents,Music,Pictures,Videos,Projects}
