# Threat Detection Module - Main Configuration
# This module provides comprehensive threat detection and security monitoring capabilities for Alibaba Cloud

# Define local variables for complex logic
locals {
  # Default anti-brute force rule configuration
  default_anti_brute_force_config = {
    forbidden_time = 360
    fail_count     = 80
    span           = 10
    protocol_type = {
      rdp        = "on"
      sql_server = "off"
      ssh        = "on"
    }
  }

  # Default baseline strategy configuration
  default_baseline_strategy_config = {
    custom_type      = "custom"
    end_time         = "08:00:00"
    start_time       = "05:00:00"
    cycle_days       = 3
    target_type      = "groupId"
    cycle_start_time = null
  }

  # Default honeypot node configuration
  default_honeypot_node_config = {
    available_probe_num            = 20
    allow_honeypot_access_internet = false
    security_group_probe_ip_list   = ["0.0.0.0/0"]
  }
}

# Threat Detection Instance (Core Service)
resource "alicloud_threat_detection_instance" "instance" {
  count = var.create_instance ? 1 : 0

  payment_type             = var.instance_config.payment_type
  period                   = var.instance_config.period
  renewal_status           = var.instance_config.renewal_status
  renewal_period_unit      = var.instance_config.renewal_period_unit
  version_code             = var.instance_config.version_code
  buy_number               = var.instance_config.buy_number
  v_core                   = var.instance_config.v_core
  honeypot_switch          = var.instance_config.honeypot_switch
  honeypot                 = var.instance_config.honeypot
  vul_switch               = var.instance_config.vul_switch
  vul_count                = var.instance_config.vul_count
  threat_analysis_switch   = var.instance_config.threat_analysis_switch
  threat_analysis          = var.instance_config.threat_analysis
  sas_anti_ransomware      = var.instance_config.sas_anti_ransomware
  sas_sls_storage          = var.instance_config.sas_sls_storage
  sas_sdk_switch           = var.instance_config.sas_sdk_switch
  sas_sdk                  = var.instance_config.sas_sdk
  sas_sc                   = var.instance_config.sas_sc
  sas_cspm_switch          = var.instance_config.sas_cspm_switch
  sas_cspm                 = var.instance_config.sas_cspm
  container_image_scan_new = var.instance_config.container_image_scan_new
  rasp_count               = var.instance_config.rasp_count
}

# Anti-Brute Force Rules
resource "alicloud_threat_detection_anti_brute_force_rule" "rules" {
  for_each = var.anti_brute_force_rules_config

  anti_brute_force_rule_name = each.value.rule_name
  forbidden_time             = each.value.forbidden_time != null ? each.value.forbidden_time : local.default_anti_brute_force_config.forbidden_time
  fail_count                 = each.value.fail_count != null ? each.value.fail_count : local.default_anti_brute_force_config.fail_count
  span                       = each.value.span != null ? each.value.span : local.default_anti_brute_force_config.span
  uuid_list                  = each.value.uuid_list
  default_rule               = each.value.default_rule

  dynamic "protocol_type" {
    for_each = each.value.protocol_type != null ? [each.value.protocol_type] : [local.default_anti_brute_force_config.protocol_type]
    content {
      rdp        = protocol_type.value.rdp
      sql_server = protocol_type.value.sql_server
      ssh        = protocol_type.value.ssh
    }
  }
}

# Asset Binding Configuration
resource "alicloud_threat_detection_asset_bind" "bindings" {
  for_each = var.asset_bindings_config

  uuid         = each.value.uuid
  auth_version = each.value.auth_version
}

# Asset Selection Configuration
resource "alicloud_threat_detection_asset_selection_config" "selections" {
  for_each = var.asset_selection_configs

  business_type = each.value.business_type
  target_type   = each.value.target_type
  platform      = each.value.platform
}

# Attack Path Sensitive Asset Configuration
resource "alicloud_threat_detection_attack_path_sensitive_asset_config" "attack_path_configs" {
  for_each = var.attack_path_configs

  dynamic "attack_path_asset_list" {
    for_each = each.value.asset_list
    content {
      instance_id    = attack_path_asset_list.value.instance_id
      vendor         = attack_path_asset_list.value.vendor
      asset_type     = attack_path_asset_list.value.asset_type
      asset_sub_type = attack_path_asset_list.value.asset_sub_type
      region_id      = attack_path_asset_list.value.region_id
    }
  }
}

# Backup Policies
resource "alicloud_threat_detection_backup_policy" "policies" {
  for_each = var.backup_policies_config

  backup_policy_name = each.value.policy_name
  policy             = each.value.policy
  policy_version     = each.value.policy_version
  uuid_list          = each.value.uuid_list
  policy_region_id   = each.value.policy_region_id
}

