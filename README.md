# Canonical Kubernetes Bundles

A collection of Juju bundles and overlays to deploy Canonical Kubernetes.

## Overlays
- `etcd-overlay.yaml`: Use Canonical Kubernetes with a high-available etcd cluster.

## Upgrading an existing deployment

The terraform modules moved from the juju provider 0.x line (name-based models) to
the 2.x line (`model_uuid`). Provider 2.x cannot read state written by 0.x directly;
hop through 1.5 first:

1. Point your module refs at this branch and pin the provider in your own root
   config with `version = "~> 1.5"`, then run `terraform init -upgrade`.
2. Run `terraform apply -refresh-only`. This persists the upgraded state; skipping
   it leaves the old state on disk and the next step fails.
3. Remove the temporary pin and run `terraform init -upgrade` again. The lockfile
   resolves provider 2.4.1.
4. `terraform plan` should report no changes.

## Contributing

Please see the [Juju SDK docs](https://juju.is/docs/sdk) for guidelines on enhancements to this repository following best practice guidelines.

