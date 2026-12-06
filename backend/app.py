import os
from flask import Flask
from flask_cors import CORS
from dotenv import load_dotenv
from routes.chat_routes import chat_bp

load_dotenv()

app = Flask(__name__)
CORS(app)

app.register_blueprint(chat_bp, url_prefix="/api")

if __name__ == "__main__":
    port = int(os.getenv("PORT", 5000))
    app.run(debug=True, port=port)