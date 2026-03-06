# Example Variables for Threat Detection Module

variable "region" {
  description = "The Alibaba Cloud region to deploy resources"
  type        = string
  default     = "cn-hangzhou"
}

# Instance Configuration
variable "create_instance" {
  description = "Whether to create a threat detection instance"
  type        = bool
  default     = true
}

variable "instance_config" {
  description = "Configuration for the threat detection instance"
  type = object({
    payment_type             = optional(string, "Subscription")
    period                   = optional(number, 1)
    renewal_status           = optional(string, "ManualRenewal")
    renewal_period_unit      = optional(string, "M")
    version_code             = optional(string, "level3")
    buy_number               = optional(string, "1")
    v_core                   = optional(string, "2")
    honeypot_switch          = optional(string, "2")
    honeypot                 = optional(string, null)
    vul_switch               = optional(string, "1")
    vul_count                = optional(string, null)
    threat_analysis_switch   = optional(string, "0")
    threat_analysis          = optional(string, null)
    sas_anti_ransomware      = optional(string, null)
    sas_sls_storage          = optional(string, null)
    sas_sdk_switch           = optional(string, null)
    sas_sdk                  = optional(string, null)
    sas_sc                   = optional(string, "false")
    sas_cspm_switch          = optional(string, "0")
    sas_cspm                 = optional(string, null)
    container_image_scan_new = optional(string, null)
    rasp_count               = optional(string, null)
  })
  default = {
    payment_type           = "Subscription"
    period                 = 1
    renewal_status         = "ManualRenewal"
    renewal_period_unit    = "M"
    version_code           = "level3"
    buy_number             = "10"
    v_core                 = "10"
    honeypot_switch        = "2"
    vul_switch             = "1"
    threat_analysis_switch = "0"
    sas_sc                 = "false"
    sas_csmp_switch        = "0"
  }
}

# Anti-Brute Force Rules Configuration
variable "anti_brute_force_rules_config" {
  description = "Configuration for anti-brute force rules"
  type = map(object({
    rule_name      = string
    uuid_list      = list(string)
    forbidden_time = optional(number, null)
    fail_count     = optional(number, null)
    span           = optional(number, null)
    default_rule   = optional(bool, false)
    protocol_type = optional(object({
      rdp        = optional(string, "on")
      sql_server = optional(string, "off")
      ssh        = optional(string, "on")
    }), null)
  }))
  default = {
    example_rule = {
      rule_name      = "example-anti-brute-force-rule"
      uuid_list      = ["example-uuid-1", "example-uuid-2"]
      forbidden_time = 360
      fail_count     = 80
      span           = 10
      default_rule   = false
      protocol_type = {
        rdp        = "on"
        sql_server = "off"
        ssh        = "on"
      }
    }
  }
}

# Asset Bindings Configuration
variable "asset_bindings_config" {
  description = "Configuration for asset bindings"
  type = map(object({
    uuid         = string
    auth_version = optional(string, "5")
  }))
  default = {
    example_asset_binding = {
      uuid         = "example-uuid-1"
      auth_version = "5"
    }
  }
}

# Asset Selection Configuration
variable "asset_selection_configs" {
  description = "Configuration for asset selection"
  type = map(object({
    business_type = string
    target_type   = string
    platform      = optional(string, "all")
  }))
  default = {}
}

# Attack Path Configuration
variable "attack_path_configs" {
  description = "Configuration for attack path sensitive assets"
  type = map(object({
    asset_list = list(object({
      instance_id    = string
      vendor         = string
      asset_type     = string
      asset_sub_type = string
      region_id      = string
    }))
  }))
  default = {
    example_attack_path_config = {
      asset_list = [
        {
          instance_id    = "example-instance-id"
          vendor         = 0
          asset_type     = 1
          asset_sub_type = 1
          region_id      = "cn-hangzhou"
        }
      ]
    }
  }
}

# Backup Policies Configuration
variable "backup_policies_config" {
  description = "Configuration for backup policies"
  type = map(object({
    policy_name      = string
    policy           = string
    policy_version   = string
    uuid_list        = list(string)
    policy_region_id = optional(string, null)
  }))
  default = {
    example_backup_policy = {
      policy_name      = "example-backup-policy"
      policy           = "full"
      policy_version   = "1.0.0"
      uuid_list        = ["example-uuid-1"]
      policy_region_id = "cn-hangzhou"
    }
  }
}

