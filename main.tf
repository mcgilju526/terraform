terraform {
  required_version = ">= 1.5.7"
}

provider "aws" {
  region  = "us-east-1"
  profile = "default"
}

resource "aws_s3_bucket" "terraform_local" {
  bucket = "justin-terraform-lab-20261123"
}
