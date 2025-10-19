
provider "aws" {
  region  = var.region_name
  profile = var.profile
}

# IAM for SSM
module "iam" {
  source                = "./modules/iam"
  role_name             = "ec2_ssm_role"
  instance_profile_name = "ssm_instance_profile"
}

#Default vpc with 2 AZs on each subnet.
module "vpc" {
  source                   = "./modules/vpc"
  vpc_cidr_block           = "10.0.0.0/16"
  vpc_name                 = "my-vpc"
  availability_zones       = ["us-east-2a", "us-east-2b"]
  public_subnet_cidrs      = ["10.0.3.0/24", "10.0.4.0/24"]
  private_subnet_cidrs     = ["10.0.1.0/24", "10.0.2.0/24"]
  create_ssm_vpc_endpoints = true
  ssm_vpc_endpoint_sg_id   = module.vpc_endpoints_sg.id
  region                   = var.region_name
}

#vpc endpoint for SSM
module "vpc_endpoints_sg" {
  source  = "./modules/vpc_endpoints_sg"
  vpc_id  = module.vpc.vpc_id
  sg_name = "ssm-vpce-sg"
}

# front end SG
module "front_security_group" {
  source  = "./modules/security_group"
  vpc_id  = module.vpc.vpc_id
  sg_name = "frontend-sg"
  ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "HTTP"
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "HTTPs"
    }
  ]
}

# ELB SG that will be used on backend ec2, accessible only from front-end
module "elb_back_security_group" {
  source  = "./modules/security_group"
  vpc_id  = module.vpc.vpc_id
  sg_name = "elb-backend-sg"
  ingress_rules = [
    {
      from_port       = 80
      to_port         = 80
      protocol        = "tcp"
      security_groups = [module.front_security_group.security_group_id] # only from front
      description     = "Allow front sg only"
      cidr_blocks     = []
    },
    {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      security_groups = [module.front_security_group.security_group_id] # only from front
      description     = "Allow front sg only"
      cidr_blocks     = []
    }
  ]
  egress_rules = [
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["10.0.0.0/16"] # or the CIDR of your VPC
      description = "Allow outbound HTTPS to SSM endpoints"
    }
  ]

}

#EC2 AMI AMAZON
data "aws_ami" "amazon_linux2" {
  most_recent = true
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
  owners = ["137112412989"] # Amazon
}

# #EC2 AMI
# data "aws_ami" "ubuntu" {
#   most_recent = true
#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
#   }
#   owners = ["099720109477"] # Canonical
# }

#EC2 frontend, public subnet, not going to create 2 for now
module "frontend1" {
  source               = "./modules/ec2"
  ami_id               = data.aws_ami.amazon_linux2.id
  instance_type        = var.instance_type
  subnet_id            = module.vpc.public_subnet_ids[0]
  security_group_ids   = [module.front_security_group.security_group_id]
  iam_instance_profile = module.iam.instance_profile_name
  instance_name        = "front-public-1"
}

#EC2 backend on private subnet az 1
module "backend1" {
  source               = "./modules/ec2"
  ami_id               = data.aws_ami.amazon_linux2.id
  instance_type        = var.instance_type
  subnet_id            = module.vpc.private_subnet_ids[0]
  security_group_ids   = [module.elb_back_security_group.security_group_id]
  iam_instance_profile = module.iam.instance_profile_name
  instance_name        = "back-private-1"
}

#EC2 backend on private subnet az 2
module "backend2" {
  source               = "./modules/ec2"
  ami_id               = data.aws_ami.amazon_linux2.id
  instance_type        = var.instance_type
  subnet_id            = module.vpc.private_subnet_ids[1]
  security_group_ids   = [module.elb_back_security_group.security_group_id]
  iam_instance_profile = module.iam.instance_profile_name
  instance_name        = "back-private-2"
}

#ELB on private subnet
module "elb" {
  source             = "./modules/elb"
  name               = "int-alb"
  internal           = true
  load_balancer_type = "application"
  security_group_ids = [module.elb_back_security_group.security_group_id]
  subnet_ids         = module.vpc.private_subnet_ids
  vpc_id             = module.vpc.vpc_id

  target_group_attachments = [
    { target_id = module.backend1.instance_id, port = 80 },
    { target_id = module.backend2.instance_id, port = 80 }
  ]
}
