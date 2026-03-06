# Threat Detection Module Outputs
# This file defines all outputs from the threat detection module

# =============================================================================
# CORE OUTPUTS
# =============================================================================

# Instance Outputs
output "instance_id" {
  description = "The ID of the threat detection instance"
  value       = var.create_instance ? alicloud_threat_detection_instance.instance[0].id : null
}

output "instance_status" {
  description = "The status of the threat detection instance"
  value       = var.create_instance ? alicloud_threat_detection_instance.instance[0].status : null
}

output "instance_create_time" {
  description = "The creation time of the threat detection instance"
  value       = var.create_instance ? alicloud_threat_detection_instance.instance[0].create_time : null
}

# Check Config Outputs
output "check_config_id" {
  description = "The ID of the check configuration"
  value       = var.create_check_config ? alicloud_threat_detection_check_config.check_config[0].id : null
}

# File Upload Limit Outputs
output "file_upload_limit_id" {
  description = "The ID of the file upload limit configuration"
  value       = var.create_file_upload_limit ? alicloud_threat_detection_file_upload_limit.upload_limit[0].id : null
}

# SAS Trail Outputs
output "sas_trail_id" {
  description = "The ID of the SAS trail configuration"
  value       = var.create_sas_trail ? alicloud_threat_detection_sas_trail.sas_trail[0].id : null
}

output "sas_trail_create_time" {
  description = "The creation time of the SAS trail"
  value       = var.create_sas_trail ? alicloud_threat_detection_sas_trail.sas_trail[0].create_time : null
}

output "sas_trail_service_trail" {
  description = "The service trail configuration"
  value       = var.create_sas_trail ? alicloud_threat_detection_sas_trail.sas_trail[0].service_trail : null
}

# =============================================================================
# SECURITY OUTPUTS
# =============================================================================

# Anti-Brute Force Rules Outputs
output "anti_brute_force_rule_ids" {
  description = "The IDs of the anti-brute force rules"
  value       = { for k, v in alicloud_threat_detection_anti_brute_force_rule.rules : k => v.id }
}

# Backup Policy Outputs
output "backup_policy_ids" {
  description = "The IDs of the backup policies"
  value       = { for k, v in alicloud_threat_detection_backup_policy.policies : k => v.id }
}

output "backup_policy_statuses" {
  description = "The statuses of the backup policies"
  value       = { for k, v in alicloud_threat_detection_backup_policy.policies : k => v.status }
}

# Baseline Strategy Outputs
output "baseline_strategy_ids" {
  description = "The IDs of the baseline strategies"
  value       = { for k, v in alicloud_threat_detection_baseline_strategy.strategies : k => v.id }
}

output "baseline_strategy_baseline_ids" {
  description = "The baseline strategy IDs"
  value       = { for k, v in alicloud_threat_detection_baseline_strategy.strategies : k => v.baseline_strategy_id }
}

# File Protection Rule Outputs
output "file_protection_rule_ids" {
  description = "The IDs of the file protection rules"
  value       = { for k, v in alicloud_threat_detection_client_file_protect.file_protections : k => v.id }
}

# User Define Rule Outputs
output "user_define_rule_ids" {
  description = "The IDs of the user-defined rules"
  value       = { for k, v in alicloud_threat_detection_client_user_define_rule.user_rules : k => v.id }
}

output "user_define_rule_create_times" {
  description = "The creation times of the user-defined rules"
  value       = { for k, v in alicloud_threat_detection_client_user_define_rule.user_rules : k => v.create_time }
}

# Vulnerability Whitelist Outputs
output "vul_whitelist_ids" {
  description = "The IDs of the vulnerability whitelists"
  value       = { for k, v in alicloud_threat_detection_vul_whitelist.vul_whitelists : k => v.id }
}

# Web Lock Config Outputs
output "web_lock_config_ids" {
  description = "The IDs of the web lock configurations"
  value       = { for k, v in alicloud_threat_detection_web_lock_config.web_locks : k => v.id }
}

# =============================================================================
# ASSET MANAGEMENT OUTPUTS
# =============================================================================

# Asset Binding Outputs
output "asset_binding_ids" {
  description = "The IDs of the asset bindings"
  value       = { for k, v in alicloud_threat_detection_asset_bind.bindings : k => v.id }
}

# Asset Selection Config Outputs
output "asset_selection_config_ids" {
  description = "The IDs of the asset selection configurations"
  value       = { for k, v in alicloud_threat_detection_asset_selection_config.selections : k => v.id }
}

# Attack Path Config Outputs
output "attack_path_config_ids" {
  description = "The IDs of the attack path sensitive asset configurations"
  value       = { for k, v in alicloud_threat_detection_attack_path_sensitive_asset_config.attack_path_configs : k => v.id }
}

# Cycle Task Outputs
output "cycle_task_ids" {
  description = "The IDs of the cycle tasks"
  value       = { for k, v in alicloud_threat_detection_cycle_task.tasks : k => v.id }
}

# =============================================================================
# HONEYPOT OUTPUTS
# =============================================================================

# Honeypot Node Outputs
output "honeypot_node_ids" {
  description = "The IDs of the honeypot nodes"
  value       = { for k, v in alicloud_threat_detection_honeypot_node.nodes : k => v.id }
}

output "honeypot_node_create_times" {
  description = "The creation times of the honeypot nodes"
  value       = { for k, v in alicloud_threat_detection_honeypot_node.nodes : k => v.create_time }
}

output "honeypot_node_statuses" {
  description = "The statuses of the honeypot nodes"
  value       = { for k, v in alicloud_threat_detection_honeypot_node.nodes : k => v.status }
}

