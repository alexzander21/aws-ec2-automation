terraform {
  backend "s3" {
    bucket         = "my-terraform-state-259033777204-us-east-1-an"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    use_lockfile   = true
   }
}
