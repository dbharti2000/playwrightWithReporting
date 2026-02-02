output "artifacts_bucket" {
  description = "S3 bucket for pipeline artifacts"
  value       = aws_s3_bucket.artifacts.bucket
}

output "codebuild_project" {
  description = "CodeBuild project name"
  value       = aws_codebuild_project.project.name
}

output "codepipeline_name" {
  description = "CodePipeline name"
  value       = aws_codepipeline.pipeline.name
}
