terraform {
    backend "s3" {
        bucket = "statefilebucket-dec202617"
        key    = "terraform.tfstate"
        region = "us-east-1"
        use_lockfile = true
    }
}
