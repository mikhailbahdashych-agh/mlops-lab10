# uses default provider configuration
resource "aws_s3_bucket" "my_bucket" {
  bucket = "aliases-s3-bucket-example-1" # replace with your own unique name
  tags = {
    Name = "aliases-s3-bucket-1"
  }
}

# alias provider specified, it will use its configuration
resource "aws_s3_bucket" "my_bucket_us_west_2" {
  bucket   = "aliases-s3-bucket-example-2" # replace with your own unique name
  provider = aws.us_west_2
  tags = {
    Name = "aliases-s3-bucket-2"
  }
}
