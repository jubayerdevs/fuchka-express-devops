data "aws_vpc" "default" { default=true }
data "aws_subnets" "default" { filter { name="vpc-id", values=[data.aws_vpc.default.id] } }
resource "aws_security_group" "eid" {
 name="fuchka-eid-rush"
 description="Fuchka extra server"
 vpc_id=data.aws_vpc.default.id
 ingress { description="SSH from owner IP", from_port=22, to_port=22, protocol="tcp", cidr_blocks=[var.ssh_cidr] }
 ingress { description="Zabbix agent from server", from_port=10050, to_port=10050, protocol="tcp", cidr_blocks=["${var.zabbix_server_ip}/32"] }
 egress { from_port=0, to_port=0, protocol="-1", cidr_blocks=["0.0.0.0/0"] }
 tags={Name="fuchka-eid-rush",Owner=var.owner}
}
resource "aws_instance" "eid" {
 ami=var.ami_id
 instance_type=var.instance_type
 subnet_id=data.aws_subnets.default.ids[0]
 vpc_security_group_ids=[aws_security_group.eid.id]
 user_data=templatefile("${path.module}/user_data.sh.tftpl",{zabbix_server_ip=var.zabbix_server_ip})
 tags={Name="fuchka-eid-rush",Owner=var.owner}
}
