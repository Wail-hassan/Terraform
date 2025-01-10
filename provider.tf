# Configure the OpenStack Provider
provider "openstack" {
  auth_url                    = "https://cloud-info.univ-lyon1.fr:5000/v3"
  application_credential_id   = "ee6dec4821c340a48576874a5f1f828c"
  region                      = "RegionOne"
}