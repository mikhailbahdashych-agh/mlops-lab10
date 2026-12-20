variable "bucket_name_prefix" {
  description = "Prefix of the bucket name"
  type        = string
}

variable "region" {
  description = "AWS region of the bucket, used in its name"
  type        = string
}

variable "random_suffix" {
  description = "Random suffix that makes the bucket name globally unique"
  type        = string
}

variable "lifecycle_days" {
  description = "Number of days after which objects are moved to lifecycle_storage_class"
  type        = number
  default     = 90
}

variable "lifecycle_storage_class" {
  description = "Storage class that objects are moved to after lifecycle_days"
  type        = string
  default     = "GLACIER"
}
