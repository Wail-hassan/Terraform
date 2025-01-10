resource "openstack_dns_recordset_v2" "front_record" {
  zone_id = data.openstack_dns_zone_v2.zone.id
  name    = "front.${data.openstack_dns_zone_v2.zone.name}"
  type    = "A"
  records = [openstack_compute_instance_v2.front.network.0.fixed_ip_v4]
  ttl     = 300
}

resource "openstack_dns_recordset_v2" "worker_record" {
  count   = 2
  zone_id = data.openstack_dns_zone_v2.zone.id
  name    = "worker-${count.index}.${data.openstack_dns_zone_v2.zone.name}"
  type    = "A"
  records = [openstack_compute_instance_v2.worker[count.index].network.0.fixed_ip_v4]
  ttl     = 300
}

resource "openstack_dns_recordset_v2" "db_record" {
  zone_id = data.openstack_dns_zone_v2.zone.id
  name    = "db.${data.openstack_dns_zone_v2.zone.name}"
  type    = "A"
  records = [openstack_compute_instance_v2.db.network.0.fixed_ip_v4]
  ttl     = 300
}