data "aws_availability_zones" "available" {
  state    = "available"
  provider = aws.us_east
}
