---
uid: Connector_help_Generic_Prometheus_Nagra_OpenTV
---

# Generic Prometheus Nagra OpenTV

Prometheus is an open-source systems monitoring and alerting toolkit. It scrapes metrics from instrumented jobs, either directly or via an intermediary push gateway for short-lived jobs. It stores all scraped samples locally and runs rules over this data to either aggregate and record new time series from existing data, or generate alerts.

The **Generic Prometheus Collector** connector executes queries via HTTP to retrieve the data. This data will then be forwarded to an element created with the **Generic Prometheus Nagra OpenTV** connector, which displays the status and performance of the Nagra OpenTV services.

This connector is derived from the **Generic Prometheus Base Component** connector.

## About

### Version Info

| Range                | Key Features     | Based on     | System Impact     |
|----------------------|------------------|--------------|-------------------|
| 1.0.0.x [SLC Main]   | Initial version  | -            | -                 |

### System Info

| Range     | DCF Integration     | Cassandra Compliant     | Linked Components                                                                | Exported Components     |
|-----------|---------------------|-------------------------|----------------------------------------------------------------------------------|-------------------------|
| 1.0.0.x   | No                  | Yes                     | [Generic Prometheus Collector](xref:Connector_help_Generic_Prometheus_Collector) | -                       |

## Configuration

### Connections

#### Virtual Connection

This connector uses a virtual connection and does not require any input during element creation.

### Initialization

No additional configuration of parameters is needed in a newly created element.

## How to Use

Data is pushed to this connector by an element using the **Generic Prometheus Collector** connector, which means that no data traffic will be seen in the **Stream Viewer**.

### General

This page displays the status of the Nagra OpenTV services, and contains the following tables:

- **Service Status**: The status of each service, per instance and job.
- **Probe Status**: The status of each probe job based on **Accounts Device and Rights Status** entries of that job. The **Job Count** column shows the number of entries that were taken into account.
- **Accounts Device and Rights Status**: The status of the accounts, devices, and rights checks, per instance and job.
- **Request Throughput Status**, **Request Average Response Time Status**, **Request Response Time P95 Status**, and **Request Response Time P99 Status**: The request throughput and response time metrics.
- **Status Summary**: An overview per group and source table, showing the total number of endpoints, the number of endpoints that are up and down, the up ratio, and the aggregated status.

The **Available Services** parameter shows the number of services that are available.

### Configuration

The parameters on the **Configuration** page are needed for the connector to function correctly. Do not remove these.

If the destination parameter is a table column, these rows will be added automatically, but they will not be removed by default. With the **Remove Old Rows After** parameter, you can configure after how much time a row will be removed if no new data has arrived for this row.

The **Missing Metrics** table contains data for which the metric label cannot be mapped to a parameter, meaning that the value cannot be filled in in a parameter. The **Name** of the expected parameter will be filled in, and you can enable alarm monitoring on the **Status** column in order to get an alarm when this happens. Rows from this table will not be removed automatically; to remove these, click the **Delete** button.

The **Executed Parameter Sets** will by default be refreshed every 5 minutes (depending on the Timer Base setting). This displays how many parameter sets were executed during that period. You can enable alarm monitoring on this parameter to get an alarm in case no new values entered with data from the **Generic Prometheus Collector** element.

## Notes

The parameter name determines in which parameter the data will be placed. For more information about the format of the parameter names, refer to the documentation of the [Generic Prometheus Base Component](xref:Connector_help_Generic_Prometheus_Base_Component) connector.
