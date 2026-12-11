data "aws_region" "current" {}

# Ephemeral: generated each run, never stored in state. Only written to SSM when
# secrets_version changes (see aws_ssm_parameter.secret_key_base).
ephemeral "random_password" "secret_key_base" {
  length  = 128
  special = false
}

variable "secrets_version" {
  description = "Increment to rotate the generated secrets (writes new SSM values and redeploys)"
  type        = number
  default     = 1
}

variable "arclight_url" {
  description = "Arclight URL"
}

variable "assign_public_ip" {
  default = false
}

variable "capacity_provider" {
  default = "FARGATE"
}

variable "cpu" {
  description = "Task level cpu allocation"
  default     = 256
}

variable "cpu_architecture" {
  default     = null
  description = "ECS task CPU architecture. Valid values are X86_64 and ARM64. Leave null (default) to omit runtime_platform: ECS/EC2 selects the matching image from a multiarch repo per instance type, and Fargate defaults to X86_64. Set explicitly (typically ARM64) for Fargate on Graviton."

  validation {
    condition     = var.cpu_architecture == null || contains(["X86_64", "ARM64"], var.cpu_architecture)
    error_message = "cpu_architecture must be either X86_64 or ARM64."
  }
}

variable "cluster_id" {
  description = "ECS cluster id"
}

variable "custom_env_cfg" {
  description = "General environment name/value configuration"
  default     = {}
}

variable "custom_secrets_cfg" {
  description = "General secrets name/value configuration"
  default     = {}
}

variable "iam_ecs_task_role_arn" {
  description = "ARN for ECS task role"
}

variable "img" {
  description = "Arclight docker img"
}

variable "instances" {
  default = 1
}

variable "listener_arn" {
  description = "ALB (https) listener arn"
}

variable "memory" {
  description = "Task level memory allocation (hard limit)"
  default     = 512
}

variable "name" {
  description = "AWS ECS resources name/alias (service name, task definition name etc.)"
}

variable "network_mode" {
  default = "awsvpc"
}

variable "placement_strategies" {
  description = "Placement strategies (does not apply when capacity provider is FARGATE)"
  default = {
    pack-by-memory = {
      field = "memory"
      type  = "binpack"
    }
  }
}

variable "port" {
  description = "Arclight (puma) port"
  default     = 4000
}

variable "rails_assume_ssl" {
  description = "RAILS to Assume all access will happen through SSL"
  default     = "true"
}

variable "rails_env" {
  description = "RAILS "
  default     = "production"
}

variable "rails_force_ssl" {
  description = "RAILS to forces all access will happen through SSL"
  default     = "true"
}

variable "rails_log_to_stdout" {
  description = "Output Log to STDOUT"
  default     = "true"
}

variable "rails_serve_static_files" {
  description = "Serve Static Fails"
  default     = "true"
}

variable "requires_compatibilities" {
  default = ["FARGATE"]
}

variable "security_group_id" {
  description = "Security group id"
}

variable "site" {
  description = "The site configuration for Arclight"
}

variable "solr_url" {
  description = "Arclight solr url"
}

variable "storage" {
  description = "Task level storage allocation"
  default     = 25
}

variable "subnets" {
  description = "Subnets"
}

variable "tags" {
  description = "Tags for the DSpace backend service"
  default     = {}
  type        = map(string)
}

variable "target_type" {
  default = "ip"
}

variable "thruster_port" {
  description = "Arclight (thruster) port"
  default     = 8080
}

variable "timezone" {
  description = "Timezone"
}

variable "vpc_id" {
  description = "VPC id"
}
