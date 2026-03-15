output "vpc_id" {
  value = aws_vpc.this.id
}
output "aws_internet_gateway_id" {
  value = aws_internet_gateway.this.id
}
output "public_subnets" {
  value = aws_subnet.public[*].arn
}
output "private_subnets" {
  value = aws_subnet.public[*].arn
}
