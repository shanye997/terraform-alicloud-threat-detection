# Example Outputs for Threat Detection Module

# Instance Outputs
output "instance_id" {
  description = "The ID of the threat detection instance"
  value       = module.threat_detection.instance_id
}

output "instance_status" {
  description = "The status of the threat detection instance"
  value       = module.threat_detection.instance_status
}

output "instance_create_time" {
  description = "The creation time of the threat detection instance"
  value       = module.threat_detection.instance_create_time
}

# Anti-Brute Force Rules Outputs
output "anti_brute_force_rule_ids" {
  description = "The IDs of the anti-brute force rules"
  value       = module.threat_detection.anti_brute_force_rule_ids
}

# Asset Binding Outputs
output "asset_binding_ids" {
  description = "The IDs of the asset bindings"
  value       = module.threat_detection.asset_binding_ids
}

# Asset Selection Config Outputs
output "asset_selection_config_ids" {
  description = "The IDs of the asset selection configurations"
  value       = module.threat_detection.asset_selection_config_ids
}

# Attack Path Config Outputs
output "attack_path_config_ids" {
  description = "The IDs of the attack path sensitive asset configurations"
  value       = module.threat_detection.attack_path_config_ids
}

# Backup Policy Outputs
output "backup_policy_ids" {
  description = "The IDs of the backup policies"
  value       = module.threat_detection.backup_policy_ids
}

output "backup_policy_statuses" {
  description = "The statuses of the backup policies"
  value       = module.threat_detection.backup_policy_statuses
}

# Baseline Strategy Outputs
output "baseline_strategy_ids" {
  description = "The IDs of the baseline strategies"
  value       = module.threat_detection.baseline_strategy_ids
}

output "baseline_strategy_baseline_ids" {
  description = "The baseline strategy IDs"
  value       = module.threat_detection.baseline_strategy_baseline_ids
}

# Check Config Outputs
output "check_config_id" {
  description = "The ID of the check configuration"
  value       = module.threat_detection.check_config_id
}

# File Protection Rule Outputs
output "file_protection_rule_ids" {
  description = "The IDs of the file protection rules"
  value       = module.threat_detection.file_protection_rule_ids
}

# File Upload Limit Outputs
output "file_upload_limit_id" {
  description = "The ID of the file upload limit configuration"
  value       = module.threat_detection.file_upload_limit_id
}

# User Define Rule Outputs
output "user_define_rule_ids" {
  description = "The IDs of the user-defined rules"
  value       = module.threat_detection.user_define_rule_ids
}

output "user_define_rule_create_times" {
  description = "The creation times of the user-defined rules"
  value       = module.threat_detection.user_define_rule_create_times
}

# Vulnerability Whitelist Outputs
output "vul_whitelist_ids" {
  description = "The IDs of the vulnerability whitelists"
  value       = module.threat_detection.vul_whitelist_ids
}

# Web Lock Config Outputs
output "web_lock_config_ids" {
  description = "The IDs of the web lock configurations"
  value       = module.threat_detection.web_lock_config_ids
}

# Cycle Task Outputs
output "cycle_task_ids" {
  description = "The IDs of the cycle tasks"
  value       = module.threat_detection.cycle_task_ids
}

# Honeypot Node Outputs
output "honeypot_node_ids" {
  description = "The IDs of the honeypot nodes"
  value       = module.threat_detection.honeypot_node_ids
}

output "honeypot_node_create_times" {
  description = "The creation times of the honeypot nodes"
  value       = module.threat_detection.honeypot_node_create_times
}

output "honeypot_node_statuses" {
  description = "The statuses of the honeypot nodes"
  value       = module.threat_detection.honeypot_node_statuses
}

# Honeypot Preset Outputs
output "honeypot_preset_ids" {
  description = "The IDs of the honeypot presets"
  value       = module.threat_detection.honeypot_preset_ids
}

output "honeypot_preset_honeypot_ids" {
  description = "The honeypot preset IDs"
  value       = module.threat_detection.honeypot_preset_honeypot_ids
}

# Honeypot Outputs
output "honeypot_ids" {
  description = "The IDs of the honeypots"
  value       = module.threat_detection.honeypot_ids
}

output "honeypot_honeypot_ids" {
  description = "The honeypot IDs"
  value       = module.threat_detection.honeypot_honeypot_ids
}

output "honeypot_preset_ids_from_honeypots" {
  description = "The preset IDs from honeypots"
  value       = module.threat_detection.honeypot_preset_ids_from_honeypots
}

output "honeypot_states" {
  description = "The states of the honeypots"
  value       = module.threat_detection.honeypot_states
}

output "honeypot_statuses" {
  description = "The statuses of the honeypots"
  value       = module.threat_detection.honeypot_statuses
}

# Honeypot Probe Outputs
output "honeypot_probe_ids" {
  description = "The IDs of the honeypot probes"
  value       = module.threat_detection.honeypot_probe_ids
}

output "honeypot_probe_honeypot_ids" {
  description = "The honeypot probe IDs"
  value       = module.threat_detection.honeypot_probe_honeypot_ids
}

output "honeypot_probe_service_ip_lists" {
  description = "The service IP lists of the honeypot probes"
  value       = module.threat_detection.honeypot_probe_service_ip_lists
}

output "honeypot_probe_statuses" {
  description = "The statuses of the honeypot probes"
  value       = module.threat_detection.honeypot_probe_statuses
}

# Image Event Operation Outputs
output "image_event_operation_ids" {
  description = "The IDs of the image event operations"
  value       = module.threat_detection.image_event_operation_ids
}

# Log Meta Outputs
output "log_meta_ids" {
  description = "The IDs of the log meta configurations"
  value       = module.threat_detection.log_meta_ids
}

# Malicious File Whitelist Config Outputs
output "malicious_file_whitelist_config_ids" {
  description = "The IDs of the malicious file whitelist configurations"
  value       = module.threat_detection.malicious_file_whitelist_config_ids
}

output "malicious_file_whitelist_config_create_times" {
  description = "The creation times of the malicious file whitelist configurations"
  value       = module.threat_detection.malicious_file_whitelist_config_create_times
}

# OSS Scan Config Outputs
output "oss_scan_config_ids" {
  description = "The IDs of the OSS scan configurations"
  value       = module.threat_detection.oss_scan_config_ids
}

# SAS Trail Outputs
output "sas_trail_id" {
  description = "The ID of the SAS trail configuration"
  value       = module.threat_detection.sas_trail_id
}

output "sas_trail_create_time" {
  description = "The creation time of the SAS trail"
  value       = module.threat_detection.sas_trail_create_time
}

output "sas_trail_service_trail" {
  description = "The service trail configuration"
  value       = module.threat_detection.sas_trail_service_trail
}