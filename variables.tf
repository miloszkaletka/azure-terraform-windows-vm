variable "app_environment" {
    type = map(object(
    {
        virtualnetworkname = string
        virtualnetworkcidrblock = string
        subnet_information = map(object(
            {
                cidrblock = string
            }))
        networkinterfacename = string
        publicipaddressname = string
        virtualmachinename = string
    }
))
}


variable "adminpassword" {
  type = string
  description = "This is the addmin passfor for VM"
  sensitive = true
}