module "ec2-server" {
  source = "./modules/ec2"

  server_name = "nginx-1"
  instance_type          = "t3.micro"
  ami                    = "ubuntu26"
  root_block_device_size = 15
  user_data = templatefile("${path.module}/scripts/server-ssm.sh", { app_name = "Server-test" })
}

module "ec2_instance" {
  source  = "./modules/ec2_instance"

  name = "single-instance"

  instance_type = "t3.micro"
  subnet_id     = "subnet-00802056af2dedf7e"

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}