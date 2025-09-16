resource "aws_instance" "var_terraform" {
    ami = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.sg.id]
    
    tags = var.instance_tags
}

resource "aws_security_group" "sg"{
    ingress{
        from_port = var.from_ports
        to_port = 22
        protocol = "tcp"
        cidr_blocks = var.cider
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
      Name = "var_security_group"
    }
}

