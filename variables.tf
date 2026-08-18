variable "bucket_prefix" {
  type        = string
  description = "A prefix applied to the S3 bucket created to ensure a unique name."
}

variable "bucket_region" {
  type        = string
  description = "The region to create the S3 bucket in"
}

variable "bucket_sse_algorithm" {
  type        = string
  description = "Encryption algorithm to use on the S3 bucket. Currently only AES256 is supported"
  default     = "AES256"
}

variable "workspaces" {
  type        = list(string)
  description = "A list of terraform workspaces that IAM Roles/Policy will be created for"
}

variable "assume_policy" {
  type        = map(string)
  description = "A map that allows you to specify additional AWS principles that will be added to the backend roles assume role policy"

  default = {}
}

# Brighte fork addition.
# Optional S3 access-logging config for the state bucket. Set to null (default)
# to skip the block entirely — matches upstream DNX 1.1.0 behaviour.
variable "logging" {
  type = object({
    target_bucket = string
    target_prefix = string
  })
  description = "Optional S3 access-logging configuration for the state bucket. When null, no logging block is emitted."
  default     = null
}

# Brighte fork addition.
# Map keyed by workspace name → list of extra S3 resource ARNs to include in
# the restricted role's inline policy (s3:GetObject/PutObject statement).
# Used to preserve grants to legacy env:/<workspace>-* state prefixes that
# were added out-of-band and are load-bearing.
variable "restricted_extra_resource_prefixes" {
  type        = map(list(string))
  description = "Per-workspace list of extra S3 resource ARNs granted to the restricted role. Keyed by workspace name; values concatenated with the default env:/<workspace>/* grant."
  default     = {}
}
