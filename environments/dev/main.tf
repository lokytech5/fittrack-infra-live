module "network" {
  source       = "git::ssh://git@github.com/lokytech5/fittrack-terraform-modules.git//modules/network?ref=v0.1.0"
  project_name = "fitTrack-dev"
  vpc_cidr     = "10.10.0.0/16"

  public_subnets = {
    a = {
      cidr_block        = "10.0.1.0/24"
      availability_zone = "us-east-1a"
    }

    b = {
      cidr_block        = "10.10.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  private_subnets = {
    a = {
      cidr_block        = "10.10.3.0/24"
      availability_zone = "us-east-1a"
    }

    b = {
      cidr_block        = "10.10.4.0/24"
      availability_zone = "us-east-1b"
    }
  }

  public_route_table_cidr  = "0.0.0.0/0"
  private_route_table_cidr = "0.0.0.0/0"
}

module "ec2" {
  source             = "git::ssh://git@github.com/lokytech5/fittrack-terraform-modules.git//modules/ec2?ref=v0.1.0"
  project_name       = "fitTrack-dev"
  instance_type      = "t3.micro"
  subnet_id          = module.network.private_subnet_ids["a"]
  security_group_ids = [module.network.app_security_group_id]
  root_volume_size   = 20
}

module "s3" {
  source        = "git::ssh://git@github.com/lokytech5/fittrack-terraform-modules.git//modules/s3?ref=v0.1.0"
  project_name  = "fitTrack-dev"
  environment   = "dev"
  bucket_name   = "fittrack-dev-media-uploads-1234567890"
  force_destroy = false
}
