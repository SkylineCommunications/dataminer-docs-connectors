---
uid: Connector_help_Apache_Cassandra_Cluster_Monitor_Technical
---

# Apache Cassandra Cluster Monitor

## About

The Apache Cassandra Cluster Monitor connector uses a virtual connection to collect operational information from an Apache Cassandra cluster.

It monitors cluster nodes, roles, keyspaces, tables, repair history, system checks, disk and partition usage, tombstones, latency, and TLS certificates.

## Configuration

### Connections

#### Virtual Connection - Main

This connector uses a virtual connection and does not require connection information during element creation.

### Initialization

After you create the element, configure the cluster connection on the **Connector Settings** page.

1. In **IP**, enter one or more IPv4 addresses separated by a semicolon.

1. In **Port**, enter the native transport port. The default is *9042*.

1. In **User Name**, enter the Cassandra username.

1. In **Password**, enter the Cassandra password.

1. In **TLS**, enable or disable Transport Layer Security.

1. If TLS is enabled, configure **Check Certificate Revocation** and **TLS Validation** according to the cluster security policy.

1. Use **Reset Connection** after you change the connection settings.

## How to Use

### Cluster and Node Overview

Use the **General** page to view the cluster name and overall connection status.

Use the **Nodes** table and the **Data Centers**, **Roles**, and **Tables** pages to inspect cluster topology and the objects associated with each node.

Node host names are displayed when available. For nodes with peer settings, the connector uses the configured host name or a fully qualified domain name learned from the listen address.

### System Checks

Use the **System Checks** page to enable and run Cassandra system checks.

The seed check can recognize IPv4, IPv6, and fully qualified domain name seed entries. It resolves FQDN seed entries and reports unknown seeds, inconsistent seed sets, or datacenters with fewer configured seeds.

### Storage and Performance

Use the **Disk Usage** and **Partition Size** pages to review storage and partition metrics for individual nodes.

Use the **Tombstones**, **Local Read Latency**, **Local Write Latency**, **Local Scan Latency**, **Coordinator Read Latency**, **Coordinator Write Latency**, and **Coordinator Scan Latency** pages to compare performance indicators across the cluster.

### Repair and Certificate Information

Use the **Repair History** page to review repairs and configure the maximum number of history entries to retain in the table.

Use the **TLS Certificates** page to review certificates returned by the cluster.

## Notes

- Some information pages are visible only when their corresponding virtual table polling option is enabled.
- A failed connection disables further queries until the connection is reset or a subsequent connection succeeds.
