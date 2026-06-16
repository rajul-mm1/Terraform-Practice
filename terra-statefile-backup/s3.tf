resource aws_s3_bucket my_state_bucket {
    bucket = "tf-statefile-bkt-tia"
    tags = {
    Name        = "tf_statefile_bkt"
  }
}