from flask import Flask, request
from datetime import datetime
import pytz

app = Flask(__name__)

@app.route("/")
def index():
    return "Simple Time Zone Server"

@app.route("/time")
def get_time():
    zone = request.args.get("zone", "UTC")

    try:
        timezone = pytz.timezone(zone)
        now = datetime.now(timezone)
        return f"{now.strftime('%Y-%m-%d %H:%M:%S')} ({zone})"
    except Exception:
        return "Invalid timezone", 400


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)

