# resource "openstack_compute_instance_v2" "vm_test" {
#   name        = "une premiere instance"
#   image_name  = var.image_name
#   flavor_name = var.flavor_name
#   # bien penser à mettre le nom de votre clé
#   key_pair    = "KubKey"
#   security_groups = ["default", data.openstack_networking_secgroup_v2.secgroup.name]
# }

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
  count = 2
  name        = "gamecube-worker-${count.index}"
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
  security_groups = ["default", openstack_networking_secgroup_v2.db_sg.name]
  metadata = {
    type = "db"
    groupe = "gamecube"
  }
}