# Baseline Strategies Configuration
variable "baseline_strategies_config" {
  description = "Configuration for baseline strategies"
  type = map(object({
    strategy_name      = string
    risk_sub_type_name = string
    custom_type        = optional(string, null)
    end_time           = optional(string, null)
    start_time         = optional(string, null)
    cycle_days         = optional(number, null)
    target_type        = optional(string, null)
    cycle_start_time   = optional(string, null)
  }))
  default = {
    example_baseline_strategy = {
      strategy_name      = "example-baseline-strategy"
      risk_sub_type_name = "SystemDiskRisk"
      custom_type        = "custom"
      end_time           = 20
      start_time         = 8
      cycle_days         = 7
      target_type        = "uuid"
      cycle_start_time   = 12
    }
  }
}

# Check Configuration
variable "create_check_config" {
  description = "Whether to create check configuration"
  type        = bool
  default     = true
}

variable "check_config" {
  description = "Configuration for security checks"
  type = object({
    end_time          = optional(number, 18)
    enable_auto_check = optional(bool, true)
    vendors           = optional(list(string), ["ALIYUN"])
    cycle_days        = optional(list(string), ["1", "2", "3", "4", "5", "6", "7"])
    enable_add_check  = optional(bool, true)
    start_time        = optional(number, 0)
    configure         = optional(string, "all")
    system_config     = optional(bool, false)
    selected_checks = optional(list(object({
      check_id   = number
      section_id = number
    })), [])
  })
  default = {}
}

# File Protection Rules Configuration
variable "file_protection_rules_config" {
  description = "Configuration for file protection rules"
  type = map(object({
    rule_name   = string
    file_paths  = list(string)
    file_ops    = list(string)
    rule_action = string
    proc_paths  = list(string)
    status      = optional(string, "1")
    alert_level = optional(string, "0")
    switch_id   = optional(string, null)
  }))
  default = {
    example_file_protection_rule = {
      rule_name   = "example-file-protection-rule"
      file_paths  = ["/etc/passwd", "/etc/shadow"]
      file_ops    = ["read", "write"]
      rule_action = "alert"
      proc_paths  = ["/usr/bin/vim", "/bin/cat"]
      status      = "1"
      alert_level = "2"
    }
  }
}

# User Define Rules Configuration
variable "user_define_rules_config" {
  description = "Configuration for user-defined rules"
  type = map(object({
    rule_name        = string
    action_type      = string
    platform         = string
    type             = string
    cmdline          = optional(string, null)
    proc_path        = optional(string, null)
    parent_cmdline   = optional(string, null)
    parent_proc_path = optional(string, null)
    registry_content = optional(string, null)
    registry_key     = optional(string, null)
    file_path        = optional(string, null)
    hash             = optional(list(string), null)
    ip               = optional(string, null)
    new_file_path    = optional(string, null)
    port_str         = optional(string, null)
  }))
  default = {
    example_user_define_rule = {
      rule_name        = "example-user-define-rule"
      action_type      = 0
      platform         = "linux"
      type             = 1
      cmdline          = "example-cmdline"
      proc_path        = "/usr/bin/example-process"
      parent_cmdline   = "parent-cmdline"
      parent_proc_path = "/usr/bin/parent-process"
      hash             = ["example-hash-value"]
    }
  }
}

# Cycle Tasks Configuration
variable "cycle_tasks_config" {
  description = "Configuration for cycle tasks"
  type = map(object({
    task_name         = string
    task_type         = string
    enable            = string
    first_date_str    = string
    interval_period   = string
    period_unit       = string
    target_start_time = string
    target_end_time   = string
    source            = optional(string, null)
    param             = optional(string, null)
  }))
  default = {
    example_cycle_task = {
      task_name         = "example-cycle-task"
      task_type         = 0
      enable            = 1
      first_date_str    = 20230101
      interval_period   = 1
      period_unit       = "D"
      target_start_time = 0
      target_end_time   = 235959
    }
  }
}

# File Upload Limit Configuration
variable "create_file_upload_limit" {
  description = "Whether to create file upload limit configuration"
  type        = bool
  default     = true
}

variable "file_upload_limit_config" {
  description = "Configuration for file upload limits"
  type = object({
    limit = string
  })
  default = {
    limit = "100"
  }
}

# Honeypot Configuration
variable "honeypot_nodes_config" {
  description = "Configuration for honeypot nodes"
  type = map(object({
    node_name                      = string
    available_probe_num            = optional(number, null)
    allow_honeypot_access_internet = optional(bool, null)
    security_group_probe_ip_list   = optional(list(string), null)
  }))
  default = {
    example_honeypot_node = {
      node_name                      = "example-honeypot-node"
      available_probe_num            = 5
      allow_honeypot_access_internet = true
    }
  }
}

