
from app.extensions import db


class AccessRequest(db.Model):

    __tablename__ = "access_requests"

    request_id = db.Column(db.Integer, primary_key=True)

    user_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=False
    )

    asset_id = db.Column(
        db.Integer,
        db.ForeignKey("database_assets.asset_id"),
        nullable=False
    )

    account_id = db.Column(
        db.Integer,
        db.ForeignKey("database_accounts.account_id")
    )

    requested_permission = db.Column(
        db.String(100),
        nullable=False
    )

    request_reason = db.Column(db.Text, nullable=False)

    request_status = db.Column(
        db.Enum(
            "PENDING", "APPROVED", "REJECTED",
            "CANCELLED", "EXPIRED"
        ),
        default="PENDING"
    )

    requested_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    required_until = db.Column(db.DateTime)

    reviewed_at = db.Column(db.DateTime)
