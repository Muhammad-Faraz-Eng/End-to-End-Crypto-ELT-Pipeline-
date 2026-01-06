class DatabaseManager:
    def __init__(self, connection):
        self.connection = connection
    
    def execute(self ,query, params=None):
        cursor = self.connection.cursor()
        if params:
            cursor.execute(query, params)
        else:
            cursor.execute(query)
        self.connection.commit()
        cursor.close()
    
    def executemany(self, query, params_list):
        cursor= self.connection.cursor()
        executemany = cursor.executemany(query, params_list)
        self.connection.commit()
        cursor.close()