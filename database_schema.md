# PC Builder App - Database Schema

## Schema Diagram (ERD)

```mermaid
erDiagram
    users ||--o{ builds : creates
    users ||--o{ sync_queue : has
    builds ||--|{ build_components : contains
    components ||--o{ build_components : used_in
    components ||--o{ prices : has

    users {
        string id PK
        string firebase_uid UK
        string email
        string display_name
        datetime created_at
        datetime updated_at
        datetime last_synced
    }

    components {
        string id PK
        string category
        string name
        string brand
        string model
        json specifications
        string image_url
        integer tdp
        decimal base_price
        string socket_type
        string ram_type
        integer max_ram_speed
        string form_factor
        integer length_mm
        integer height_mm
        string generation
        string performance_tier
        datetime created_at
        datetime updated_at
        datetime last_synced
    }

    builds {
        string id PK
        string user_id FK
        string name
        boolean is_template
        integer compatibility_score
        integer gaming_score
        integer productivity_score
        decimal total_price
        integer total_tdp
        datetime created_at
        datetime updated_at
        datetime last_synced
        boolean is_deleted
    }

    build_components {
        string id PK
        string build_id FK
        string component_id FK
        string category
        datetime added_at
    }

    prices {
        string id PK
        string component_id FK
        string retailer_name
        decimal price
        string url
        string currency
        datetime scraped_at
        boolean is_available
    }

    sync_queue {
        string id PK
        string user_id FK
        string operation
        string table_name
        string record_id
        json data
        string status
        integer retry_count
        datetime created_at
        datetime synced_at
    }
```

---

## Table Definitions

### 1. users

**Purpose**: Store user authentication and profile information

| Column       | Type     | Constraints                         | Description         |
| ------------ | -------- | ----------------------------------- | ------------------- |
| id           | TEXT     | PRIMARY KEY                         | UUID                |
| firebase_uid | TEXT     | UNIQUE, NOT NULL                    | Firebase Auth UID   |
| email        | TEXT     | NOT NULL                            | User email          |
| display_name | TEXT     |                                     | User display name   |
| created_at   | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Account creation    |
| updated_at   | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Last update         |
| last_synced  | DATETIME |                                     | Last Firestore sync |

**Indexes:**

- `idx_users_firebase_uid` ON firebase_uid
- `idx_users_email` ON email

---

### 2. components

**Purpose**: Store PC component information from PCPartPicker

| Column           | Type     | Constraints                         | Description                                    |
| ---------------- | -------- | ----------------------------------- | ---------------------------------------------- |
| id               | TEXT     | PRIMARY KEY                         | UUID                                           |
| category         | TEXT     | NOT NULL                            | CPU, GPU, Motherboard, RAM, Storage, PSU, Case |
| name             | TEXT     | NOT NULL                            | Component name                                 |
| brand            | TEXT     | NOT NULL                            | Manufacturer brand                             |
| model            | TEXT     | NOT NULL                            | Model number                                   |
| specifications   | TEXT     | NOT NULL                            | JSON with detailed specs                       |
| image_url        | TEXT     |                                     | Product image URL                              |
| tdp              | INTEGER  |                                     | Thermal Design Power (watts)                   |
| base_price       | REAL     |                                     | Base price in USD                              |
| socket_type      | TEXT     |                                     | CPU/Motherboard socket (AM4, LGA1700, etc.)    |
| ram_type         | TEXT     |                                     | DDR4, DDR5                                     |
| max_ram_speed    | INTEGER  |                                     | Max RAM speed in MHz                           |
| form_factor      | TEXT     |                                     | ATX, mATX, Mini-ITX, etc.                      |
| length_mm        | INTEGER  |                                     | Physical length (GPU/PSU)                      |
| height_mm        | INTEGER  |                                     | Physical height (CPU cooler)                   |
| generation       | TEXT     |                                     | Product generation/series                      |
| performance_tier | TEXT     |                                     | Budget, Mid-Range, High-End, Enthusiast        |
| created_at       | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |                                                |
| updated_at       | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |                                                |
| last_synced      | DATETIME |                                     | Last PCPartPicker sync                         |

**Indexes:**

- `idx_components_category` ON category
- `idx_components_brand` ON brand
- `idx_components_socket_type` ON socket_type
- `idx_components_ram_type` ON ram_type
- `idx_components_performance_tier` ON performance_tier
- `idx_components_name` ON name (for search)

**Specifications JSON Structure:**

