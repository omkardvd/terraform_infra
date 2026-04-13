variable "env" {
  description = "Environment name (dev, uat, prod)"
  type        = string
}

variable "instances" {
  description = "List of EC2 instance configurations"
  type = list(object({
    name          = string
    ami           = string
    instance_type = string
    subnet_id     = string
  }))
}

variable "tags" {
  description = "Map of tags to apply to all EC2 instances"
  type        = map(string)
  default     = {}
}
