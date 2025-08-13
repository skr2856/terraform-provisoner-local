provider "aws" {
region = "us-east-1"
}

resource "aws_instance" "ec2-instance" {
ami           = "ami-0de716d6197524dd9"  #Virginia
instance_type = "t2.micro"
key_name      = "vpc-virginia-kp"           
subnet_id     = "subnet-09a2d465ce4d7e159"   #Publicsecuritygroup
vpc_security_group_ids = ["sg-05ca7688fd36cf2b3"]

provisioner "local-exec" {
command = "echo Public IP of the instance created is ${aws_instance.ec2-instance.public_ip}  > public_ip.txt"
}

tags = {
Name = "my_workspace"
}
}
