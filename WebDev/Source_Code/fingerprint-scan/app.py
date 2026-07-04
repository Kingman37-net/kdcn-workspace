from flask import Flask, send_from_directory
import os

app = Flask(__name__)

@app.route('/')
def index():
    return send_from_directory('.', 'index.html')

@app.route('/<path:filename>')
def static_files(filename):
    return send_from_directory('.', filename)

if __name__ == '__main__':
    # Make sure the script is in the same folder as the HTML/CSS/JS files.
    print("🕵️  Fingerprint Scanner running at http://127.0.0.1:5000")
    app.run(debug=True, host='0.0.0.0', port=5000)
