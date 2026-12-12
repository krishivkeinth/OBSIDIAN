
from app.extensions import db


class AccessReview(db.Model):

    __tablename__ = "access_reviews"

    review_id = db.Column(
        db.Integer,
        primary_key=True
    )

    account_id = db.Column(
        db.Integer,
        db.ForeignKey("database_accounts.account_id"),
        nullable=False
    )

    reviewer_id = db.Column(
        db.Integer,
        db.ForeignKey("users.user_id"),
        nullable=False
    )

    review_status = db.Column(
        db.Enum("PENDING", "APPROVED", "REVOKE_REQUIRED"),
        default="PENDING"
    )

    review_comments = db.Column(db.Text)

    review_date = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    next_review_date = db.Column(db.DateTime)
