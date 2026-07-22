# TerraNet — Multi-AZ AWS VPC in Terraform

A production-style Terraform module that provisions a highly-available AWS network
from scratch: VPC, public/private subnets across multiple Availability Zones,
Internet Gateway, NAT Gateway(s), route tables, and optional VPC Flow Logs —
all fully parameterized and reproducible from a single `terraform apply`.

## What it builds

- 1 VPC with DNS support/hostnames enabled
- 2 public subnets (one per AZ) with auto-assigned public IPs
- 2 private subnets (one per AZ)
- 1 Internet Gateway for public egress/ingress
- NAT Gateway(s) for private-subnet egress — toggle between a single shared
  NAT Gateway (cost-optimized) or one per AZ (fully HA) via `single_nat_gateway`
- Public and private route tables with correct associations per subnet
- Optional VPC Flow Logs to CloudWatch, gated behind `enable_flow_logs`, for
  traffic visibility and forensic analysis
- Full output set (VPC ID, subnet IDs, gateway IDs, route table IDs) for
  wiring into downstream modules (EC2, EKS, RDS, etc.)

## Project structure

```
aws-vpc-terraform/
├── main.tf           # VPC, subnets, gateways, route tables, flow logs
├── variables.tf       # inputs with sensible defaults
├── outputs.tf          # exported IDs for downstream modules
├── provider.tf         # AWS provider config
├── terraform.tfvars    # example variable values
└── versions.tf         # Terraform + provider version pins
```

## Design notes

- **Cost vs. HA tradeoff is explicit**: `single_nat_gateway = true` provisions
  one NAT Gateway shared by all private subnets (cheaper, single point of
  failure for egress); setting it to `false` provisions one NAT Gateway per AZ
  for full availability at ~2x the NAT cost.
- **Per-AZ private route tables** so each private subnet can be pointed at
  either the shared NAT Gateway or its own AZ-local one without restructuring
  the module.
- **Flow logs are opt-in** rather than always-on, so the base module stays
  cheap to run and logging can be turned on only where it's needed.

## Deploy

```bash
cd aws-vpc-terraform
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Tear down

```bash
terraform destroy
```

Author: Sakthi Sadayappan — github.com/SakthiS-oss
