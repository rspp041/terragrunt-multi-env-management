terraform { 
    source = "git::git@github.com:rspp041/aws-vpc-network-terraform.git//modules/vpc?ref=v1.1.0"
}

include "root" {
    path = find_in_parent_folders()
}

inputs = {
    environment = "Production"
    region_name = "us-west-1"
    public_az = ["us-west-1a", "us-west-1c"]
    private_az = ["us-west-1a", "us-west-1c"]
}