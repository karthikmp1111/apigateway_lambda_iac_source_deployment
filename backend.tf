terraform {
  backend "s3" {
    bucket         = "mch-terraform-state-bucket"
    key            = "apigateway/${var.env}/terraform.tfstate"
    region         = "eu-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
