terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

resource "aws_s3_bucket" "default" {
}

resource "aws_s3_object" "bootstrap_script" {
  bucket = aws_s3_bucket.default.id
  key    = "myFile.txt"
  source = "myFile.txt"
  
  etag = filemd5("myFile.txt")
}

provider "aws" {

}

