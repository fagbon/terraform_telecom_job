locals {
  mappings = {
    RegionMap = {
      us-east-1 = {
        RedHat9 = "ami-026ebd4cfe2c043b2"
      }
      us-east-2 = {
        RedHat9 = "ami-02b8534ff4b424939"
      }
      us-west-1 = {
        RedHat9 = "ami-0dc8c969d30e42996"
      }
      us-west-2 = {
        RedHat9 = "ami-00aa0673b34e3c150"
      }
    }
  }
  stack_name_instance = "04-ec2-instances"
}

locals {
  stack_name = "01-vpc"
}


locals {
  stack_name_interface = "03-ec2-interfaces"
}


locals {
  stack_name_reprds = "reprds"
}

locals {
  stack_name_apprds = "apprds"
}


locals {
  stack_name_reprds_instance = "reprds_instance"
}

locals {
  stack_name_apprds_instance = "apprds_instance"
}
