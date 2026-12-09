terraform {
 required_version = ">= 1.7.0"
 required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } }
 backend "s3" {
  bucket = "CHANGE_ME-terraform-state-bucket"
  key = "fuchka-express/eid-rush.tfstate"
  region = "ap-south-1"
  encrypt = true
  use_lockfile = true
 }
}
