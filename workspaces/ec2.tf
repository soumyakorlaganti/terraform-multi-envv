resource "aws_instance" "db" {
    ami = "ami-09c813fb71547fc4f"
    vpc_security_group_ids = ["sg-09d1d2bbd714d000f"]
    instance_type = lookup(var.instance_type, terraform.workspace)
}