# Kubeconfig

## Cluster

API server's address + CA certificate


## User

Credentials to authenticate to the cluster


## Context

Cluster + User pair


## Location

`$KUBECONFIG`, otherwise `~/.kube/config`


# Kubernetes cluster

Control plane + Worker nodes


# Reconciliation loop

Controllers monitors its current state and compares it with the desired state. Whenever it sees a difference it acts to try to match the desired state.


# Node

## Definition

Runs kubelet, has a container runtime and runs kube-proxy


## Machine vs Node object

Machine: the actual server where processes run

Node: Node object in the API


# Pod

## Definition

The smallest unit Kubernetes runs. One or more containers grouped that share the same node, same network identity and volumes.


## How are pods created

Kubelet through the CRI creates the namespaces. Then the app processes are started and join those namespaces.

Each container runtime has its own mechanisms to guarantee that the namespaces are not deleted even if app processes die and get restarted.


# Control Plane

## Definition

The part of the system that decides what should happen


## API Server

- Reads and writes to etcd
- The rest of the components talks to it. Components do not directly interact with each other


## etcd

- Consistent distributed key value store
- Stores the cluster state


## Scheduler

- Assigns each pod the node where it should run


## Controller manager

- Runs many controllers
- Each controller runs a reconciliation loop for a specific type of object


## Cloud controller manager

- Talks with the cloud provider


# Important Add-ons


## Add-on: DNS

- Gives services domain names inside the cluster


## Add-on: CNI plugin

- Assigns IP addresses to pods and connects them accross nodes


# Static pods

- Pods whose configuration is not initially read from the API Server, but from files in the filesystem
- Kubelet reads their definitions from files in `/etc/kubernetes/manifests/` and starts the pods
- Usually used to start some of the control plane components such as the API Server to avoid the chicken and egg problem


# Mirror pods

- Objects that kubelet creates through the API Server to represent the static pods created in its node


# Node components

## Container runtime

- Runs containers
- Kubelet talks to it through the container runtime interface (CRI)


## Kube-proxy

- Programs network rules so that traffic to a service reaches one of its pods
- Runs in each node


## kubelet

- Watches for pods assigned to the node, and starts them through the container runtime
- Runs healthchecks on pods and reports status
- Does the same for static pods
- Registers the node
- Restarts pods
- Runs in every node


