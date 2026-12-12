
from app.extensions import db


class Notification(db.Model):

    __tablename__ = "notifications"

    notification_id = db.Column(
        db.Integer,
        primary_key=True
    )

    user_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=False
    )

    notification_title = db.Column(
        db.String(150),
        nullable=False
    )

    notification_message = db.Column(
        db.Text,
        nullable=False
    )

    notification_type = db.Column(
        db.Enum(
            "ACCESS_REQUEST",
            "APPROVAL",
            "REJECTION",
            "ACCESS_EXPIRY",
            "SECURITY_ALERT",
            "GENERAL"
        ),
        default="GENERAL"
    )

    is_read = db.Column(db.Boolean, default=False)

    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    read_at = db.Column(db.DateTime)
