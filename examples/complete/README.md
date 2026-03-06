# Complete Example

This example demonstrates how to use the Alibaba Cloud Threat Detection module with comprehensive configurations.

## Usage

To run this example you need to execute:

```bash
$ terraform init
$ terraform plan
$ terraform apply
```

Note that this example may create resources which cost money. Run `terraform destroy` when you don't need these resources.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_alicloud"></a> [alicloud](#requirement\_alicloud) | >= 1.195.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_alicloud"></a> [alicloud](#provider\_alicloud) | >= 1.195.0 |

## Features Demonstrated

This example showcases the following threat detection features:

- **Threat Detection Instance**: Creates a Security Center instance with specified configurations
- **Anti-Brute Force Rules**: Configures rules to prevent brute force attacks
- **Asset Management**: Manages asset bindings and selection configurations
- **Attack Path Analysis**: Configures sensitive asset monitoring for attack path analysis
- **Backup Policies**: Sets up backup policies for ransomware protection
- **Baseline Security**: Implements baseline security strategies
- **Security Checks**: Configures automated security compliance checks
- **File Protection**: Sets up file protection rules and monitoring
- **Custom Rules**: Defines user-defined security rules
- **Scheduled Tasks**: Configures cycle tasks for automated security operations
- **Honeypot System**: Deploys honeypot nodes, presets, and probes for threat detection
- **Image Security**: Configures image event operations for container security
- **Log Management**: Sets up log meta configurations for security logging
- **Whitelist Management**: Manages malicious file and vulnerability whitelists
- **OSS Security**: Configures OSS bucket scanning for object storage security
- **Audit Trail**: Sets up SAS trail for security audit logging
- **Web Protection**: Configures web tamper protection

## Configuration

Before running this example, make sure to:

1. Configure your Alibaba Cloud credentials
2. Set the appropriate region in `variables.tf`
3. Review and modify the default configurations as needed
4. Ensure you have the necessary permissions to create Security Center resources

## Example Configuration

The example includes default configurations for:

- Basic Security Center instance setup
- Sample anti-brute force rules
- Example honeypot configurations
- Basic security policies and rules

You can customize these configurations by modifying the variables in `variables.tf` or by providing your own `terraform.tfvars` file.

## Clean Up

To destroy the resources created by this example:

```bash
$ terraform destroy
```

**Note**: Some resources like Security Center instances may have minimum billing periods and cannot be immediately destroyed.