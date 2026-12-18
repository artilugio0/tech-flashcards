# Static pods


- Pods whose configuration is not initially read from the API Server, but from files in the filesystem
- Kubelet reads their definitions from files in `/etc/kubernetes/manifests/` and starts the pods
- Usually used to start some of the control plane components such as the API Server to avoid the chicken and egg problem

## Tags

- kubernetes
- architecture
