provider "aws" {
  region = "eu-north-1"

  default_tags {
    tags = {
      Project   = "group3-lab4"
      Owner     = "group3"
      Part      = "monitoring"
      ManagedBy = "terraform"
    }
  }
}
