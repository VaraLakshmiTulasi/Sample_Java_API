provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web-1" {
  ami                    = "ami-0b6c6ebed2801a5cb"
  instance_type          = "t2.micro"
  key_name               = "Tulasi"
  subnet_id              = "subnet-0c59ab84f6d33201a"
  vpc_security_group_ids = ["sg-0b57664751591f0ec"]


  user_data = <<-EOF
  #!/bin/bash
  sudo apt update -y
  sudo apt install -y openjdk-17-jdk
  sudo apt install nginx -y
  sudo systemctl enable nginx
  sudo systemctl start nginx
  sudo apt install maven -y
  echo $(pwd)
  sleep 20
  echo $(pwd)
  git clone -b java_api https://github.com/VaraLakshmiTulasi/Sample_Java_API.git
  sleep 20
  echo $(pwd)
  cd Sample_Java_API/
  sudo mvn clean package
  cd target/
  sudo chmod +x java-api-0.0.1-SNAPSHOT.jar
  nohup java -jar java-api-0.0.1-SNAPSHOT.jar &


  EOF

  tags = {
    Name = "MyTerraformEC2"
  }
}