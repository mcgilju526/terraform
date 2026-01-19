terraform {
  required_version = ">= 1.5.7"
}

provider "aws" {
  region  = "us-east-1"
  profile = "default"
}

resource "aws_s3_bucket" "example" {
  bucket = "my-terraform-test-bucket-123456"
  acl    = "private"
}
