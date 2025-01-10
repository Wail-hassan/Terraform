# resource "openstack_compute_instance_v2" "vm_test" {
#   name        = "une premiere instance"
#   image_name  = var.image_name
#   flavor_name = var.flavor_name
#   # bien penser à mettre le nom de votre clé
#   key_pair    = "KubKey"
#   security_groups = ["default", data.openstack_networking_secgroup_v2.secgroup.name]
# }

resource "openstack_networking_secgroup_v2" "db_sg" {
  name        = "gamecube-sg-db"
  description = "Security group for the db machine"
}

resource "openstack_networking_secgroup_rule_v2" "db_sg_rule" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 5432
  port_range_max    = 5432
  remote_ip_prefix  = "worker_fixed_ip/32"  # Replace worker_fixed_ip with the actual IP
  security_group_id = openstack_networking_secgroup_v2.db_sg.id
}

resource "openstack_compute_instance_v2" "front" {
  name        = "gamecube-front"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  key_pair    = "KubKey"
  security_groups = ["default", data.openstack_networking_secgroup_v2.secgroup.name]
  metadata = {
    type = "front"
    groupe = "gamecube"
  }
}

resource "openstack_compute_instance_v2" "worker" {
  name        = "gamecube-worker"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  key_pair    = "KubKey"
  security_groups = ["default", data.openstack_networking_secgroup_v2.secgroup.name]
  metadata = {
    type = "worker"
    groupe = "gamecube"
  }
}

resource "openstack_compute_instance_v2" "db" {
  name        = "gamecube-db"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  key_pair    = "KubKey"
  security_groups = ["default", data.openstack_networking_secgroup_v2.secgroup.name]
  metadata = {
    type = "db"
    groupe = "gamecube"
  }
}


