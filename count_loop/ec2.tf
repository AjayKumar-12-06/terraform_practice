resource "aws_instance" "condition" {
    count = length(var.instance)
    ami = local.ami
    instance_type = var.instance == "mysql" ? "t3.micro":"t2.small"
    vpc_security_group_ids = [aws_security_group.con_sg.id]

    tags = {
        Name = var.instance[count.index]

  
}
}

resource "aws_security_group" "con_sg" {
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      Name = "cond_sg"
    }
  
}

