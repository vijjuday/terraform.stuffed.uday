provider "aws" {
  alias   = "uday-default"
  profile = "default"
  region  = "ap-south-1"
}

provider "aws" {
  alias   = "uday-dev"
  profile = "default"
  region  = "us-east-1"
}
