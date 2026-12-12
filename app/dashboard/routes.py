
from flask import render_template
from flask_login import login_required, current_user

from app.dashboard import dashboard
from app.models import User
from app.extensions import db
from sqlalchemy import text


@dashboard.route("/")
@login_required
def index():

    total_users = db.session.query(User).count()

    total_assets = db.session.execute(
        text("SELECT COUNT(*) FROM database_assets")
    ).scalar()  

    pending_requests = db.session.execute(
        text("""
            SELECT COUNT(*)
            FROM access_requests
            WHERE request_status = 'PENDING'
        """)
    ).scalar()

    risk_findings = db.session.execute(
        text("""
            SELECT COUNT(*)
            FROM risk_findings
            WHERE finding_status = 'OPEN'
        """)
    ).scalar()

    recent_activities = db.session.execute(
        text("""
            SELECT
                action_type,
                action_description,
                entity_type,
                action_status,
                created_at
            FROM audit_logs
            ORDER BY created_at DESC
                LIMIT 5
        """)
    ).mappings().all()

    return render_template(
    "dashboard/index.html",
    user=current_user,
    total_users=total_users,
    total_assets=total_assets,
    pending_requests=pending_requests,
    risk_findings=risk_findings,
    recent_activities=recent_activities
)