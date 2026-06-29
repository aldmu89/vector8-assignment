from flask import Flask, request
import redis
import os

app = Flask(__name__)

r = redis.Redis(
    host=os.getenv("REDIS_HOST", "localhost"),
    port=int(os.getenv("REDIS_PORT", 6379))
)

@app.get("/")
def home():
    return "Backend is running"

@app.get("/set")
def set_value():
    key = request.args.get("key")
    value = request.args.get("value")
    r.set(key, value)
    return "OK"

@app.get("/get")
def get_value():
    key = request.args.get("key")
    return r.get(key) or "Not found"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)