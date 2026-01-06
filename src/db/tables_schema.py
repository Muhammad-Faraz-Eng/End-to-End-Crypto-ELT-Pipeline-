class SchemaManager:
    def __init__(self, db_conn):
        self.db_conn = db_conn
    
    def create_schemas(self):
        schemas = ['raw' , 'silver' , 'gold']
        for schema in schemas:
            self.db_conn.execute(
                f"""
                IF NOT EXISTS (SELECT * FROM sys.schemas where name = '{schema}')
                EXEC('CREATE SCHEMA {schema}')
                """
            )
    
    def create_raw_table(self):
        self.db_conn.execute(
            """
            IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coins_markets_raw'
            and schema_id= schema_id('raw'))

            CREATE TABLE raw.coins_markets_raw (
            ingestion_id int identity(1,1) primary key,
            coin_id nvarchar(255),
            new_payload nvarchar(max),
            vs_currency nvarchar(255),
            ingestion_time datetime2 default sysutcdatetime()
            )
            """
        )
