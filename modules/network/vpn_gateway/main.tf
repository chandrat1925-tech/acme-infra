resource "azurerm_public_ip" "vpn_gateway_pip" {
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Dynamic"
  sku                 = "Basic"
  tags                = var.tags
}

resource "azurerm_virtual_network_gateway" "vpn_gateway" {
  name                = var.gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name

  type     = "Vpn"
  vpn_type = "RouteBased"

  active_active = false
  enable_bgp    = false
  sku           = var.sku

  ip_configuration {
    name                          = "vnetGatewayConfig"
    public_ip_address_id          = azurerm_public_ip.vpn_gateway_pip.id
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.gateway_subnet_id
  }

  vpn_client_configuration {
    address_space = var.vpn_client_address_space
    vpn_client_protocols = ["OpenVPN"]
  }

  tags = var.tags
}

resource "azurerm_virtual_network_gateway_connection" "onprem_connection" {
  name                = var.connection_name
  location            = var.location
  resource_group_name = var.resource_group_name

  type                       = "IPsec"
  virtual_network_gateway_id = azurerm_virtual_network_gateway.vpn_gateway.id
  local_network_gateway_id   = azurerm_local_network_gateway.onprem.id

  shared_key = var.shared_key

  ipsec_policy {
    dh_group         = "DHGroup14"
    ike_encryption   = "AES256"
    ike_integrity    = "SHA256"
    ipsec_encryption = "AES256"
    ipsec_integrity  = "SHA256"
    pfs_group        = "PFS14"
    sa_lifetime      = 27000
  }
}

resource "azurerm_local_network_gateway" "onprem" {
  name                = var.local_gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name
  gateway_address     = var.onprem_gateway_address
  address_space       = var.onprem_address_space

  tags = var.tags
}
