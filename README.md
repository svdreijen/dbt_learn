## Local Development Setup

This project uses Docker Compose to run a local Spark cluster with persistent metadata storage, simulating a Databricks environment.

### Architecture
- **Apache Spark**: Processing engine (simulates Databricks)
- **PostgreSQL**: Hive metastore for persistent metadata
- **MinIO**: S3-compatible data lake storage
- **Spark Thrift Server**: JDBC/ODBC endpoint for dbt connectivity

### Starting the Environment
```bash
docker-compose up -d
```

### Accessing Services
- **Spark Master UI**: http://localhost:8080
- **Spark Application UI**: http://localhost:4040
- **MinIO Console**: http://localhost:9001 (user: minioadmin, pass: minioadmin)
- **Thrift Server**: localhost:10000 (dbt connects here)
- **PostgreSQL**: localhost:5432 (db: metastore, user: hive, pass: hive)

### Stopping the Environment
```bash
docker-compose down          # Stop services (keeps data)
docker-compose down -v       # Stop and remove volumes (deletes all data)
```

### Data Persistence
All data is stored in `./backend/data/`:
- `postgres/`: Hive metastore metadata
- `minio/`: Data lake files
- `warehouse/`: Local Spark warehouse

