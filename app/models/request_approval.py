
from app.extensions import db


class RequestApproval(db.Model):

    __tablename__ = "request_approvals"

    approval_id = db.Column(
        db.Integer,
        primary_key=True
    )

    request_id = db.Column(
        db.Integer,
        db.ForeignKey("access_requests.request_id"),
        nullable=False
    )

    approver_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=False
    )

    approval_status = db.Column(
        db.Enum("APPROVED", "REJECTED"),
        nullable=False
    )

    comments = db.Column(db.Text)

    reviewed_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )