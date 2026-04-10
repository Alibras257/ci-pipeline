from flask import Flask
import socket
import os

app = Flask(__name__)

@app.route('/')
def home():
    hostname = socket.gethostname()
    return f'''
    <html>
        <head><title>Dockerized App</title></head>
        <body style="font-family: Arial; text-align: center; padding: 50px;">
            <h1>🐳 Hello from Docker!</h1>
            <h2>This app is running in a container!</h2>
            <p><strong>Container ID:</strong> {hostname}</p>
            <p><strong>Python Version:</strong> {os.sys.version}</p>
            <hr>
            <p>Built by: DevOps Student</p>
        </body>
    </html>
    '''

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)