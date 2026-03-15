data "aws_subnets" "private" {

  filter {
    name   = "tag:Name"
    values = ["workshop-tf-vpc-private-subnet-us-east-1a", "workshop-tf-vpc-private-subnet-us-east-1b"]
  }
}
