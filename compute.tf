
data "aws_iam_instance_profile" "ec2" {
  name = var.iam_instance_profile_name
}

resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true
  iam_instance_profile        = data.aws_iam_instance_profile.ec2.name

  user_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y apache2
    systemctl enable apache2
    systemctl start apache2
    echo "<h1>My Terraform Two-Tier Project</h1>" > /var/www/html/index.html
  EOF

  metadata_options {
    http_tokens = "required"
  }

  lifecycle {
    ignore_changes = [user_data]
  }

  root_block_device {
    encrypted   = true
    volume_type = "gp3"
    volume_size = 8
  }

  tags = {
    Name = "${var.name_prefix}-web-server"
  }
}

resource "aws_instance" "db" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.db.id]
  iam_instance_profile   = data.aws_iam_instance_profile.ec2.name

  user_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y mysql-server
    systemctl enable mysql
    systemctl start mysql

    sed -i 's/^bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf

    systemctl restart mysql
  EOF

  metadata_options {
    http_tokens = "required"
  }

  lifecycle {
    ignore_changes = [user_data]
  }

  root_block_device {
    encrypted   = true
    volume_type = "gp3"
    volume_size = 8
  }

  tags = {
    Name = "${var.name_prefix}-db-server"
  }
}
