
from app.extensions import db


class UserRole(db.Model):

    __tablename__ = "user_roles"

    __table_args__ = (
        db.UniqueConstraint(
            "user_id",
            "role_id",
            name="uq_user_role"
        ),
    )

    user_role_id = db.Column(
        db.Integer,
        primary_key=True
    )

    user_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=False
    )

    role_id = db.Column(
        db.Integer,
        db.ForeignKey("roles.role_id"),
        nullable=False
    )

    assigned_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    assigned_by = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=True
    )
