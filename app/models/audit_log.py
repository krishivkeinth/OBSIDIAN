
from app.extensions import db


class AuditLog(db.Model):

    __tablename__ = "audit_logs"

    log_id = db.Column(
        db.Integer,
        primary_key=True
    )

    user_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id")
    )

    action_type = db.Column(
        db.String(100),
        nullable=False
    )

    action_description = db.Column(
        db.Text,
        nullable=False
    )

    entity_type = db.Column(db.String(50))

    entity_id = db.Column(db.Integer)

    ip_address = db.Column(db.String(45))

    action_status = db.Column(
        db.Enum("SUCCESS", "FAILED"),
        default="SUCCESS"
    )

    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )
