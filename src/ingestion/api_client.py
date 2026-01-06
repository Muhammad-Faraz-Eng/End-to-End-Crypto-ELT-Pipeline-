import requests

class CoinGeckoClient:
    def __init__(self, base_url, vs_currency):
        self.base_url = base_url
        self.vs_currency = vs_currency
    
    def fetch_market(self):
        params = {
            "vs_currency": self.vs_currency
        }
        response = requests.get(self.base_url, params=params)
        response.raise_for_status()
        return response.json()