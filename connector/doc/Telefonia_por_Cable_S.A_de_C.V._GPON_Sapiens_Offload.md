---
uid: Connector_help_Telefonia_por_Cable_S.A_de_C.V._GPON_Sapiens_Offload
---

# Telefonia por Cable S.A de C.V. GPON Sapiens Offload

## About

The **Telefonia por Cable S.A de C.V. GPON Sapiens Offload** connector imports session-record CSV files generated from DataMiner Aggregator data and makes the results available in DataMiner overview and database-backed tables.

This virtual connector supports operational analysis across the GPON hierarchy without communicating directly with a network device.

## Use Cases

### Consolidating GPON Session Data

**Challenge**: GPON operational data is produced as separate CSV files for multiple hierarchy levels.

**Solution**: Configure the file paths for each level and trigger the offload actions to parse and load the records into DataMiner.

**Benefit**: Operators can inspect consolidated GPON information in a consistent DataMiner data model.

### Analyzing High-Level Service Performance

**Challenge**: Raw session records do not directly provide consolidated counters and percentages.

**Solution**: The connector groups the records and calculates the Network, Market, Hub, and OLT overview values during the import.

**Benefit**: Operations teams can review service indicators at the level most relevant to their investigation.

### Retaining Detailed Records

**Challenge**: Slot, Port, ONT, and Subscriber data can be too detailed for high-level overview tables.

**Solution**: The connector writes Slot and Port records to database-backed tables and ONT and Subscriber records to Parquet files, and it buffers large ONT and Subscriber inputs.

**Benefit**: Detailed records remain available for analysis, while large imports are processed in manageable batches.
## Technical Reference

> [!NOTE]
> For detailed technical information, refer to our [technical documentation page](xref:Connector_help_Telefonia_por_Cable_S.A_de_C.V._GPON_Sapiens_Offload_Technical).
