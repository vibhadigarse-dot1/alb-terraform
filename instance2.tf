resource "aws_instance" "web2" {
  ami                    = "ami-091138d0f0d41ff90"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_subnet_2.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = "devops52"

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install apache2 -y
              systemctl start apache2
              systemctl enable apache2
              echo "Server 2" > /var/www/html/index.html
              EOF

  tags = {
    Name = "web-server-2"
  }
}
