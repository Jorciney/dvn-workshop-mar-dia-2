variable "tags" {
  type = map(string)
  default = {
    Environment = "production"
    Project     = "DevOps na nuvem"
  }
}
variable "assume_role" {
  type = object({
    arn    = string
    region = string
  })
  default = {
    arn    = "arn:aws:iam::253490786654:role/jdc-role"
    region = "us-east-1"
  }
}


variable "remote_backend" {
  type = object({
    s3_bucket_name              = string
    dynamodb_table_name         = string
    dynamodb_table_billing_mode = string
    dynamodb_table_hash_key     = string
  })
  default = {
    s3_bucket_name              = "devops-na-cloud-jdc-remote-bucket"
    dynamodb_table_name         = "devops-na-cloud-jdc-state-locking-table"
    dynamodb_table_billing_mode = "PAY_PER_REQUEST"
    dynamodb_table_hash_key     = "LockID"
  }
}
