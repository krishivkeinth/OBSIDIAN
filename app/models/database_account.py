
from app.extensions import db


class DatabaseAccount(db.Model):

    __tablename__ = "database_accounts"

    __table_args__ = (
        db.UniqueConstraint(
            "asset_id",
            "account_name",
            name="uq_asset_account"
        ),
    )

    account_id = db.Column(
        db.Integer,
        primary_key=True
    )

    asset_id = db.Column(
        db.Integer,
        db.ForeignKey("database_assets.asset_id"),
        nullable=False
    )

    account_name = db.Column(
        db.String(100),
        nullable=False
    )

    account_type = db.Column(
        db.Enum("ADMIN", "DEVELOPER", "SERVICE", "READ_ONLY", "OTHER"),
        default="OTHER"
    )

    account_status = db.Column(
        db.Enum("ACTIVE", "INACTIVE", "LOCKED", "EXPIRED"),
        default="ACTIVE"
    )

    account_owner = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id")
    )

    last_activity = db.Column(db.DateTime)

    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    updated_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp(),
        server_onupdate=db.FetchedValue()
    )