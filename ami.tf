provider "aws" {
  region = "us-east-1"
}

terraform {
  backend "s3" {
    bucket            = "terraform-b57"
    key               = "amis/cart/terraform.tfstate"
    region            = "us-east-1"
    dynamodb_table    = "terraform"
  }
}

module "ami" {
  source                = "git::https://dev.azure.com/DevOps-Batches/DevOps57/_git/terraform-ami"
  COMPONENT             = "cart"
  APP_VERSION           = var.APP_VERSION
  APP_PORT              = 8080
}


variable "APP_VERSION" {}
