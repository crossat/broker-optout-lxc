#!/usr/bin/env bash
_CS_DEFAULT_URL="https://raw.githubusercontent.com/crossat/broker-optout-lxc/main"
_cs_boot="${COMMUNITY_SCRIPTS_CORE_DIR:-$(dirname "${BASH_SOURCE[0]}")/../../core}/core/build.func"
source "$_cs_boot" 2>/dev/null || source <(curl -fsSL "${COMMUNITY_SCRIPTS_CORE_URL:-https://raw.githubusercontent.com/community-scripts/core/main}/core/build.func")

# Copyright (c) 2026 crossat
# License: MIT | https://github.com/crossat/broker-optout-lxc/raw/main/LICENSE
# Source: https://github.com/gary23w/f-ck_data_brokers

APP="Broker-Optout"
var_tags="${var_tags:-privacy}"
var_cpu="${var_cpu:-1}"
var_ram="${var_ram:-512}"
var_disk="${var_disk:-4}"
var_os="${var_os:-debian}"
var_version="${var_version:-13}"
var_unprivileged="${var_unprivileged:-1}"

header_info "$APP"
variables
color
catch_errors

function update_script() {
  header_info
  check_container_storage
  check_container_resources
  if [[ ! -x /opt/broker-optout/bin/pip ]]; then
    msg_error "No ${APP} installation found!"
    exit
  fi
  msg_info "Updating"
  /opt/broker-optout/bin/pip install -U fuck-data-brokers
  msg_ok "Updated"
  exit
}

start
build_container
description

msg_ok "Completed Successfully!\n"
echo -e "${INFO}${YW}Open this container's console and run:${CL}"
echo -e "${GATEWAY}${BGN}fdb${CL}"
