module "test" {
  source = "git::https://github.com/CloudTechDevOps/terraform0900am.git//Day-9-module"

  region        = "us-east-1"
  ami           = "ami-00be561c77abfcb70"
  instance_type = "t3.micro"
bucket_name = "uday-day9-bucket-123"
}
