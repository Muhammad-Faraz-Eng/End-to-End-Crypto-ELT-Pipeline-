import pyodbc

class SQLServerConnection:
    def __init__(self, server, database, username, password):
        self.conn_str=(
            f"Driver={{ODBC Driver 17 for SQL Server}};"
            f"Server={server};"
            f"Database={database};"
            f"UID={username};"
            f"PWD={password};"
        )
    
    def connect(self):
        try:
            return pyodbc.connect(self.conn_str)
        except pyodbc.Error as e:
            print(f"Error connecting to database: {e}")
            return None
