
from app.extensions import db


class Department(db.Model):

    __tablename__ = "departments"

    department_id = db.Column(
        db.Integer,
        primary_key=True
    )

    department_name = db.Column(
        db.String(100),
        nullable=False
    )

    description = db.Column(db.Text)

    created_at = db.Column(db.DateTime)
