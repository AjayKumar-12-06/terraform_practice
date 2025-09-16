output "aws_info"{
    value = aws_instance.condition
}

output "ami_id" {
    value = data.aws_ami.ami.id
  
}