
from app.extensions import db


class AccountPermission(db.Model):

    __tablename__ = "account_permissions"

    __table_args__ = (
        db.UniqueConstraint(
            "account_id",
            "permission_type",
            name="uq_account_permission"
        ),
    )

    account_permission_id = db.Column(
        db.Integer,
        primary_key=True
    )

    account_id = db.Column(
        db.Integer,
        db.ForeignKey("database_accounts.account_id"),
        nullable=False
    )

    permission_type = db.Column(
        db.Enum(
            "SELECT", "INSERT", "UPDATE", "DELETE",
            "CREATE", "ALTER", "DROP", "EXECUTE", "ALL"
        ),
        nullable=False
    )

    granted_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    granted_by = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=True
    )

    expires_at = db.Column(db.DateTime)

    permission_status = db.Column(
        db.Enum("ACTIVE", "REVOKED", "EXPIRED"),
        default="ACTIVE"
    )
