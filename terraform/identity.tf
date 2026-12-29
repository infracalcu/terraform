data "aws_caller_identity" "current" {
  provider = aws.us_east
}
data "aws_region" "current" {
  provider = aws.us_east
}
