
variable "service_plan_name" {
  description = "Name of the App Service Plan"
  type        = string
}

variable "app_name" {
  description = "Name of the Azure Web App"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "sku_name" {
  description = "App Service pricing tier"
  type        = string
  default     = "B1"
}

variable "docker_image_name" {
  description = "Docker image name and tag"
  type        = string
}

variable "acr_login_server" {
  description = "ACR login server"
  type        = string
}
variable "container_port" {
  description = "Port used by the backend container"
  type        = number
  default     = 3333
}