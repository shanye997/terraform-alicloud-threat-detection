Alibaba Cloud Threat Detection and Security Center Terraform Module

# terraform-alicloud-threat-detection

English | [简体中文](https://github.com/alibabacloud-automation/terraform-alicloud-threat-detection/blob/main/README-CN.md)

Terraform module which creates comprehensive threat detection and security monitoring resources on Alibaba Cloud. This module provides a complete security solution for protecting cloud assets against various cyber threats, including malicious attacks, data breaches, and security vulnerabilities. It integrates multiple security services to provide [comprehensive cloud security protection](https://www.alibabacloud.com/product/security-center) with advanced threat detection capabilities, security compliance monitoring, and automated incident response.

## Usage

This module can be used to deploy a complete threat detection and security monitoring solution for your Alibaba Cloud infrastructure. It supports various security scenarios including anti-brute force protection, honeypot deployment, file protection, vulnerability management, and security compliance monitoring.

```terraform
module "threat_detection" {
  source = "alibabacloud-automation/threat-detection/alicloud"

  # Create Security Center instance
  create_instance = true
  instance_config = {
    payment_type        = "Subscription"
    period              = 1
    version_code        = "level3"
    buy_number          = "10"
    v_core              = "10"
    honeypot_switch     = "1"
    honeypot            = "20"
    vul_switch          = "1"
    threat_analysis_switch = "1"
    sas_sc              = "true"
  }

  # Configure anti-brute force rules
  anti_brute_force_rules_config = {
    ssh_protection = {
      rule_name      = "ssh-brute-force-protection"
      uuid_list      = ["your-server-uuid-1", "your-server-uuid-2"]
      forbidden_time = 360
      fail_count     = 5
      span           = 10
      protocol_type = {
        ssh = "on"
        rdp = "on"
      }
    }
  }

  # Configure honeypot nodes
  honeypot_nodes_config = {
    main_node = {
      node_name           = "security-honeypot-node"
      available_probe_num = 20
      security_group_probe_ip_list = ["0.0.0.0/0"]
    }
  }

  # Configure baseline security strategies
  baseline_strategies_config = {
    security_baseline = {
      strategy_name      = "security-compliance-baseline"
      risk_sub_type_name = "hc_exploit_redis"
      custom_type        = "custom"
      end_time           = "08:00:00"
      start_time         = "05:00:00"
      cycle_days         = 7
      target_type        = "groupId"
    }
  }
}
```

## Examples

* [Complete Example](https://github.com/alibabacloud-automation/terraform-alicloud-threat-detection/tree/main/examples/complete)

<!-- BEGIN_TF_DOCS -->
<!-- Terraform documentation will be automatically generated here -->
<!-- END_TF_DOCS -->

## Submit Issues

If you have any problems when using this module, please opening
a [provider issue](https://github.com/aliyun/terraform-provider-alicloud/issues/new) and let us know.

**Note:** There does not recommend opening an issue on this repo.

## Authors

Created and maintained by Alibaba Cloud Terraform Team(terraform@alibabacloud.com).

## License

MIT Licensed. See LICENSE for full details.

## Reference

* [Terraform-Provider-Alicloud Github](https://github.com/aliyun/terraform-provider-alicloud)
* [Terraform-Provider-Alicloud Release](https://releases.hashicorp.com/terraform-provider-alicloud/)
* [Terraform-Provider-Alicloud Docs](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs)