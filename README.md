# ICA0024 Lab 4: Monitoring

CloudWatch dashboard and alarms for group 3's
[app](https://github.com/KarlErikOol/ICA0024-lab4-app). The tasks and the
overview of all parts are in the
[main repo](https://github.com/KarlErikOol/ICA0024-lab4).

## Already set up

- `versions.tf`: Terraform state in the shared bucket, key `monitoring/terraform.tfstate`
- `main.tf`: AWS provider with the group's tags
- The repo variable `AWS_ROLE_ARN`, which the pipeline uses to log in to AWS

## Uses

The app's outputs `app_url` and `instance_ids`, read with `terraform_remote_state`:

```hcl
data "terraform_remote_state" "app" {
  backend = "s3"
  config = {
    bucket = "group3-lab4-tfstate"
    key    = "app/terraform.tfstate"
    region = "eu-north-1"
  }
}
```

## Pipeline

Copy [network.yml](https://github.com/KarlErikOol/ICA0024-lab4/blob/main/.github/workflows/network.yml)
to `.github/workflows/monitoring.yml`. Here the Terraform code is in the repo
root, so remove the `paths:` filters, the `working-directory: network` lines
and the `network/bootstrap` check, and replace `network` with `monitoring` in
the rest.
