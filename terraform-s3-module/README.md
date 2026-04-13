# terraform-s3-module

Terraform module to create a secure AWS S3 bucket with versioning and encryption.

## Usage

```hcl
module "s3" {
  source      = "git::https://github.com/your-org/terraform-s3-module.git?ref=v1.0.0"
  env         = "dev"
  bucket_name = "app-assets"

  versioning_enabled = true

  tags = {
    Project   = "my-project"
    ManagedBy = "Terraform"
    Owner     = "DevOps"
  }
}
```

## Inputs

| Name               | Description                                   | Type        | Required |
|--------------------|-----------------------------------------------|-------------|----------|
| env                | Environment name (dev, uat, prod)             | string      | yes      |
| bucket_name        | Base name for the bucket (env prefix added)   | string      | yes      |
| versioning_enabled | Enable S3 versioning                          | bool        | no       |
| tags               | Map of tags to apply to all S3 resources      | map(string) | no       |

## Outputs

| Name       | Description              |
|------------|--------------------------|
| bucket_id  | The name/ID of the bucket|
| bucket_arn | The ARN of the bucket    |

## Notes

- Public access is **blocked by default**
- AES256 server-side encryption is applied automatically
- Bucket name is prefixed with `env` to ensure uniqueness across environments
