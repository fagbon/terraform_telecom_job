# Create oam_ec2_security_group...

resource "aws_security_group" "oam_ec2_security_group" {
  description = "Security Group for OAM Nodes"
  ingress = [
    {
      description      = "ICMP Access"
      protocol         = "icmp"
      from_port        = 8
      to_port          = -1
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "ICMP Access"
      protocol         = "icmp"
      from_port        = 8
      to_port          = -1
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "ICMP Access"
      protocol         = "icmp"
      from_port        = 8
      to_port          = -1
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "UDP Access"
      protocol         = "udp"
      from_port        = 161
      to_port          = 161
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "UDP Access"
      protocol         = "udp"
      from_port        = 161
      to_port          = 161
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "UDP Access"
      protocol         = "udp"
      from_port        = 161
      to_port          = 161
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "TCP Access"
      protocol         = "tcp"
      from_port        = 443
      to_port          = 443
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    }
    # Add other ingress rules as needed...
  ]
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name = "sg:oam-nodes:${var.project_name}-${var.environment}"
  }
}




#create security group for the app_ec2
resource "aws_security_group" "app_ec2_security_group" {
  description = "Security Group for all Application Nodes"
  vpc_id      = aws_vpc.vpc.id
  ingress = [
    {
      description      = "ICMP Access"
      protocol         = "icmp"
      from_port        = 8
      to_port          = -1
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "ICMP Access"
      protocol         = "icmp"
      from_port        = 8
      to_port          = -1
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = "UDP Access"
      protocol         = "udp"
      from_port        = 161
      to_port          = 161
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
    },
    {
      description      = null
      protocol         = 132
      from_port        = -1
      to_port          = -1
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = ["::/0"]
      self             = false
      prefix_list_ids  = null
      security_groups  = null
    },
    {
      protocol         = "tcp"
      from_port        = "5666"
      to_port          = "5666"
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = [var.vpc_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = [var.vpc_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = [var.us_east2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = [var.us_east2_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = [var.us_west2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = [var.us_west2_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4240
      to_port          = 4240
      cidr_blocks      = ["100.65.0.0/16"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 443
      to_port          = 443
      cidr_blocks      = ["0.0.0.0/0"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = [var.vpc_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = [var.vpc_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = [var.vpc_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = [var.vpc_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = [var.us_west2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = [var.us_west2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = [var.us_west2_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = [var.us_west2_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = [var.us_east2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = [var.us_east2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = [var.us_east2_secondary_cidr]
      ipv6_cidr_blocks = ["::/0"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = [var.us_east2_secondary_cidr]
      ipv6_cidr_blocks = ["::/0"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
    },
    {
      protocol         = "tcp"
      from_port        = 4251
      to_port          = 4251
      cidr_blocks      = ["100.65.0.0/16"]
      ipv6_cidr_blocks = ["::/0"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
    },
    {
      protocol         = "tcp"
      from_port        = 4242
      to_port          = 4242
      cidr_blocks      = ["100.65.0.0/16"]
      ipv6_cidr_blocks = ["::/0"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
    }
  ]

  tags = {
    Name = "sg:app:nodes:${var.project_name}-${var.environment}"
  }
}


#create security group for the data_base
resource "aws_security_group" "data_base_security_group" {
  description = "Open database for access"
  vpc_id      = aws_vpc.vpc.id
  ingress = [
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = [var.vpc_cidr]
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = null
      security_groups  = null
      self             = false
      description      = "TCP access"
    },
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = [var.vpc_secondary_cidr]
      ipv6_cidr_blocks = ["::/0"]
      self             = true
      description      = "TCP access"
      prefix_list_ids  = null
      security_groups  = null
    },
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = [var.us_east2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = [var.us_east2_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = [var.us_west2_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = [var.us_west2_secondary_cidr]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    },
    {
      protocol         = "tcp"
      from_port        = "3306"
      to_port          = "3306"
      cidr_blocks      = ["100.65.0.0/16"]
      description      = "TCP access"
      self             = false
      prefix_list_ids  = null
      security_groups  = null
      ipv6_cidr_blocks = ["::/0"]
    }
  ]

  tags = {
    Name = "sg:rds:mysql:${var.project_name}-${var.environment}"
  }
} 