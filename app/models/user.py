
from app.extensions import db
from flask_login import UserMixin
from werkzeug.security import check_password_hash


class User(UserMixin, db.Model):

    __tablename__ = "users"

    user_id = db.Column(db.Integer, primary_key=True)

    department_id = db.Column(
        db.Integer,
        db.ForeignKey("departments.department_id")
    )

    username = db.Column(db.String(50), unique=True, nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)

    password_hash = db.Column(db.String(255), nullable=False)

    first_name = db.Column(db.String(50), nullable=False)
    last_name = db.Column(db.String(50))

    job_title = db.Column(db.String(100))

    account_status = db.Column(
        db.Enum("ACTIVE", "INACTIVE", "LOCKED", "SUSPENDED"),
        default="ACTIVE"
    )

    last_login = db.Column(db.DateTime)
    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )
    updated_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp(),
        server_onupdate=db.FetchedValue()
    )

    def get_id(self):
        return str(self.user_id)

    def check_password(self, password):
        return check_password_hash(self.password_hash, password)

    @property
    def is_active(self):
        return self.account_status == "ACTIVE"
