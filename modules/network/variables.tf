variable "vnet_name" {}
variable "rg_name" {}
variable "location" {}
variable "address_space" {
  type = list(string)
}
variable "subnets" {
  type = map(list(string))
}
# variable "tags" {
#   type    = map(string)
#   default = {}
# }