variable "env" {
  description = "Environment name (dev, uat, prod)"
  type        = string
}

variable "bucket_name" {
  description = "Base name of the S3 bucket (env prefix will be added automatically)"
  type        = string
}

variable "versioning_enabled" {
  description = "Enable S3 bucket versioning"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Map of tags to apply to all S3 resources"
  type        = map(string)
  default     = {}
}
