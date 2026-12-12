from flask import Flask
from dotenv import load_dotenv

from app.extensions import db, migrate, login_manager, csrf

from app.models import User
from flask_login import current_user

from app.auth import auth

def create_app():
    load_dotenv()

    from config import Config

    app = Flask(__name__)
    app.config.from_object(Config)

    db.init_app(app)
    migrate.init_app(app, db)
    login_manager.init_app(app)
    csrf.init_app(app)

    app.register_blueprint(auth)

    from app.dashboard import dashboard
    app.register_blueprint(dashboard)

    from app.access_explorer import access_explorer
    app.register_blueprint(access_explorer)

    login_manager.login_view = "auth.login"

    @login_manager.user_loader
    def load_user(user_id):
        return db.session.get(User, int(user_id))

    @app.route("/")
    def home():
        return {
            "application": "OBSIDIAN",
            "message": "Database Access Intelligence Platform",
            "status": "Running"
        }

    @app.route("/health")
    def health():
        try:
            from sqlalchemy import text

            db.session.execute(text("SELECT 1"))

            return {
                "application": "OBSIDIAN",
                "database": "Connected",
                "status": "Healthy"
            }

        except Exception:
            app.logger.exception("Database health check failed")

            return {
                "application": "OBSIDIAN",
                "database": "Unavailable",
                "status": "Error"
            }, 503

    return app