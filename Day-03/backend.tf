terraform {
    backend "s3" {
        bucket = "statefilebucket-dec202613"
        key    = "terraform.tfstate"
        region = "us-east-1"
        use_lockfile = true
    }
}