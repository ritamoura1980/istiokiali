from flask import Flask, jsonify
import time
import random

app = Flask(__name__)

@app.route('/health')
def health():
    return jsonify({"status": "healthy", "service": "data-service"})

@app.route('/data')
def get_data():
    """Retorna dados simulados"""
    # Simula um pequeno processamento
    time.sleep(random.uniform(0.1, 0.5))
    
    data = {
        "service": "data-service",
        "timestamp": time.time(),
        "metrics": {
            "requests_per_minute": random.randint(100, 1000),
            "active_users": random.randint(10, 100),
            "cpu_usage": round(random.uniform(10, 80), 2),
            "memory_usage": round(random.uniform(20, 70), 2)
        }
    }
    
    return jsonify(data)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
