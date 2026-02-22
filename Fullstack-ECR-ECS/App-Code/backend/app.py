from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

tasks = []

@app.route("/health")
def health():
    return "ok", 200

@app.route("/tasks", methods=["GET"])
def get_tasks():
    return jsonify(tasks)

@app.route("/tasks", methods=["POST"])
def add_task():
    data = request.json
    tasks.append(data["task"])
    return {"status": "added"}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
