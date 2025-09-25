variable "env" { 
    type = string 
}
variable "project_id"   { 
    type = string  
    default = "decent-rig-471906-h1"
}
variable "region"       { 
    type = string  
}
variable "zone"         { 
    type = string  
}
variable "machine_type" { 
    type = string  
    default = "e2-micro" 
}
variable "ssh_user"     { 
    type = string  
    default = "ubuntu" 
}
variable "public_key_path" { 
    type = string  
}