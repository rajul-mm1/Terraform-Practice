resource aws_dynamodb_table "my-dynamodb-table" {
  name           = "tf_statefile_table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "tf_statefile_table"
  }
}