#Obtenir le security_group avec le tag "tiw-web-access"
data "openstack_networking_secgroup_v2" "secgroup" {
  tags = ["tiw-web-access"]
}

data "openstack_dns_zone_v2" "zone" {
  description = "fonctionnel data"
}