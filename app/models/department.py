
from app.extensions import db


class Department(db.Model):

    __tablename__ = "departments"

    __table_args__ = (
        db.UniqueConstraint(
            "department_name",
            name="uq_department_name"
        ),
    )

    department_id = db.Column(
        db.Integer,
        primary_key=True
    )

    department_name = db.Column(
        db.String(100),
        nullable=False
    )

    description = db.Column(
        db.String(255)
    )

    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )
