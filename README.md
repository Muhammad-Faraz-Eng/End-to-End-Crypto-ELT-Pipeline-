# End-to-End Crypto ELT Pipeline 🚀

An automated data engineering pipeline that extracts real-time cryptocurrency market data, loads it into SQL Server, and transforms it using dbt (data build tool) for business intelligence.

## 🏗️ Architecture
- **Extraction**: Python-based ingestion using CoinGecko API.
- **Loading**: Automated schema and table creation in SQL Server (pyodbc).
- **Transformation**: Multi-layered dbt modeling (Silver & Gold layers).
- **Orchestration**: Modular Python scripts and dbt CLI.

## 🛠️ Tech Stack
- **Language**: Python 3.12+
- **Database**: Microsoft SQL Server
- **Transformation**: dbt (Data Build Tool)
- **Libraries**: `pyodbc`, `requests`, `python-dotenv`

## 📁 Project Structure
- `src/`: Python source code for API extraction and DB management.
- `cryptodbt/`: dbt project containing models, macros, and tests.
  - `models/silver/`: Staging and typecasting models.
  - `models/gold/`: Fact, Dimension, and Mart models for analytics.
- `sql queries/`: Initial setup scripts.

## 🚀 Getting Started

### 1. Prerequisites
- Python installed
- SQL Server instance running
- ODBC Driver 17 for SQL Server

### 2. Installation
```bash
# Clone the repository
git clone <your-repo-url>

# Create virtual environment
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt
```

### 3. Configuration
Create a `.env` file in the root directory:
```env
DB_SERVER=your_server
DB_NAME=CryptoDB
DB_USER=your_user
DB_PASSWORD=your_password
```

### 4. Run the Pipeline
```bash
# Ingest Data
python -m src.ingestion.insertdata

# Transform with dbt
cd cryptodbt
dbt run
dbt test
```

## 📊 Analytics Layers
- **Silver**: Flattens nested JSON payloads from API and enforces data types.
- **Gold**: 
  - `fct_market_prices`: Time-series market data.
  - `dim_coins`: Unique cryptocurrency dimensions.
  - `mart_market_intelligence`: Dominance, volatility, and liquidity metrics.
  - `mart_supply_dynamics`: Scarcity and inflation analysis.

## 🧪 Testing
Includes dbt generic tests for:
- Column uniqueness and nullity.
- Referential integrity (Relationships).
- Custom range validations (e.g., non-negative prices).
