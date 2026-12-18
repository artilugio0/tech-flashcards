# Pod: How are pods created


Kubelet through the CRI creates the namespaces. Then the app processes are started and join those namespaces.

Each container runtime has its own mechanisms to guarantee that the namespaces are not deleted even if app processes die and get restarted.

## Tags

- kubernetes
- architecture
