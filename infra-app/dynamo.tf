resource "aws_dynamodb_table" "lock_dynamo" {
  name             = "${var.env}-infra-app-Dynamo-Db"
  hash_key         = var.hash_key
  billing_mode     = "PAY_PER_REQUEST"

  attribute {
    name = var.hash_key
    type = "S"
  }
 tags = {
    Name        = "${var.env}-infra-app-Dynamo-Db"
    Environment= var.env
  }
}