# envs/staging/backend.tf

terraform {
  backend "s3" {
    bucket  = "tf-state-ayoub-formation"
    key     = "envs/staging/vpc/terraform.tfstate"
    region  = "eu-west-3"
    encrypt = true
  }
}