variable "honeypot_presets_config" {
  description = "Configuration for honeypot presets"
  type = map(object({
    preset_name         = string
    node_id             = string
    honeypot_image_name = string
    meta = object({
      portrait_option = optional(bool, false)
      burp            = string
      trojan_git      = optional(string, null)
    })
  }))
  default = {
    example_honeypot_preset = {
      preset_name         = "example-honeypot-preset"
      node_id             = "example-node-id"
      honeypot_image_name = "tomcat"
      meta = {
        portrait_option = false
        burp            = "open"
        trojan_git      = "open"
      }
    }
  }
}

variable "honeypots_config" {
  description = "Configuration for honeypots"
  type = map(object({
    honeypot_name       = string
    honeypot_image_id   = string
    honeypot_image_name = string
    node_id             = string
  }))
  default = {}
}

variable "honeypot_probes_config" {
  description = "Configuration for honeypot probes"
  type = map(object({
    display_name    = string
    probe_type      = string
    control_node_id = string
    uuid            = optional(string, null)
    ping            = optional(bool, true)
    arp             = optional(bool, true)
    proxy_ip        = optional(string, null)
    probe_version   = optional(string, null)
    vpc_id          = optional(string, null)
    honeypot_bind_list = optional(list(object({
      honeypot_id = string
      bind_port_list = optional(list(object({
        start_port  = optional(number, null)
        end_port    = optional(number, null)
        bind_port   = optional(bool, null)
        fixed       = optional(bool, null)
        target_port = optional(number, null)
      })), [])
    })), [])
  }))
  default = {}
}

# Image Event Operations Configuration
variable "image_event_operations_config" {
  description = "Configuration for image event operations"
  type = map(object({
    event_type     = string
    operation_code = string
    conditions     = string
    event_key      = optional(string, null)
    event_name     = optional(string, null)
    scenarios      = optional(string, null)
    note           = optional(string, null)
    source         = optional(string, null)
  }))
  default = {}
}

# Log Meta Configuration
variable "log_meta_configs" {
  description = "Configuration for log meta settings"
  type = map(object({
    status = string
  }))
  default = {}
}

# Malicious File Whitelist Configuration
variable "malicious_file_whitelist_configs" {
  description = "Configuration for malicious file whitelist"
  type = map(object({
    operator     = string
    field        = string
    target_value = string
    target_type  = string
    event_name   = optional(string, null)
    source       = optional(string, null)
    field_value  = optional(string, null)
  }))
  default = {}
}

# OSS Scan Configuration
variable "oss_scan_configs" {
  description = "Configuration for OSS scan settings"
  type = map(object({
    config_name               = string
    enable                    = string
    start_time                = string
    end_time                  = string
    bucket_name_list          = list(string)
    key_suffix_list           = list(string)
    scan_day_list             = list(string)
    all_key_prefix            = optional(string, "false")
    key_prefix_list           = optional(list(string), [])
    decompress_max_file_count = optional(number, null)
    decompress_max_layer      = optional(number, null)
    decryption_list           = optional(list(string), [])
    last_modified_start_time  = optional(number, null)
  }))
  default = {}
}

# SAS Trail Configuration
variable "create_sas_trail" {
  description = "Whether to create SAS trail configuration"
  type        = bool
  default     = true
}

# Vulnerability Whitelists Configuration
variable "vul_whitelists_config" {
  description = "Configuration for vulnerability whitelists"
  type = map(object({
    whitelist   = string
    target_info = optional(string, null)
    reason      = optional(string, null)
  }))
  default = {
    example_vul_whitelist = {
      whitelist   = "CVE-2021-1234"
      target_info = "example-target-info"
      reason      = "Testing purposes"
    }
  }
}

# Web Lock Configuration
variable "web_lock_configs" {
  description = "Configuration for web lock settings"
  type = map(object({
    uuid                = string
    defence_mode        = string
    dir                 = string
    local_backup_dir    = string
    mode                = string
    inclusive_file_type = optional(string, null)
    exclusive_dir       = optional(string, null)
    exclusive_file      = optional(string, null)
    exclusive_file_type = optional(string, null)
  }))
  default = {
    example_web_lock_config = {
      uuid                = "example-uuid-1"
      defence_mode        = "audit"
      dir                 = "/var/www/html"
      local_backup_dir    = "/tmp/weblock-backup"
      mode                = "whitelist"
      inclusive_file_type = ".php,.html,.js"
    }
  }
}