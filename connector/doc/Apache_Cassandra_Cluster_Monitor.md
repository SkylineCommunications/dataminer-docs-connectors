---
uid: Connector_help_Apache_Cassandra_Cluster_Monitor
description: Monitor Apache Cassandra clusters, nodes, tables, repairs, performance, and system health through a configurable DataMiner virtual connection.
---

# Apache Cassandra Cluster Monitor

## About

The Apache Cassandra Cluster Monitor connector collects operational information from an Apache Cassandra cluster and makes it available through a DataMiner element.

It provides visibility into cluster nodes, roles, keyspaces, tables, repairs, system checks, virtual tables, and read and write latency.

## Key Features

- **Cluster topology monitoring**: Displays cluster, data center, node, rack, and host information.

- **Node operations**: Provides node status, disk usage, partition size, settings, and tombstone metrics.

- **Repair and system checks**: Monitors repair history and evaluates configured Cassandra system checks.

- **Performance monitoring**: Tracks local and coordinator read, scan, and write latency.

- **Secure connectivity**: Supports username and password authentication and optional TLS configuration.

## Use Cases

### Monitor Cassandra cluster health

**Challenge**: Operators need a consolidated view of node status and cluster activity.

**Solution**: Use the nodes and cluster tables to identify node information, data center placement, and current health indicators.

**Benefit**: Operational issues can be detected and investigated from a centralized DataMiner element.

### Analyze storage and partition utilization

**Challenge**: Storage conditions and partition growth can differ across nodes.

**Solution**: Use the disk usage and partition size pages to compare storage-related metrics by node.

**Benefit**: Capacity risks can be identified before they affect cluster operations.

### Review repairs and system configuration

**Challenge**: Repair results and Cassandra system settings can be difficult to correlate.

**Solution**: Use repair history and system check information to review results and configuration-related findings.

**Benefit**: Administrators can prioritize follow-up actions and maintain the cluster more effectively.

## Technical Reference

### Prerequisites

- Network access from the DataMiner Agent to the Cassandra cluster.
- Cassandra credentials with sufficient access to retrieve cluster data.
- A DataMiner System that meets the connector minimum requirements recorded in the connector version history.

> [!NOTE]
> For element creation and configuration details, refer to the [technical documentation](xref:Connector_help_Apache_Cassandra_Cluster_Monitor_Technical).
