
from app.extensions import db


class Permission(db.Model):

    __tablename__ = "permissions"

    permission_id = db.Column(
        db.Integer,
        primary_key=True
    )

    permission_name = db.Column(
        db.String(100),
        unique=True,
        nullable=False
    )

    module = db.Column(
        db.String(50),
        nullable=False
    )

    description = db.Column(
        db.String(255)
    )

    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )
