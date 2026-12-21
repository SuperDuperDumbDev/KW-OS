#!/usr/bin/env bash
set -Eeuo pipefail

# This runs inside the image root during the Archiso build.
if ! id kwos >/dev/null 2>&1; then
  useradd --create-home --groups wheel,audio,video,storage,optical --shell /bin/bash kwos
fi
passwd --delete kwos

install -d -m 0755 /etc/sudoers.d
printf 'kwos ALL=(ALL:ALL) NOPASSWD: ALL\n' > /etc/sudoers.d/kwos
chmod 0440 /etc/sudoers.d/kwos
visudo --check --file=/etc/sudoers.d/kwos

install -d -m 0755 /etc/sddm.conf.d
cat > /etc/sddm.conf.d/kwos-autologin.conf <<'EOF'
[Autologin]
User=kwos
Session=plasma.desktop
Relogin=false
EOF

systemctl enable NetworkManager.service
systemctl enable sddm.service
