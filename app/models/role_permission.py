
from app.extensions import db


class RolePermission(db.Model):

    __tablename__ = "role_permissions"

    __table_args__ = (
        db.UniqueConstraint(
            "role_id",
            "permission_id",
            name="uq_role_permission"
        ),
    )

    role_permission_id = db.Column(
        db.Integer,
        primary_key=True
    )

    role_id = db.Column(
        db.Integer,
        db.ForeignKey("roles.role_id"),
        nullable=False
    )

    permission_id = db.Column(
        db.Integer,
        db.ForeignKey("permissions.permission_id"),
        nullable=False
    )

    assigned_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )
