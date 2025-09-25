terraform {
  backend "gcs" {
    bucket = "tf-state-gcp-decent-rig-471906-h1"  # gsutil mb -p YOUR_PROJECT gs://your-unique-tf-state-bucket
    prefix = "multi-env/"
  }
}