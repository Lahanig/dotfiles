#!/usr/bin/bash
cp /usr/share/applications/org.lahanig.rizumu.desktop ~/.local/share/applications/
sed -i 's|^Exec=.*|Exec=sh -c '\''exec systemd-run --user --scope --unit="app-org.lahanig.rizumu-$$" /usr/bin/rizumu "$@"'\'' _ %U|' ~/.local/share/applications/org.lahanig.rizumu.desktop
update-desktop-database ~/.local/share/applications
