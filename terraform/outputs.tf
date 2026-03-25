output "bucket_name" {
  value = aws_s3_bucket.logs.bucket
}

output "cloudtrail_name" {
  value = aws_cloudtrail.trail.name
}

