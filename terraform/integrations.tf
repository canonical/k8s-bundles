# Copyright 2024 Canonical Ltd.
# See LICENSE file for licensing details.

data "juju_model" "target" {
  name  = var.model
  owner = var.model_owner
}

resource "juju_integration" "k8s_cluster_integration" {
  model_uuid = data.juju_model.target.uuid
  application {
    name      = module.k8s.app_name
    endpoint  = module.k8s.provides.k8s_cluster
  }
  application {
    name      = module.k8s_worker.app_name
    endpoint  = module.k8s_worker.requires.cluster
  }
}

resource "juju_integration" "k8s_containerd" {
  model_uuid = data.juju_model.target.uuid
  application {
    name      = module.k8s.app_name
    endpoint  = module.k8s.provides.containerd
  }
  application {
    name      = module.k8s_worker.app_name
    endpoint  = module.k8s_worker.requires.containerd
  }
}

resource "juju_integration" "k8s_cos_worker_tokens" {
  model_uuid = data.juju_model.target.uuid
  application {
    name      = module.k8s.app_name
    endpoint  = module.k8s.provides.cos_worker_tokens
  }
  application {
    name      = module.k8s_worker.app_name
    endpoint  = module.k8s_worker.requires.cos_tokens
  }
}
