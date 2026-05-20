module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "kkvpc"

  ami                    = "ami-0f58b397bc5c1f2e8"   # Ubuntu AMI (ap-south-1)
  instance_type          = "t3.micro"
  key_name               = "ram"
  monitoring             = true

  subnet_id              =  module.vpc.public_subnets[0]

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  associate_public_ip_address = true

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}

# =====================================
# Security Group
# =====================================

resource "aws_security_group" "web_sg" {

  name        = "ubuntu-web-sg"
  description = "Allow SSH and HTTP"

  vpc_id = module.vpc.vpc_id

  # SSH Port
  ingress {
    description = "SSH Access"

    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP Port
  ingress {
    description = "HTTP Access"

    from_port   = 80
    to_port     = 80
    protocol    = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Traffic
  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ubuntu-security-group"
  }
}