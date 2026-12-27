# Kubernetes platform (work in progress)

**Status:** early stage. The code creates the AWS host for a Kubernetes lab. Kubernetes is not installed yet.

## What exists

- `bootstrap/`: an S3 bucket for Terraform state, versioned, encrypted, public access blocked, TLS-only.
- `terraform/`: a VPC, one public subnet, a security group that allows SSH from one CIDR only, and one encrypted Debian 12 EC2 instance with IMDSv2 required.
- `ansible/linux-server-hardening/`: my [hardening project](https://github.com/ajotony/linux-server-hardening) as a submodule.

## Planned

- [ ] Harden the host with the submodule
- [ ] Install a cluster
- [ ] Deploy a workload through GitOps

## Run it

The state bucket name in `terraform/versions.tf` is specific to my account; change it to yours.

```bash
cd bootstrap && terraform init && terraform apply && cd ../terraform
# expects a public key at ~/.ssh/production-kubernetes-platform/aws-k8s.pub
MY_CIDR="203.0.113.10/32"   # replace with your public IP
terraform init
terraform plan  -var "ssh_allowed_cidr=$MY_CIDR"
terraform apply -var "ssh_allowed_cidr=$MY_CIDR"
```

The default instance type (`m7i-flex.large`) is billed while it runs. Destroy it when you finish.
