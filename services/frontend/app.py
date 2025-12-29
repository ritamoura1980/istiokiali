from flask import Flask, render_template_string, jsonify
import requests
import os

app = Flask(__name__)

BACKEND_URL = os.getenv('BACKEND_URL', 'http://backend:5000')

HTML_TEMPLATE = """
<!DOCTYPE html>
<html>
<head>
    <title>Istio + Kiali Demo</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 10px;
            backdrop-filter: blur(10px);
        }
        h1 {
            text-align: center;
            margin-bottom: 30px;
        }
        button {
            background: #4CAF50;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            margin: 10px;
            width: calc(50% - 20px);
        }
        button:hover {
            background: #45a049;
        }
        .buttons {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }
        #result {
            margin-top: 20px;
            padding: 20px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 5px;
            min-height: 100px;
        }
        .info {
            background: rgba(255, 255, 255, 0.2);
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Istio + Kiali Demo</h1>
        <div class="info">
            <p><strong>Frontend:</strong> Você está aqui!</p>
            <p><strong>Backend URL:</strong> {{ backend_url }}</p>
            <p>Use os botões abaixo para testar as requisições entre microsserviços.</p>
        </div>
        <div class="buttons">
            <button onclick="callBackend('/health')">Health Check</button>
            <button onclick="callBackend('/api/users')">Get Users</button>
            <button onclick="callBackend('/api/products')">Get Products</button>
            <button onclick="callBackend('/api/slow')">Slow Request (3s)</button>
            <button onclick="callBackend('/api/error')">Trigger Error</button>
            <button onclick="callBackend('/api/data')">Get Data Service</button>
        </div>
        <div id="result">
            <p>Clique em um botão para fazer uma requisição...</p>
        </div>
    </div>
    <script>
        async function callBackend(endpoint) {
            const resultDiv = document.getElementById('result');
            resultDiv.innerHTML = '<p>⏳ Carregando...</p>';
            
            try {
                const response = await fetch('/api/call' + endpoint);
                const data = await response.json();
                
                resultDiv.innerHTML = `
                    <h3>✅ Resposta recebida:</h3>
                    <pre>${JSON.stringify(data, null, 2)}</pre>
                `;
            } catch (error) {
                resultDiv.innerHTML = `
                    <h3>❌ Erro:</h3>
                    <p>${error.message}</p>
                `;
            }
        }
    </script>
</body>
</html>
"""

@app.route('/')
def index():
    return render_template_string(HTML_TEMPLATE, backend_url=BACKEND_URL)

@app.route('/health')
def health():
    return jsonify({"status": "healthy", "service": "frontend"})

@app.route('/api/call/<path:endpoint>')
def call_backend(endpoint):
    try:
        response = requests.get(f"{BACKEND_URL}/{endpoint}", timeout=10)
        return jsonify(response.json())
    except requests.exceptions.Timeout:
        return jsonify({"error": "Backend timeout"}), 504
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
