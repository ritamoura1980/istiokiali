from flask import Flask, jsonify
import requests
import time
import os
import random

app = Flask(__name__)

DATA_SERVICE_URL = os.getenv('DATA_SERVICE_URL', 'http://data-service:5000')

@app.route('/health')
def health():
    return jsonify({"status": "healthy", "service": "backend", "version": "v1"})

@app.route('/api/users')
def get_users():
    users = [
        {"id": 1, "name": "Alice", "email": "alice@example.com"},
        {"id": 2, "name": "Bob", "email": "bob@example.com"},
        {"id": 3, "name": "Charlie", "email": "charlie@example.com"}
    ]
    return jsonify({"service": "backend", "data": users, "version": "v1"})

@app.route('/api/products')
def get_products():
    products = [
        {"id": 1, "name": "Laptop", "price": 999.99},
        {"id": 2, "name": "Mouse", "price": 29.99},
        {"id": 3, "name": "Keyboard", "price": 79.99}
    ]
    return jsonify({"service": "backend", "data": products, "version": "v1"})

@app.route('/api/slow')
def slow_request():
    """Simula uma requisição lenta para demonstrar latência no Kiali"""
    time.sleep(3)
    return jsonify({
        "service": "backend",
        "message": "Esta requisição demorou 3 segundos",
        "version": "v1"
    })

@app.route('/api/error')
def error_request():
    """Simula erros aleatórios para demonstrar no Kiali"""
    if random.random() < 0.5:
        return jsonify({"error": "Erro aleatório gerado!"}), 500
    return jsonify({"service": "backend", "message": "Sucesso!", "version": "v1"})

@app.route('/api/data')
def get_data():
    """Chama o data-service para demonstrar comunicação entre serviços"""
    try:
        response = requests.get(f"{DATA_SERVICE_URL}/data", timeout=5)
        data_result = response.json()
        
        return jsonify({
            "service": "backend",
            "message": "Dados obtidos do data-service",
            "data_service_response": data_result,
            "version": "v1"
        })
    except Exception as e:
        return jsonify({
            "service": "backend",
            "error": f"Erro ao chamar data-service: {str(e)}",
            "version": "v1"
        }), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
