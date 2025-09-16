resource "aws_route53_record" "aws_count" {
    count = length(var.instance)
    zone_id = var.zone_id
    type = "A"
    ttl = 1
    name = var.instance[count.index] == "frontend" ? var.domain_id : "${var.instance[count.index]}.${var.domain_id}"

    #forntend=public_ip
    records = [var.instance[count.index] == "frontend" ? aws_instance.condition[count.index].public_ip : aws_instance.condition[count.index].private_ip]
  
}