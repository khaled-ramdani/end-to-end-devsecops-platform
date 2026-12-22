from flask import Flask
import socket
import os 

app = Flask(__name__)



@app.get("/health")
def health():
    return {"status": "ok"},200

@app.get("/info")
def info():
    return {"hostname":socket.gethostname()},200



if __name__ == "__main__":
    port = int (os.environ.get("PORT",5000))
    app.run(host="0.0.0.0", port= port )