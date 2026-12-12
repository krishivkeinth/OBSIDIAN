
from app.extensions import db


class DatabaseAsset(db.Model):

    __tablename__ = "database_assets"

    __table_args__ = (
        db.UniqueConstraint(
            "host",
            "port",
            "database_name",
            name="uq_database_asset"
        ),
    )

    asset_id = db.Column(
        db.Integer,
        primary_key=True
    )

    asset_name = db.Column(
        db.String(100),
        nullable=False
    )

    database_type = db.Column(
        db.String(50),
        nullable=False
    )

    host = db.Column(
        db.String(255),
        nullable=False
    )

    port = db.Column(
        db.Integer,
        nullable=False,
        default=3306
    )

    database_name = db.Column(
        db.String(100),
        nullable=False
    )

    environment = db.Column(
        db.Enum("DEVELOPMENT", "TESTING", "STAGING", "PRODUCTION"),
        default="DEVELOPMENT"
    )

    department_id = db.Column(
        db.Integer,
        db.ForeignKey("departments.department_id")
    )

    description = db.Column(db.String(255))

    asset_status = db.Column(
        db.Enum("ACTIVE", "INACTIVE", "MAINTENANCE"),
        default="ACTIVE"
    )

    created_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp()
    )

    updated_at = db.Column(
        db.DateTime,
        server_default=db.func.current_timestamp(),
        server_onupdate=db.FetchedValue()
    )