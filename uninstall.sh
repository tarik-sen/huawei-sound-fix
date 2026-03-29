#!/bin/bash
set -eo pipefail

systemctl --user disable --now huawei-sound-fix

rm ~/.local/bin/huawei-sound-fix.sh
rm ~/.config/systemd/user/huawei-sound-fix.service
rm ~/.local/share/wireplumber/scripts/huawei-sound-fix-suspend-hook.lua
rm ~/.config/wireplumber/wireplumber.conf.d/99-huawei-sound-fix.conf

systemctl --user daemon-reload
systemctl --user restart wireplumber
