resource aws_s3_bucket my_app_bkt {
    bucket = "${var.env}-${var.bkt_name}"
     tags = {
    Name        = "tf_app_pract_bkt"
    Environment = var.env
  }
}