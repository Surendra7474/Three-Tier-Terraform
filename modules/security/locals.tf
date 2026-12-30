locals {
  ec2_ingress_source_sgs = {
    alb     = module.alb_sg.security_group_id
    eice    = module.eice_sg.security_group_id
    bastion = module.bastion_sg.security_group_id
  }

  my_public_ip = "${trimspace(data.http.my_ip.response_body)}/32"
}