阿里云威胁检测和安全中心 Terraform 模块

# terraform-alicloud-threat-detection

[English](https://github.com/alibabacloud-automation/terraform-alicloud-threat-detection/blob/main/README.md) | 简体中文

在阿里云上创建全面威胁检测和安全监控资源的 Terraform 模块。该模块为保护云资产免受各种网络威胁（包括恶意攻击、数据泄露和安全漏洞）提供完整的安全解决方案。它集成了多种安全服务，提供[全面的云安全防护](https://www.alibabacloud.com/product/security-center)，具备高级威胁检测能力、安全合规监控和自动化事件响应功能。

## 使用方法

该模块可用于为您的阿里云基础设施部署完整的威胁检测和安全监控解决方案。它支持多种安全场景，包括防暴力破解保护、蜜罐部署、文件保护、漏洞管理和安全合规监控。

```terraform
module "threat_detection" {
  source = "alibabacloud-automation/threat-detection/alicloud"

  # 创建安全中心实例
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

  # 配置防暴力破解规则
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

  # 配置蜜罐节点
  honeypot_nodes_config = {
    main_node = {
      node_name           = "security-honeypot-node"
      available_probe_num = 20
      security_group_probe_ip_list = ["0.0.0.0/0"]
    }
  }

  # 配置基线安全策略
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

## 示例

* [完整示例](https://github.com/alibabacloud-automation/terraform-alicloud-threat-detection/tree/main/examples/complete)

<!-- BEGIN_TF_DOCS -->
<!-- Terraform 文档将在此处自动生成 -->
<!-- END_TF_DOCS -->

## 提交问题

如果您在使用此模块时遇到任何问题，请提交一个 [provider issue](https://github.com/aliyun/terraform-provider-alicloud/issues/new) 并告知我们。

**注意：** 不建议在此仓库中提交问题。

## 作者

由阿里云 Terraform 团队创建和维护(terraform@alibabacloud.com)。

## 许可证

MIT 许可。有关完整详细信息，请参阅 LICENSE。

## 参考

* [Terraform-Provider-Alicloud Github](https://github.com/aliyun/terraform-provider-alicloud)
* [Terraform-Provider-Alicloud Release](https://releases.hashicorp.com/terraform-provider-alicloud/)
* [Terraform-Provider-Alicloud Docs](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs)