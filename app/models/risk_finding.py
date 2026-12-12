
from app.extensions import db


class RiskFinding(db.Model):

    __tablename__ = "risk_findings"

    finding_id = db.Column(
        db.Integer,
        primary_key=True
    )

    account_id = db.Column(
        db.Integer,
        db.ForeignKey("database_accounts.account_id")
    )

    user_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id")
    )

    finding_type = db.Column(
        db.Enum(
            "EXCESSIVE_PRIVILEGE",
            "DORMANT_ACCOUNT",
            "EXPIRED_ACCESS",
            "PRIVILEGE_CONFLICT",
            "ROLE_ACCUMULATION",
            "UNREVIEWED_ACCESS"
        ),
        nullable=False
    )

    severity = db.Column(
        db.Enum("LOW", "MEDIUM", "HIGH", "CRITICAL"),
        nullable=True
    )

    finding_description = db.Column(db.Text, nullable=False)

    detected_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    finding_status = db.Column(
        db.Enum("OPEN", "RESOLVED", "ACCEPTED"),
        default="OPEN"
    )

    resolved_at = db.Column(db.DateTime)
