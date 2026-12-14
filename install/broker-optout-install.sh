#!/usr/bin/env bash

# Copyright (c) 2026 crossat
# License: MIT | https://github.com/crossat/broker-optout-lxc/raw/main/LICENSE
# Source: https://github.com/gary23w/f-ck_data_brokers

source /dev/stdin <<<"$FUNCTIONS_FILE_PATH"
color
verb_ip6
catch_errors
setting_up_container
network_check
update_os

msg_info "Installing broker opt-out tool"
$STD apt-get install -y python3 python3-venv python3-pip
python3 -m venv /opt/broker-optout
/opt/broker-optout/bin/pip install -U pip
/opt/broker-optout/bin/pip install fuck-data-brokers
mkdir -p /var/lib/fdb
cat >/usr/local/bin/fdb <<'EOF'
#!/bin/sh
export FDB_HOME=/var/lib/fdb
exec /opt/broker-optout/bin/fuck-data-brokers "$@"
EOF
chmod 755 /usr/local/bin/fdb
msg_ok "Installed broker opt-out tool"

motd_ssh
customize
cleanup_lxc
