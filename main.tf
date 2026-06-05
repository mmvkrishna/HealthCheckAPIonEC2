resource "aws_security_group" "ec2-sg" {
  name   = "Health-check-instance-security-group"
  vpc_id = var.vpc_id

  ingress {
    description = "EC2 Traffic Ingress"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description      = "EC2 Traffic Egress"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

}

resource "aws_security_group_rule" "ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ec2-sg.id
}

resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  associate_public_ip_address = var.associate_public_ip_address
  availability_zone           = var.availability_zone
  key_name                    = var.keypair_name
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.ec2-sg.id]
  user_data                   = file("userdata.sh")

  root_block_device {
    delete_on_termination = var.delete_on_termination
    volume_size           = var.volume_size
    volume_type           = var.volume_type
  }

  tags = {
    Name = "HealthCheck Service"
  }
}