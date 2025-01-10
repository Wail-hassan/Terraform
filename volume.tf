resource "openstack_blockstorage_volume_v3" "db_volume" {
  region      = "RegionOne"
  name        = "gamecube-vol-db"
  description = "Persistent volume for the db machine"
  size        = 10
}

resource "openstack_compute_volume_attach_v2" "db_volume_attach" {
  instance_id = openstack_compute_instance_v2.db.id
  volume_id   = openstack_blockstorage_volume_v3.db_volume.id
}
