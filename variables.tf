variable "aws_profile" {
  description = "The name of the AWS profile created and stored AWS keys locally"
}

variable "region" {
  description = "Specify the region in which we want to deploy our resources to"
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "Availabiity zone in which we create subnet and launch the instance"
  default     = "us-east-1a"
}

variable "ami_id" {
  description = "The ID of the AMI to be used"
}

variable "instance_type" {
  description = "The type of the Ec2 instance to be used"
}

variable "associate_public_ip_address" {
  description = "Says whether a public IP should be assigned to Ec2"
}

variable "keypair_name" {
  description = "The name of Key pair created to be used"
}

variable "delete_on_termination" {
  description = "Says whether to delte the EBS volume on termination"
}

variable "volume_size" {
  description = "The size of the EBS volume attached"
}

variable "volume_type" {
  description = "The type of the Volume to be used"
}

variable "vpc_id" {
  description = "VPC ID to be used to launch the EC2 instance"
}

variable "subnet_id" {
  description = "Subnet ID to be Used"
}