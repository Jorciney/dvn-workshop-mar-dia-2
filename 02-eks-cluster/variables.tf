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

variable "ecr_repositories" {
  type = list(object({
    name                 = string
    image_tag_mutability = string
  }))

  default = [{
    name                 = "workshop/production/frontend"
    image_tag_mutability = "MUTABLE"
  },
    {
      name                 = "dworkshop/production/backend"
      image_tag_mutability = "MUTABLE"
    }]
}
