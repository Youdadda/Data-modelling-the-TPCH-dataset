# DBT Snowflake TPCH Analysis

## Project Overview

This project is a personal practice for using dbt with Snowflake, exploring the well-known TPC-H SF1 (Scale Factor 1) dataset. The project implements dbt best practices through a layered, modular approach with comprehensive testing at each layer to ensure data integrity and validate results.

## Dataset

**TPC-H SF1** (Transaction Processing Performance Council Benchmark)
- Scale Factor: 1 (1GB dataset)
- 8 source tables: Customer, Lineitem, Nation, Orders, Part, Partsupp, Region, Supplier
- Standard benchmark for evaluating relational databases

## Project Architecture

### Data Layers

#### 1. **Staging Layer** (`models/staging/`)
Raw data from source tables with consistent naming conventions and initial transformations.

**Models:**
- `stg_tpch_sf1__customer` - Customer dimension
- `stg_tpch_sf1__lineitem` - Order line items
- `stg_tpch_sf1__nation` - Nations reference
- `stg_tpch_sf1__orders` - Customer orders
- `stg_tpch_sf1__part` - Parts catalog
- `stg_tpch_sf1__partsupp` - Part-supplier relationships
- `stg_tpch_sf1__region` - Geographic regions
- `stg_tpch_sf1__supplier` - Supplier information

**Tests:** Uniqueness, not-null constraints, and referential integrity for all models

#### 2. **Intermediate Layer** (`models/intermediate/`)
Business logic transformations and enrichments with geographic and pricing calculations.

**Models:**
- `int_tpch_sf1__customer_geography` - Customers enriched with nation and region
- `int_tpch_sf1__order_pricings` - Orders with calculated item pricing (discount & tax applied)
- `int_tpch_sf1__supplier_geography` - Suppliers enriched with nation and region
- `int_tpch_sf1__supply_cost` - Part-supplier supply cost associations

**Tests:** Uniqueness on surrogate keys and not-null constraints

#### 3. **Marts Layer** (`models/marts/`)
Dimensional and fact tables for analysis and reporting.

**Dimension Models:**
- `dim_customers` - Customer dimension from intermediate layer
- `dim_part` - Part dimension from staging layer
- `dim_supplier` - Supplier dimension from intermediate layer

**Fact Models:**
- `fct_orders` - Orders fact table with profit calculations, referencing all three dimensions

**Tests:** Uniqueness on keys, not-null constraints, and cross-model relationships within the marts layer

## Key Features

- **Naming Conventions:** Consistent prefix-based naming (stg_, int_, dim_, fct_)
- **Testing Strategy:** Layered testing approach - each layer validates its own integrity
- **Data Quality:** Comprehensive tests for uniqueness, not-null, and relationships
- **Macros & Packages:**
  - `dbt-labs/codegen` (v0.14.0) - Model code generation
  - `dbt-labs/dbt_utils` (v1.3.0) - Utility functions (surrogate key generation, tests)

## Getting Started

### Prerequisites
- Snowflake account with appropriate credentials
- dbt CLI installed
- Python 3.8+

### Setup

1. Install dependencies:
   ```bash
   pip install dbt-snowflake
   dbt deps
   ```

2. Configure Snowflake connection in `profiles.yml`

3. Run dbt:
   ```bash
   dbt build                    # Build all models and run tests
   dbt test                     # Run tests only
   dbt run                      # Build models only
   dbt docs generate            # Generate documentation
   dbt docs serve               # Serve documentation locally
   ```

## Testing Coverage

- **Staging Layer:** 39 tests (including unique combinations and relationships)
- **Intermediate Layer:** Tests on surrogate keys and not-null constraints
- **Marts Layer:** Dimension and fact table integrity with dimensional relationships

## Project Structure

```
tpchAnalysis/
├── models/
│   ├── staging/              # Staged data models
│   │   └── _stg_tpch_sf1.yml # Staging model tests
│   ├── intermediate/         # Intermediate transformations
│   │   └── _int_tpch_sf1.yml # Intermediate model tests
│   └── marts/                # Dimensional & fact tables
│       └── _marts_tpch_sf1.yml # Marts model tests
├── analyses/                 # Ad-hoc analyses
├── tests/                    # Custom test files
├── macros/                   # dbt macros
├── seeds/                    # Static data
├── snapshots/                # Change data captures
├── dbt_project.yml           # Project configuration
├── packages.yml              # dbt package dependencies
└── README.md                 # This file
```
## Dashboards & Utilities

### Available Visualizations

- [Profit per Nation](utilities/Profit%20per%20nation.png) - Regional profit analysis across nations
- [Profit per Region](utilities/Profit%20per%20region.png) - Geographic profit distribution by region

## Future Enhancements

- Additional analysis queries for TPC-H benchmark metrics
- Snapshot implementation for slowly changing dimensions
- Performance optimization and materialization strategy refinement
- Custom macros for complex business logic

---