# Baseline Strategies
resource "alicloud_threat_detection_baseline_strategy" "strategies" {
  for_each = var.baseline_strategies_config

  baseline_strategy_name = each.value.strategy_name
  custom_type            = each.value.custom_type != null ? each.value.custom_type : local.default_baseline_strategy_config.custom_type
  end_time               = each.value.end_time != null ? each.value.end_time : local.default_baseline_strategy_config.end_time
  start_time             = each.value.start_time != null ? each.value.start_time : local.default_baseline_strategy_config.start_time
  cycle_days             = each.value.cycle_days != null ? each.value.cycle_days : local.default_baseline_strategy_config.cycle_days
  target_type            = each.value.target_type != null ? each.value.target_type : local.default_baseline_strategy_config.target_type
  risk_sub_type_name     = each.value.risk_sub_type_name
  cycle_start_time       = each.value.cycle_start_time
}

# Check Configuration
resource "alicloud_threat_detection_check_config" "check_config" {
  count = var.create_check_config ? 1 : 0

  end_time          = var.check_config.end_time
  enable_auto_check = var.check_config.enable_auto_check
  vendors           = var.check_config.vendors
  cycle_days        = var.check_config.cycle_days
  enable_add_check  = var.check_config.enable_add_check
  start_time        = var.check_config.start_time
  configure         = var.check_config.configure
  system_config     = var.check_config.system_config

  dynamic "selected_checks" {
    for_each = var.check_config.selected_checks
    content {
      check_id   = selected_checks.value.check_id
      section_id = selected_checks.value.section_id
    }
  }
}

# Client File Protection Rules
resource "alicloud_threat_detection_client_file_protect" "file_protections" {
  for_each = var.file_protection_rules_config

  rule_name   = each.value.rule_name
  status      = each.value.status
  file_paths  = each.value.file_paths
  file_ops    = each.value.file_ops
  rule_action = each.value.rule_action
  proc_paths  = each.value.proc_paths
  alert_level = each.value.alert_level
  switch_id   = each.value.switch_id
}

# Client User Define Rules
resource "alicloud_threat_detection_client_user_define_rule" "user_rules" {
  for_each = var.user_define_rules_config

  client_user_define_rule_name = each.value.rule_name
  action_type                  = each.value.action_type
  platform                     = each.value.platform
  type                         = each.value.type
  cmdline                      = each.value.cmdline
  proc_path                    = each.value.proc_path
  parent_cmdline               = each.value.parent_cmdline
  parent_proc_path             = each.value.parent_proc_path
  registry_content             = each.value.registry_content
  registry_key                 = each.value.registry_key
  file_path                    = each.value.file_path
  hash                         = length(each.value.hash) > 0 ? each.value.hash[0] : null
  ip                           = each.value.ip
  new_file_path                = each.value.new_file_path
  port_str                     = each.value.port_str
}

# Cycle Tasks
resource "alicloud_threat_detection_cycle_task" "tasks" {
  for_each = var.cycle_tasks_config

  task_name         = each.value.task_name
  task_type         = each.value.task_type
  enable            = each.value.enable
  first_date_str    = each.value.first_date_str
  interval_period   = each.value.interval_period
  period_unit       = each.value.period_unit
  target_start_time = each.value.target_start_time
  target_end_time   = each.value.target_end_time
  source            = each.value.source
  param             = each.value.param
}

# File Upload Limit Configuration
resource "alicloud_threat_detection_file_upload_limit" "upload_limit" {
  count = var.create_file_upload_limit ? 1 : 0

  limit = var.file_upload_limit_config.limit
}

# Honeypot Nodes
resource "alicloud_threat_detection_honeypot_node" "nodes" {
  for_each = var.honeypot_nodes_config

  node_name                      = each.value.node_name
  available_probe_num            = each.value.available_probe_num != null ? each.value.available_probe_num : local.default_honeypot_node_config.available_probe_num
  allow_honeypot_access_internet = each.value.allow_honeypot_access_internet != null ? each.value.allow_honeypot_access_internet : local.default_honeypot_node_config.allow_honeypot_access_internet
  security_group_probe_ip_list   = each.value.security_group_probe_ip_list != null ? each.value.security_group_probe_ip_list : local.default_honeypot_node_config.security_group_probe_ip_list
}

# Honeypot Presets
resource "alicloud_threat_detection_honeypot_preset" "presets" {
  for_each = var.honeypot_presets_config

  preset_name         = each.value.preset_name
  node_id             = each.value.node_id
  honeypot_image_name = each.value.honeypot_image_name

  dynamic "meta" {
    for_each = [each.value.meta]
    content {
      portrait_option = meta.value.portrait_option
      burp            = meta.value.burp
      trojan_git      = meta.value.trojan_git
    }
  }
}

# Honeypots
resource "alicloud_threat_detection_honey_pot" "honeypots" {
  for_each = var.honeypots_config

  honeypot_name       = each.value.honeypot_name
  honeypot_image_id   = each.value.honeypot_image_id
  honeypot_image_name = each.value.honeypot_image_name
  node_id             = each.value.node_id
}

# Honeypot Probes
resource "alicloud_threat_detection_honeypot_probe" "probes" {
  for_each = var.honeypot_probes_config

  display_name    = each.value.display_name
  uuid            = each.value.uuid
  probe_type      = each.value.probe_type
  control_node_id = each.value.control_node_id
  ping            = each.value.ping
  arp             = each.value.arp
  proxy_ip        = each.value.proxy_ip
  probe_version   = each.value.probe_version
  vpc_id          = each.value.vpc_id

  dynamic "honeypot_bind_list" {
    for_each = each.value.honeypot_bind_list != null ? each.value.honeypot_bind_list : []
    content {
      honeypot_id = honeypot_bind_list.value.honeypot_id

      dynamic "bind_port_list" {
        for_each = honeypot_bind_list.value.bind_port_list != null ? honeypot_bind_list.value.bind_port_list : []
        content {
          start_port  = bind_port_list.value.start_port
          end_port    = bind_port_list.value.end_port
          bind_port   = bind_port_list.value.bind_port
          fixed       = bind_port_list.value.fixed
          target_port = bind_port_list.value.target_port
        }
      }
    }
  }
}

# Image Event Operations
resource "alicloud_threat_detection_image_event_operation" "image_operations" {
  for_each = var.image_event_operations_config

  event_type     = each.value.event_type
  operation_code = each.value.operation_code
  event_key      = each.value.event_key
  event_name     = each.value.event_name
  conditions     = each.value.conditions
  scenarios      = each.value.scenarios
  note           = each.value.note
  source         = each.value.source
}

# Log Meta Configuration
resource "alicloud_threat_detection_log_meta" "log_metas" {
  for_each = var.log_meta_configs

  log_meta_name = each.key
  status        = each.value.status
}

# Malicious File Whitelist Configurations
resource "alicloud_threat_detection_malicious_file_whitelist_config" "whitelist_configs" {
  for_each = var.malicious_file_whitelist_configs

  operator     = each.value.operator
  field        = each.value.field
  target_value = each.value.target_value
  target_type  = each.value.target_type
  event_name   = each.value.event_name
  source       = each.value.source
  field_value  = each.value.field_value
}

# OSS Scan Configurations
resource "alicloud_threat_detection_oss_scan_config" "oss_configs" {
  for_each = var.oss_scan_configs

  oss_scan_config_name      = each.value.config_name
  enable                    = each.value.enable
  start_time                = each.value.start_time
  end_time                  = each.value.end_time
  bucket_name_list          = each.value.bucket_name_list
  key_suffix_list           = each.value.key_suffix_list
  scan_day_list             = each.value.scan_day_list
  all_key_prefix            = each.value.all_key_prefix
  key_prefix_list           = each.value.key_prefix_list
  decompress_max_file_count = each.value.decompress_max_file_count
  decompress_max_layer      = each.value.decompress_max_layer
  decryption_list           = each.value.decryption_list
  last_modified_start_time  = each.value.last_modified_start_time
}

# SAS Trail Configuration
resource "alicloud_threat_detection_sas_trail" "sas_trail" {
  count = var.create_sas_trail ? 1 : 0
}

# Vulnerability Whitelists
resource "alicloud_threat_detection_vul_whitelist" "vul_whitelists" {
  for_each = var.vul_whitelists_config

  whitelist   = each.value.whitelist
  target_info = each.value.target_info
  reason      = each.value.reason
}

# Web Lock Configurations
resource "alicloud_threat_detection_web_lock_config" "web_locks" {
  for_each = var.web_lock_configs

  uuid                = each.value.uuid
  defence_mode        = each.value.defence_mode
  dir                 = each.value.dir
  local_backup_dir    = each.value.local_backup_dir
  mode                = each.value.mode
  inclusive_file_type = each.value.inclusive_file_type
  exclusive_dir       = each.value.exclusive_dir
  exclusive_file      = each.value.exclusive_file
  exclusive_file_type = each.value.exclusive_file_type
}