```json
{
  "cpu": {
    "cores": 6,
    "threads": 12,
    "base_clock_ghz": 3.7,
    "boost_clock_ghz": 4.6,
    "cache_mb": 35,
    "integrated_gpu": false
  },
  "gpu": {
    "chipset": "RTX 3060 Ti",
    "vram_gb": 8,
    "vram_type": "GDDR6",
    "memory_bus": 256,
    "cuda_cores": 4864,
    "power_connectors": "8-pin"
  },
  "motherboard": {
    "chipset": "B550",
    "ram_slots": 4,
    "max_ram_gb": 128,
    "pcie_slots": ["PCIe 4.0 x16", "PCIe 3.0 x1"],
    "m2_slots": 2,
    "sata_ports": 6
  },
  "ram": {
    "capacity_gb": 16,
    "speed_mhz": 3200,
    "latency": "CL16",
    "kit_configuration": "2x8GB",
    "voltage": 1.35
  },
  "storage": {
    "type": "SSD",
    "interface": "NVMe",
    "capacity_gb": 1000,
    "read_speed_mbps": 3500,
    "write_speed_mbps": 3000
  },
  "psu": {
    "wattage": 650,
    "efficiency_rating": "80+ Gold",
    "modular": "Full Modular",
    "pcie_connectors": 4,
    "sata_connectors": 8
  },
  "case": {
    "max_gpu_length_mm": 360,
    "max_cpu_cooler_height_mm": 165,
    "drive_bays": { "3.5": 2, "2.5": 4 },
    "fan_mounts": 7,
    "psu_form_factor": "ATX"
  }
}
```

---

### 3. builds

**Purpose**: Store user PC build configurations

| Column              | Type     | Constraints                         | Description                |
| ------------------- | -------- | ----------------------------------- | -------------------------- |
| id                  | TEXT     | PRIMARY KEY                         | UUID                       |
| user_id             | TEXT     | FOREIGN KEY (users.id)              | Build owner                |
| name                | TEXT     | NOT NULL                            | Build name                 |
| is_template         | BOOLEAN  | DEFAULT FALSE                       | Is pre-configured template |
| compatibility_score | INTEGER  | DEFAULT 0                           | Percentage 0-100           |
| gaming_score        | INTEGER  | DEFAULT 0                           | Gaming performance 0-100   |
| productivity_score  | INTEGER  | DEFAULT 0                           | Productivity score 0-100   |
| total_price         | REAL     | DEFAULT 0                           | Sum of component prices    |
| total_tdp           | INTEGER  | DEFAULT 0                           | Total power consumption    |
| created_at          | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |                            |
| updated_at          | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |                            |
| last_synced         | DATETIME |                                     | Last Firestore sync        |
| is_deleted          | BOOLEAN  | DEFAULT FALSE                       | Soft delete flag           |

**Indexes:**

- `idx_builds_user_id` ON user_id
- `idx_builds_is_template` ON is_template
- `idx_builds_updated_at` ON updated_at

---

### 4. build_components

**Purpose**: Many-to-many relationship between builds and components

| Column       | Type     | Constraints                               | Description         |
| ------------ | -------- | ----------------------------------------- | ------------------- |
| id           | TEXT     | PRIMARY KEY                               | UUID                |
| build_id     | TEXT     | FOREIGN KEY (builds.id) ON DELETE CASCADE |                     |
| component_id | TEXT     | FOREIGN KEY (components.id)               |                     |
| category     | TEXT     | NOT NULL                                  | Component category  |
| added_at     | DATETIME | DEFAULT CURRENT_TIMESTAMP                 | When added to build |

**Indexes:**

- `idx_build_components_build_id` ON build_id
- `idx_build_components_component_id` ON component_id
- `unique_build_category` UNIQUE (build_id, category) - One component per category per build

---

### 5. prices

**Purpose**: Store scraped prices from local retailers

| Column        | Type     | Constraints                         | Description        |
| ------------- | -------- | ----------------------------------- | ------------------ |
| id            | TEXT     | PRIMARY KEY                         | UUID               |
| component_id  | TEXT     | FOREIGN KEY (components.id)         |                    |
| retailer_name | TEXT     | NOT NULL                            | Retailer/shop name |
| price         | REAL     | NOT NULL                            | Price amount       |
| url           | TEXT     |                                     | Product page URL   |
| currency      | TEXT     | DEFAULT 'USD'                       | Price currency     |
| scraped_at    | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Last price update  |
| is_available  | BOOLEAN  | DEFAULT TRUE                        | In stock status    |

**Indexes:**

- `idx_prices_component_id` ON component_id
- `idx_prices_retailer` ON retailer_name
- `idx_prices_scraped_at` ON scraped_at

---

### 6. sync_queue

**Purpose**: Queue offline operations for synchronization

| Column      | Type     | Constraints                         | Description                         |
| ----------- | -------- | ----------------------------------- | ----------------------------------- |
| id          | TEXT     | PRIMARY KEY                         | UUID                                |
| user_id     | TEXT     | FOREIGN KEY (users.id)              |                                     |
| operation   | TEXT     | NOT NULL                            | INSERT, UPDATE, DELETE              |
| table_name  | TEXT     | NOT NULL                            | Target table                        |
| record_id   | TEXT     | NOT NULL                            | Target record ID                    |
| data        | TEXT     |                                     | JSON payload                        |
| status      | TEXT     | DEFAULT 'pending'                   | pending, syncing, completed, failed |
| retry_count | INTEGER  | DEFAULT 0                           | Sync retry attempts                 |
| created_at  | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |                                     |
| synced_at   | DATETIME |                                     | Successful sync time                |