# Honeypot Preset Outputs
output "honeypot_preset_ids" {
  description = "The IDs of the honeypot presets"
  value       = { for k, v in alicloud_threat_detection_honeypot_preset.presets : k => v.id }
}

output "honeypot_preset_honeypot_ids" {
  description = "The honeypot preset IDs"
  value       = { for k, v in alicloud_threat_detection_honeypot_preset.presets : k => v.honeypot_preset_id }
}

# Honeypot Outputs
output "honeypot_ids" {
  description = "The IDs of the honeypots"
  value       = { for k, v in alicloud_threat_detection_honey_pot.honeypots : k => v.id }
}

output "honeypot_honeypot_ids" {
  description = "The honeypot IDs"
  value       = { for k, v in alicloud_threat_detection_honey_pot.honeypots : k => v.honeypot_id }
}

output "honeypot_preset_ids_from_honeypots" {
  description = "The preset IDs from honeypots"
  value       = { for k, v in alicloud_threat_detection_honey_pot.honeypots : k => v.preset_id }
}

output "honeypot_states" {
  description = "The states of the honeypots"
  value       = { for k, v in alicloud_threat_detection_honey_pot.honeypots : k => v.state }
}

output "honeypot_statuses" {
  description = "The statuses of the honeypots"
  value       = { for k, v in alicloud_threat_detection_honey_pot.honeypots : k => v.status }
}

# Honeypot Probe Outputs
output "honeypot_probe_ids" {
  description = "The IDs of the honeypot probes"
  value       = { for k, v in alicloud_threat_detection_honeypot_probe.probes : k => v.id }
}

output "honeypot_probe_honeypot_ids" {
  description = "The honeypot probe IDs"
  value       = { for k, v in alicloud_threat_detection_honeypot_probe.probes : k => v.honeypot_probe_id }
}

output "honeypot_probe_service_ip_lists" {
  description = "The service IP lists of the honeypot probes"
  value       = { for k, v in alicloud_threat_detection_honeypot_probe.probes : k => v.service_ip_list }
}

output "honeypot_probe_statuses" {
  description = "The statuses of the honeypot probes"
  value       = { for k, v in alicloud_threat_detection_honeypot_probe.probes : k => v.status }
}

# =============================================================================
# MONITORING AND LOGGING OUTPUTS
# =============================================================================

# Image Event Operation Outputs
output "image_event_operation_ids" {
  description = "The IDs of the image event operations"
  value       = { for k, v in alicloud_threat_detection_image_event_operation.image_operations : k => v.id }
}

# Log Meta Outputs
output "log_meta_ids" {
  description = "The IDs of the log meta configurations"
  value       = { for k, v in alicloud_threat_detection_log_meta.log_metas : k => v.id }
}

# Malicious File Whitelist Config Outputs
output "malicious_file_whitelist_config_ids" {
  description = "The IDs of the malicious file whitelist configurations"
  value       = { for k, v in alicloud_threat_detection_malicious_file_whitelist_config.whitelist_configs : k => v.id }
}

output "malicious_file_whitelist_config_create_times" {
  description = "The creation times of the malicious file whitelist configurations"
  value       = { for k, v in alicloud_threat_detection_malicious_file_whitelist_config.whitelist_configs : k => v.create_time }
}

# OSS Scan Config Outputs
output "oss_scan_config_ids" {
  description = "The IDs of the OSS scan configurations"
  value       = { for k, v in alicloud_threat_detection_oss_scan_config.oss_configs : k => v.id }
}

# =============================================================================
# SUMMARY OUTPUTS
# =============================================================================

# Summary Outputs
output "module_summary" {
  description = "Summary of all created threat detection resources"
  value = {
    instance_created                       = var.create_instance
    anti_brute_force_rules_count           = length(alicloud_threat_detection_anti_brute_force_rule.rules)
    asset_bindings_count                   = length(alicloud_threat_detection_asset_bind.bindings)
    asset_selection_configs_count          = length(alicloud_threat_detection_asset_selection_config.selections)
    attack_path_configs_count              = length(alicloud_threat_detection_attack_path_sensitive_asset_config.attack_path_configs)
    backup_policies_count                  = length(alicloud_threat_detection_backup_policy.policies)
    baseline_strategies_count              = length(alicloud_threat_detection_baseline_strategy.strategies)
    check_config_created                   = var.create_check_config
    file_protection_rules_count            = length(alicloud_threat_detection_client_file_protect.file_protections)
    user_define_rules_count                = length(alicloud_threat_detection_client_user_define_rule.user_rules)
    cycle_tasks_count                      = length(alicloud_threat_detection_cycle_task.tasks)
    file_upload_limit_created              = var.create_file_upload_limit
    honeypot_nodes_count                   = length(alicloud_threat_detection_honeypot_node.nodes)
    honeypot_presets_count                 = length(alicloud_threat_detection_honeypot_preset.presets)
    honeypots_count                        = length(alicloud_threat_detection_honey_pot.honeypots)
    honeypot_probes_count                  = length(alicloud_threat_detection_honeypot_probe.probes)
    image_event_operations_count           = length(alicloud_threat_detection_image_event_operation.image_operations)
    log_meta_configs_count                 = length(alicloud_threat_detection_log_meta.log_metas)
    malicious_file_whitelist_configs_count = length(alicloud_threat_detection_malicious_file_whitelist_config.whitelist_configs)
    oss_scan_configs_count                 = length(alicloud_threat_detection_oss_scan_config.oss_configs)
    sas_trail_created                      = var.create_sas_trail
    vul_whitelists_count                   = length(alicloud_threat_detection_vul_whitelist.vul_whitelists)
    web_lock_configs_count                 = length(alicloud_threat_detection_web_lock_config.web_locks)
  }
}