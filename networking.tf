resource "openstack_networking_secgroup_v2" "db_sg" {
  name        = "gamecube-sg-db"
  description = "Security group for the db machine"
}

resource "openstack_networking_secgroup_rule_v2" "db_sg_rule" {
  count             = 2
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 5432
  port_range_max    = 5432
  remote_ip_prefix  = openstack_compute_instance_v2.worker[count.index].network.0.fixed_ip_v4
  security_group_id = openstack_networking_secgroup_v2.db_sg.id
}
