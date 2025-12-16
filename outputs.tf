output "cloudfront_domain" {
  description = "Endpoint do CloudFront"
  value       = aws_cloudfront_distribution.site.domain_name
}

output "s3_bucket_name" {
  value = aws_s3_bucket.site.bucket
}
