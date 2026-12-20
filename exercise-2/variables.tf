variable "regions" {
  description = "AWS regions to create the buckets in"
  type        = list(string)
  default     = ["us-east-1", "us-west-2"]
}

variable "bucket_name_prefix" {
  description = "Prefix of the bucket names"
  type        = string
  default     = "multi-region-bucket"
}

variable "replication_enabled" {
  description = "Whether to replicate objects from the first region's bucket to the second one"
  type        = bool
  default     = true
}
