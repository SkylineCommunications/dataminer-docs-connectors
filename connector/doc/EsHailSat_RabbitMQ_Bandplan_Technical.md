---
uid: Connector_help_EsHailSat_RabbitMQ_Bandplan_Technical
description: Technical reference for configuring and using the EsHailSat RabbitMQ Bandplan connector.
---

# EsHailSat RabbitMQ Bandplan

## About

The **EsHailSat RabbitMQ Bandplan** connector consumes Bandplan requests from RabbitMQ, invokes a configured DataMiner Automation script to process them, and publishes messages to RabbitMQ. It also exposes connection and processing status, counters, and received and sent message history.

The protocol specifies a minimum DataMiner version of **10.6.9.0**.

## Configuration

### Connections

The connector uses a virtual DataMiner connection. The standard connection fields are not used; configure the RabbitMQ endpoint on the **Configuration** page instead.

| Setting | Value |
|---------|-------|
| **IP address/host** | Not required in the DataMiner connection settings |
| **IP port** | Not required in the DataMiner connection settings |
| **Bus address** | Not required |

### RabbitMQ settings

On the **Configuration** page, enter the broker connection and messaging details:

| Setting | Default or guidance |
|---------|---------------------|
| **Host** | Hostname or IP address of the RabbitMQ broker; no default is specified |
| **Port** | *5672* |
| **Virtual Host** | *dma* |
| **Username** and **Password** | Credentials for the RabbitMQ account; no credential defaults are embedded |
| **Use TLS** | Disabled by default. When enabled, set **Port** to match the broker’s TLS listener |
| **Consume Queue** | *q.dma.bandplan.requests* |
| **Publish Exchange** | *bandplan.responses* |
| **Publish Routing Key** | *q.kestra.bandplan.responses* |

The queue and exchange must already exist, with the required bindings and permissions configured on the broker. The connector does not declare queues or exchanges. Configure and verify the broker’s retry and dead-letter policy outside the connector.

**Consumer Enabled** defaults to **Enabled**. For initial setup, leave it disabled until the broker topology and retry policy have been verified. **Broker Retry Policy Verified** is an operator attestation, not an automatic check of the broker configuration; leave it disabled until an authorized operator has completed that verification.

**Prefetch Count** defaults to *1* and accepts values from 1 to 16. The connector uses a sequential consumer.

### Processor settings

The **Processor** page configures the Automation scripts and processing controls:

| Setting | Default or guidance |
|---------|---------------------|
| **Processor Script Name** | *ESH-AS-Bandplan Message Processor* |
| **Processor Execution Timeout** | *90* seconds |
| **Publisher Confirm Timeout** | *10* seconds; supported range is 1 to 10 seconds |
| **Maximum Redeliveries** | *3* |
| **Broker Retry Policy Verified** | Disabled by default; enable only after broker policy verification |
| **Processor Failure Threshold** | *3* consecutive failures |
| **Processor Probe Interval** | *30* seconds |
| **Processor Probe Script Name** | *ESH-AS-Bandplan Transport Health* |

Ensure the named Automation scripts are available on the DataMiner System. Review the processor and broker retry settings against the deployment’s operational requirements before enabling consumption.

## How to Use

### General Page

The **General** page provides connection and consumer status, message counters, timestamps, and test controls.

- **Connect/Disconnect** requests an AMQP session connection or disconnection.
- **Connection Status** reports AMQP connection and publisher-channel readiness. An **Ok** state does not confirm consumer readiness or validate broker topology.
- **Consumer Status** reports the consumer lifecycle independently of connection status.
- The received, sent, failed, acknowledged, requeued, dead-letter-requested, script-failure, and publish-failure counters provide activity and diagnostic information.
- **Test Message Payload** contains the JSON body used by **Send Test Message**. Use **Send Test Message** to request a test publication through the configured exchange and routing key.

### Configuration Page

Use the **Configuration** page to set the RabbitMQ connection, queue, exchange, routing key, and consumer options. Changes to broker connection settings should be followed by a reconnect when the session must be re-established.

### Processor Page

Use the **Processor** page to set the message processor and health-probe script names and configure timeouts, redelivery limits, and failure monitoring. Verify the broker retry policy before attesting it and enabling the consumer.

### Messages Page

The **Messages** page contains two history tables:

- **Received Messages** records the row key, message and correlation IDs, receive time, routing key, processing status, error, message JSON, script result, duration, reply message ID, outcome, message type, and details.
- **Sent Messages** records the row key, message and correlation IDs, send time, routing key, publication status, error, source, message JSON, and details.

The tables retain message bodies, so consider the content and access permissions before using them with sensitive data. **Message Retention Time** defaults to *1440* minutes and applies to local DataMiner history; it is not a RabbitMQ message TTL. **Clear Received** and **Clear Sent** remove the corresponding local history rows; they do not purge broker messages or reset counters.

## Notes

- Connection status reflects publisher readiness only; consumer status is reported separately.
- A publisher confirmation indicates broker acknowledgement, not downstream processing of the message.
- The protocol defines no Web Interface, redundancy setup, DCF interfaces, or DVE-exported connector types.
