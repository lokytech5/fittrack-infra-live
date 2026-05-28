terraform {
  backend "s3" {
    bucket       = "fittrack-tf-state"
    key          = "stage/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
