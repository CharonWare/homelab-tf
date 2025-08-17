terraform {
 backend "s3" {
   bucket         = "charon-homelab-backend-state"
   key            = "homelab-tf"
   region         = "eu-west-1"
   encrypt        = true
 }
}