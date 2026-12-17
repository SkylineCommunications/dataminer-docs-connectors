---
uid: Connector_help_Generic_Prometheus_Nagra_OpenTV
---

# Generic Prometheus Nagra OpenTV

## About

The **Generic Prometheus Nagra OpenTV** connector displays the status and performance of the Nagra OpenTV services, based on data that is collected from Prometheus by an element using the **Generic Prometheus Collector** connector.

This connector is derived from the **Generic Prometheus Base Component** connector.

## Key Features

- **Service status**: Shows the status of each Nagra OpenTV service per instance and job.

- **Probe status**: Shows the status of each probe job, derived from the account, device, and rights checks of that job, together with the number of entries.

- **Request metrics**: Shows the request throughput and the average, P95, and P99 response times.

## Use Cases

### Monitor the health of Nagra OpenTV services

**Challenge**: The health of the Nagra OpenTV services is spread over many Prometheus metrics and jobs.

**Solution**: The connector collects the service and probe statuses in tables on a single page, with a status summary per group.

**Benefit**: Operators can see at a glance which services or probes are down or degraded.

## Technical Reference

### Prerequisites

- **A Prometheus instance** is needed as the source of the metrics.

- **An element using the Generic Prometheus Collector connector** is needed to query Prometheus and forward the data to this connector.
