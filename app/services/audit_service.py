
from app.extensions import db
from app.models import User
from sqlalchemy import text


def log_activity(
    user_id,
    action_type,
    action_description,
    entity_type=None,
    entity_id=None,
    ip_address=None,
    action_status="SUCCESS"
):
    query = text("""
        INSERT INTO audit_logs (
            user_id,
            action_type,
            action_description,
            entity_type,
            entity_id,
            ip_address,
            action_status
        )
        VALUES (
            :user_id,
            :action_type,
            :action_description,
            :entity_type,
            :entity_id,
            :ip_address,
            :action_status
        )
    """)

    db.session.execute(
        query,
        {
            "user_id": user_id,
            "action_type": action_type,
            "action_description": action_description,
            "entity_type": entity_type,
            "entity_id": entity_id,
            "ip_address": ip_address,
            "action_status": action_status
        }
    )


