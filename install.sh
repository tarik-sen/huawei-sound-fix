#!/bin/bash
set -eo pipefail

install -D -m 755 huawei-sound-fix.sh                ~/.local/bin/huawei-sound-fix.sh
install -D -m 644 huawei-sound-fix.service           ~/.config/systemd/user/huawei-sound-fix.service
install -D -m 644 huawei-sound-fix-suspend-hook.lua  ~/.local/share/wireplumber/scripts/huawei-sound-fix-suspend-hook.lua
install -D -m 644 99-huawei-sound-fix.conf           ~/.config/wireplumber/wireplumber.conf.d/99-huawei-sound-fix.conf

systemctl --user daemon-reload
systemctl --user enable --now huawei-sound-fix
systemctl --user restart wireplumber
