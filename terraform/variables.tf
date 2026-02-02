variable "aws_region" {
  description = "AWS region to deploy to"
  type        = string
  default     = "eu-west-2"
}

variable "environment" {
  description = "Environment name (used in resource names)"
  type        = string
  default     = "ci"
}

variable "github_owner" {
  description = "GitHub repository owner/org"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository name"
  type        = string
}

variable "github_branch" {
  description = "Branch to build"
  type        = string
  default     = "main"
}

variable "codestar_connection_arn" {
  description = "ARN of the AWS CodeStar Connection for GitHub (create in console)"
  type        = string
}

variable "build_image" {
  description = "CodeBuild Docker image to use"
  type        = string
  default     = "aws/codebuild/standard:7.0"
}
