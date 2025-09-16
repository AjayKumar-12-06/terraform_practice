# creating the ec2

resource "aws_instance" "terraform_test" {
    ami = "ami-09c813fb71547fc4f"
    instance_type = "t2.micro"
    vpc_security_group_ids = [aws_security_group.sg.id]

    tags ={
        Name = "terraform_test"
    }
  
}

resource "aws_security_group" "sg" {
    ingress {
        from_port= 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }

    egress {
         from_port = 0
         to_port = 0
         protocol = "-1"
         cidr_blocks  = ["0.0.0.0/0"]
    }
    tags ={
        Name = "creating the security gorup"
    }
  
}