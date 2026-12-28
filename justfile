# generate a restic repo password
password:
    cat /dev/urandom | tr -dc 'A-Za-z0-9' | head -c 16; echo

# tag nodes
tag:
    kubectl label node ganymede callisto storage-tier=ssd --overwrite
    kubectl label node titan storage-tier=hdd --overwrite

# install cluster age secret
install_secret:
    kubectl create secret generic sops-age-key-file --namespace sops --from-file=key=../cluster.age
