# Threat Detection Module - Complete Example
# This example demonstrates how to use the threat detection module with various configurations

# Configure the Alibaba Cloud Provider
provider "alicloud" {
  region = var.region
}

# Call the threat detection module
module "threat_detection" {
  source = "../../"

  # Instance Configuration
  create_instance = var.create_instance
  instance_config = var.instance_config

  # Anti-Brute Force Rules
  anti_brute_force_rules_config = var.anti_brute_force_rules_config

  # Asset Bindings
  asset_bindings_config = var.asset_bindings_config

  # Asset Selection Configuration
  asset_selection_configs = var.asset_selection_configs

  # Attack Path Configuration
  attack_path_configs = var.attack_path_configs

  # Backup Policies
  backup_policies_config = var.backup_policies_config

  # Baseline Strategies
  baseline_strategies_config = var.baseline_strategies_config

  # Check Configuration
  create_check_config = var.create_check_config
  check_config        = var.check_config

  # File Protection Rules
  file_protection_rules_config = var.file_protection_rules_config

  # User Define Rules
  user_define_rules_config = var.user_define_rules_config

  # Cycle Tasks
  cycle_tasks_config = var.cycle_tasks_config

  # File Upload Limit
  create_file_upload_limit = var.create_file_upload_limit
  file_upload_limit_config = var.file_upload_limit_config

  # Honeypot Configuration
  honeypot_nodes_config   = var.honeypot_nodes_config
  honeypot_presets_config = var.honeypot_presets_config
  honeypots_config        = var.honeypots_config
  honeypot_probes_config  = var.honeypot_probes_config

  # Image Event Operations
  image_event_operations_config = var.image_event_operations_config

  # Log Meta Configuration
  log_meta_configs = var.log_meta_configs

  # Malicious File Whitelist
  malicious_file_whitelist_configs = var.malicious_file_whitelist_configs

  # OSS Scan Configuration
  oss_scan_configs = var.oss_scan_configs

  # SAS Trail
  create_sas_trail = var.create_sas_trail

  # Vulnerability Whitelists
  vul_whitelists_config = var.vul_whitelists_config

  # Web Lock Configuration
  web_lock_configs = var.web_lock_configs
}