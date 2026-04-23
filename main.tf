module "vpc_mumbai" {
  source        = "./modules/vpc"
  practice_name = var.practice_name  # Pass it here
  project_name  = var.project_name
  vpc_cidr      = var.vpc_cidr
  subnet_cidr   = var.subnet_cidr
}

module "ec2_mumbai" {
  source        = "./modules/ec2"
  practice_name = var.practice_name  # Pass it here
  project_name  = var.project_name
  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  vpc_id        = module.vpc_mumbai.vpc_id
  subnet_id     = module.vpc_mumbai.public_subnet_id
}