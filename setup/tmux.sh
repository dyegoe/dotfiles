# ##### Setup tmux #####
setup_commands+=(setup_tmux)
function setup_tmux() {
  log_info "Setup Tmux..."
  link_config "$SCRIPT_DIR/tmux/tmux.conf" "$XDG_CONFIG_HOME/tmux/tmux.conf" "tmux.conf"
  log_sub "setup done..."
}

# ##### Install Tmux plugins #####
install_commands+=(install_tmux_plugins)
function install_tmux_plugins() {
  log_info "Install Tmux plugins..."
  local tmux_plugins_tpm_dir="$XDG_CONFIG_HOME/tmux/plugins/tpm"

  clone_or_pull https://github.com/tmux-plugins/tpm.git "$tmux_plugins_tpm_dir"

  # Run every time, not just on first clone: tpm reads @plugin lines from
  # tmux.conf, so if this ran before setup_tmux linked it, nothing got
  # installed. install_plugins skips plugins that are already present.
  if [[ ! -e "$XDG_CONFIG_HOME/tmux/tmux.conf" ]]; then
    log_warn "tmux.conf not linked yet; run ./setup.sh setup_tmux first, then rerun install_tmux_plugins"
    return
  fi
  log_sub "tmux plugins..."
  run "$tmux_plugins_tpm_dir/bin/install_plugins"
  log_sub "done..."
}
