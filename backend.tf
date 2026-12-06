
terraform {
  backend "s3" {
    bucket       = "sathya-terraform-state-20261206"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