**Indexes:**

- `idx_sync_queue_user_id` ON user_id
- `idx_sync_queue_status` ON status
- `idx_sync_queue_created_at` ON created_at

---

## Compatibility Rules

### Critical Incompatibilities (Red)

1. **CPU ↔ Motherboard**: `cpu.socket_type != motherboard.socket_type`
2. **RAM ↔ Motherboard**: `ram.ram_type != motherboard.ram_type`
3. **GPU ↔ Case**: `gpu.length_mm > case.max_gpu_length_mm`
4. **PSU Insufficient**: `build.total_tdp > psu.wattage * 0.8`
5. **Motherboard ↔ Case**: `motherboard.form_factor` not supported by case

### Warnings (Yellow)

1. **PSU Headroom**: `psu.wattage < build.total_tdp * 1.2`
2. **RAM Speed**: `ram.speed_mhz > motherboard.max_ram_speed`
3. **CPU Cooler**: `cpu_cooler.height_mm > case.max_cpu_cooler_height_mm - 5`
4. **Single RAM Stick**: Only 1 RAM module (performance loss)

### Performance Calculations

**Gaming Score Algorithm:**

```
gaming_score = (
  gpu_tier_score * 0.50 +
  cpu_tier_score * 0.30 +
  ram_speed_score * 0.10 +
  storage_speed_score * 0.10
)
```

**Productivity Score Algorithm:**

```
productivity_score = (
  cpu_cores_score * 0.40 +
  ram_capacity_score * 0.30 +
  gpu_tier_score * 0.20 +
  storage_speed_score * 0.10
)
```

**Bottleneck Detection:**

- CPU/GPU mismatch > 2 performance tiers
- RAM speed < CPU recommended speed
- Storage speed limiting overall performance

---

## Data Synchronization Strategy

### Local-First Operations

1. All reads from SQLite
2. All writes to SQLite immediately
3. Queue sync operations in `sync_queue`
4. Background sync when online

### Sync Process

1. Check connectivity
2. Authenticate with Firebase
3. Process `sync_queue` in order
4. Update Firestore
5. Mark as synced
6. Update `last_synced` timestamps

### Conflict Resolution

- **Last-Write-Wins**: Compare `updated_at` timestamps
- **User Builds**: Keep both versions with conflict suffix
- **Component Data**: Server data takes precedence

---

## Sample Queries

### Get all components for a category with filters

```sql
SELECT c.*,
       GROUP_CONCAT(p.price) as prices,
       GROUP_CONCAT(p.retailer_name) as retailers
FROM components c
LEFT JOIN prices p ON c.id = p.component_id
WHERE c.category = 'CPU'
  AND c.brand IN ('AMD', 'Intel')
  AND c.base_price BETWEEN 100 AND 300
  AND c.performance_tier = 'Mid-Range'
GROUP BY c.id
ORDER BY c.base_price ASC;
```

### Get complete build with all components

```sql
SELECT b.*,
       bc.category,
       c.name as component_name,
       c.brand,
       c.image_url,
       c.base_price,
       c.tdp
FROM builds b
LEFT JOIN build_components bc ON b.id = bc.build_id
LEFT JOIN components c ON bc.component_id = c.id
WHERE b.id = ? AND b.is_deleted = 0;
```

### Get compatibility issues for a build

```sql
-- Check socket compatibility
SELECT 'Socket Mismatch' as issue,
       cpu.socket_type as cpu_socket,
       mobo.socket_type as mobo_socket
FROM build_components bc_cpu
JOIN components cpu ON bc_cpu.component_id = cpu.id
JOIN build_components bc_mobo ON bc_cpu.build_id = bc_mobo.build_id
JOIN components mobo ON bc_mobo.component_id = mobo.id
WHERE bc_cpu.build_id = ?
  AND bc_cpu.category = 'CPU'
  AND bc_mobo.category = 'Motherboard'
  AND cpu.socket_type != mobo.socket_type;
```

### Get pending sync operations

```sql
SELECT *
FROM sync_queue
WHERE user_id = ?
  AND status = 'pending'
  AND retry_count < 3
ORDER BY created_at ASC
LIMIT 10;
```

---

## Migration Strategy

### Version 1 (Initial Schema)

- Create all tables
- Add indexes
- Insert template builds
- Seed with sample components

### Version 2 (Future)

- Add user preferences table
- Add component reviews/ratings
- Add build likes/favorites
- Add notification settings

---

## Backup & Data Export

### Export Build Format (JSON)

```json
{
  "build_id": "uuid",
  "name": "Gaming Build #1",
  "components": [
    {
      "category": "CPU",
      "name": "AMD Ryzen 5 5600X",
      "price": 199.99
    }
  ],
  "compatibility_score": 100,
  "total_price": 1249.99,
  "total_tdp": 420,
  "created_at": "2025-11-18T00:00:00Z"
}
```

### Backup Strategy

1. Local SQLite file backup
2. Firestore automatic backup
3. User-initiated export to JSON
4. Scheduled cloud backup (weekly)
