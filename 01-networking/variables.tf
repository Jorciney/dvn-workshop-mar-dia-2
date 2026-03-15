variable "tags" {
  type = map(string)
  default = {
    Environment = "production"
    Project     = "DevOps na nuvem"
  }
}
variable "assume_role" {
  type = object({
    arn    = string
    region = string
  })
  default = {
    arn    = "arn:aws:iam::253490786654:role/jdc-role"
    region = "us-east-1"
  }
}

variable "vpc" {
  type = object({
    name                     = string
    cidr_block               = string
    internet_gateway_name    = string
    public_route_table_name  = string
    private_route_table_name = string
    nat_gateway_name         = string
    public_subnets = list(object({
      name                    = string
      cidr_block              = string
      availability_zone       = string
      map_public_ip_on_launch = bool
    }))
    private_subnets = list(object({
      name                    = string
      cidr_block              = string
      availability_zone       = string
      map_public_ip_on_launch = bool
    }))
  })
  default = {
    name                     = "workshop-march-vpc"
    cidr_block               = "10.0.0.0/24"
    public_route_table_name  = "workshop-tf-public-route-table"
    private_route_table_name = "workshop-tf-private-route-table"
    nat_gateway_name         = "workshop-tf-nat-gateway"
    internet_gateway_name    = "workshop-tf-internet-gateway-jdc"
    public_subnets = [
      {
        name                    = "workshop-tf-vpc-public-subnet-us-east-1a"
        cidr_block              = "10.0.0.0/26"
        availability_zone       = "us-east-1a"
        map_public_ip_on_launch = true
      },
      {
        name                    = "workshop-tf-vpc-public-subnet-us-east-1b"
        cidr_block              = "10.0.0.64/26"
        availability_zone       = "us-east-1b"
        map_public_ip_on_launch = true
      }
    ]
    private_subnets = [
      {
        name                    = "workshop-tf-vpc-private-subnet-us-east-1a"
        cidr_block              = "10.0.0.128/26"
        availability_zone       = "us-east-1a"
        map_public_ip_on_launch = false
      },
      {
        name                    = "workshop-tf-vpc-private-subnet-us-east-1b"
        cidr_block              = "10.0.0.192/26"
        availability_zone       = "us-east-1b"
        map_public_ip_on_launch = false
      }
    ]
  }
}
