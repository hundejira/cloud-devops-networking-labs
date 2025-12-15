import os
from flask import Flask, jsonify

app = Flask(__name__)

HOSTNAME = os.environ.get("HOSTNAME", "unknown-host")

@app.get("/health")
def health():
    return "ok", 200

@app.get("/hello")
def hello():
    return f"Hello from {HOSTNAME}!", 200

@app.get("/info")
def info():
    return jsonify(
        service="test-app",
        hostname=HOSTNAME,
        env=dict(sorted({k: v for k, v in os.environ.items() if k in ["HOSTNAME", "PORT"]}.items())),
    ), 200

if __name__ == "__main__":
    port = int(os.environ.get("PORT", "5000"))
    app.run(host="0.0.0.0", port=port, debug=False)


