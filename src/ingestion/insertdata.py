import json
from src.config.settings import Settings
from src.ingestion.api_client import CoinGeckoClient
from src.db.db_conn import SQLServerConnection
from src.db.tables_schema import SchemaManager
from src.db.db_manager import DatabaseManager

class CoinMarketIngestion:
    def __init__(self):
        self.db_conn = SQLServerConnection(
            Settings.DB_SERVER,
            Settings.DB_NAME,
            Settings.DB_USER,
            Settings.DB_PASSWORD
        ).connect()
    
        self.db_manager = DatabaseManager(self.db_conn)
        self.schema_manager = SchemaManager(self.db_manager)
        self.api_client = CoinGeckoClient(
            Settings.API_URL,
            Settings.VS_CURRENCY
        )

    def setup(self):
        self.schema_manager.create_schemas()
        self.schema_manager.create_raw_table()

    def ingest(self):
        data = self.api_client.fetch_market()

        if data:
            insert_query = """
            INSERT INTO raw.coins_markets_raw (coin_id, new_payload, vs_currency)
            VALUES (?, ?, ?)
            """

            rows =[
                (
                    coin.get("id"),
                    json.dumps(coin),
                    Settings.VS_CURRENCY
                )
                for coin in data
            ]

            self.db_manager.executemany(insert_query, rows)

            print(f"Inserted {len(rows)} rows into raw.coins_markets_raw")

if __name__ == "__main__":
    ingestion = CoinMarketIngestion()
    ingestion.setup()
    ingestion.ingest()