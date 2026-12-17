variable "registry" {
  default = "zotoci.squeak.house"
}
variable "juicepassproxy_tag" {}

target "juicepass" {
  context = "."
  platforms = ["linux/arm64", "linux/amd64"]
  output = [
    "type=image,push=true,name=${registry}/cellivar/juicepassproxy:latest",
    #"type=image,push=true,name=${registry}/cellivar/juicepassproxy:${juicepassproxy_tag}"
  ]
}

group "default" {
  targets = ["juicepass"]
}
