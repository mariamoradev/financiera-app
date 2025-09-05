terraform {
  backend "s3" {
    bucket       = "devteam-terraform-backend" 
    key          = "state/infra.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true                        
  }
}

locals {

  common_tags = {
    Project = var.project_name
    Owner   = var.owner
    Env     = var.env
  }
}
