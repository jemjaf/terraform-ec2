# Security group for EC2
resource "aws_security_group" "sg_ec2" {
  name        = "${var.server_name}-security-group-ec2"
  description = "Allow inbound traffic to EC2 and all outbound traffic"
  vpc_id      = "vpc-0649c9282b3d93500"

  tags = {
    Name = "Security group for EC2 ${var.server_name}"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.sg_ec2.id
  cidr_ipv4         = "0.0.0.0/0" # Allow all inbound traffic from the internet
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.sg_ec2.id
  cidr_ipv4         = "0.0.0.0/0" # Allow all inbound traffic from the internet
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.sg_ec2.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# EC2 instance
resource "aws_instance" "server" {
  ami                    = local.amis[var.ami]
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.sg_ec2.id]

  user_data                   = var.user_data
  user_data_replace_on_change = true

  root_block_device {
    volume_size = var.root_block_device_size
    volume_type = "gp3"
  }

  iam_instance_profile = aws_iam_instance_profile.iam_instance_profile_ec2.id

  tags = {
    Name = "Server-prod ${var.server_name}"
  }
}

# Elastic IP
resource "aws_eip" "eip" {
  instance = aws_instance.server.id
}

# IAM Role for EC2
resource "aws_iam_role" "iam_role_ec2" {
  name = "${var.server_name}-ec2-instance-role-iam"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy_attachment" "ssm_policy_attachment" {
  name       = "${var.server_name}-ssm-policy-attachment"
  roles      = [aws_iam_role.iam_role_ec2.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "iam_instance_profile_ec2" {
  name = "${var.server_name}-ec2-instance-profile"
  role = aws_iam_role.iam_role_ec2.name
}
