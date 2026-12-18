# Object

- Record in etcd written by the API Server
- Represents one thing in the cluster


# Object kind

Defines what type an object has, what it represents


# Namespace

Named partition inside a cluster that groups objects

It provides:

- Scope for names
- A unit for policies
- A unit for cleanup


# Labels

key/value pairs that identify and group objects


# Selector

Query that finds objects by their labels


# Annotation

key/value pairs that contain additional data for the object. Cannot be used in selectors
