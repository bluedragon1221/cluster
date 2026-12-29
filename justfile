# generate a restic repo password
password:
    cat /dev/urandom | tr -dc 'A-Za-z0-9' | head -c 16; echo

# install cluster age secret
install_secret:
    kubectl create secret generic sops-age-key-file --namespace sops --from-file=key=../cluster.age
