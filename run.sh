#! /usr/bin/env bash

sudo sysctl fs.inotify.max_user_watches=524288
sudo sysctl fs.inotify.max_user_instances=512

systemd-run --scope --user -p "Delegate=yes" kind create cluster
operator-sdk olm status
operator-sdk olm install

# This will update the ClusterServiceVersion manifest with the correct version metadata and image references.
make bundle VERSION=0.0.3 IMG=docker.io/cybra/git-k8s-operator:v0.0.3

# Build the new bundle image:
make bundle-build BUNDLE_IMG=docker.io/cybra/git-k8s-operator-bundle:v0.0.3

# Push the bundle image:
make bundle-push BUNDLE_IMG=docker.io/cybra/git-k8s-operator-bundle:v0.0.3

# make bundle-build bundle-push BUNDLE_IMG="docker.io/cybra/git-k8s-operator-bundle:v0.0.3"

# operator-sdk cleanup git-k8s-operator
# operator-sdk run bundle docker.io/cybra/git-k8s-operator-bundle:v0.0.3
# operator-sdk run bundle-upgrade docker.io/cybra/git-k8s-operator-bundle:v0.0.3

