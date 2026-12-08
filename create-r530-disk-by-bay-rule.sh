#!/bin/bash
set -euo pipefail

RuleFile="/etc/udev/rules.d/99-zz-disk-by-bay.rules"

Reset="\033[0m"
CBB="\033[1;94m" #0000ff Bright Blue
CBY="\033[1;93m" #ffff00 Bright Yellow
CBG="\033[1;92m" #00ff00 Bright Green

MsgWritingRule="$CBB[INFO]$CBY - Escrevendo regra em \"$RuleFile\"$Reset\n"
MsgUdevReload="$CBB[INFO]$CBY - Recarregando udevadm$Reset\n"
MsgDone="$CBB[INFO]$CBY - Feito!\n\tConfira a presença dos discos em $CBG/dev/disk/by-bay/bay-<BAY_NUMBER>$Reset\n"

printf "$MsgWritingRule"
cat <<'EOF' >>"$RuleFile"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:0:0", SYMLINK+="disk/by-bay/bay-00"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:1:0", SYMLINK+="disk/by-bay/bay-01"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:2:0", SYMLINK+="disk/by-bay/bay-02"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:3:0", SYMLINK+="disk/by-bay/bay-03"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:4:0", SYMLINK+="disk/by-bay/bay-04"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:5:0", SYMLINK+="disk/by-bay/bay-05"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:6:0", SYMLINK+="disk/by-bay/bay-06"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:7:0", SYMLINK+="disk/by-bay/bay-07"

ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:0:0", SYMLINK+="disk/by-bay/bay-00-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:1:0", SYMLINK+="disk/by-bay/bay-01-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:2:0", SYMLINK+="disk/by-bay/bay-02-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:3:0", SYMLINK+="disk/by-bay/bay-03-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:4:0", SYMLINK+="disk/by-bay/bay-04-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:5:0", SYMLINK+="disk/by-bay/bay-05-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:6:0", SYMLINK+="disk/by-bay/bay-06-part%n"
ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", ENV{ID_PATH}=="pci-0000:01:00.0-scsi-0:0:7:0", SYMLINK+="disk/by-bay/bay-07-part%n"
EOF

printf "$MsgUdevReload"
udevadm control --reload
udevadm trigger --subsystem-match=block
udevadm settle

printf "$MsgDone"
