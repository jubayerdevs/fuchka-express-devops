variable "aws_region" { type=string, default="ap-south-1" }
variable "owner" { type=string, default="jubayerdevs" }
variable "ssh_cidr" { type=string, description="Your public IP only, e.g. 203.0.113.10/32" }
variable "ami_id" { type=string, description="Current Amazon Linux AMI ID for the region" }
variable "instance_type" { type=string, default="t3.micro" }
variable "zabbix_server_ip" { type=string, default="CHANGE_ME" }
