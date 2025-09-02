module "stackgen_04163471-e9ea-4d53-a494-a4a3f184d4e2" {
  source              = "./modules/aws_s3_bucket"
  bucket              = "aiden-test-bucket"
  force_destroy       = false
  object_lock_enabled = false
  tags = {
    organization = "stackgen"
  }
}

