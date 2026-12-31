module "network" {
  source      = "../../modules/network"
  vpc_cidr    = "10.0.0.0/16"
  subnet_cidr = "10.0.1.0/24"
}

module "instance" {
  source        = "../../modules/ec2"
  ami           = "ami-0e2c8caa4b6378d8c"
  instance_type = "t3.micro"
  subnet_id     = module.network.subnet_id
}
