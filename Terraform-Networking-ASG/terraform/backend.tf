terraform {
  backend "s3" {
  bucket         = "asg-terraform-state-eshal"
  key            = "algo-asg/terraform.tfstate"
  region         = "us-west-1"
  dynamodb_table = "terraform-locks"
  encrypt        = true
  
  max_retries = 5
  }
}