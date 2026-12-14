terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "chunnu-munnu-ka-s3-bucket"
    key = "terrform.tf.state"
    region = "eu-north-1"
    dynamodb_table = "Remote-dynaomodb-table"  #this is deprecated now
    # use_lockfile = "true"
  }
}
