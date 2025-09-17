


provider aws {
	region = "us-west-1"

	skip_credentials_validation = true
  	skip_metadata_api_check     = true
	skip_requesting_account_id  = true   # 👈 add this
  	s3_use_path_style           = true

  	endpoints {
    		s3 = "http://localhost:4566"
  	}
}

resource aws_s3_bucket my_bucket {
	bucket = "name_of_the_bucket"

}
