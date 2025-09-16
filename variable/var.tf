variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
  
}

variable "instance_type" {
    type = string
    default = "t2.micro"
  
}

variable "instance_tags" {
    type = map 
    default = {
        project = "Testing"
        envronment = "dev"
    }
  
}

variable "from_ports" {
    type = number
    default = 22
  
}

variable "cider" {
    type = list
    default = ["0.0.0.0/0"]
  
}