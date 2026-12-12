from flask import render_template
from flask_login import login_required

from app.access_explorer import access_explorer
from app.extensions import db
from app.models import DatabaseAccount, DatabaseAsset, AccountPermission


@access_explorer.route("/")
@login_required
def index():

    records = (
        db.session.query(
            DatabaseAccount,
            DatabaseAsset,
            AccountPermission
        )
        .join(
            DatabaseAsset,
            DatabaseAccount.asset_id == DatabaseAsset.asset_id
        )
        .outerjoin(
            AccountPermission,
            DatabaseAccount.account_id == AccountPermission.account_id
        )
        .order_by(
            DatabaseAsset.asset_name,
            DatabaseAccount.account_name,
            AccountPermission.permission_type
        )
        .all()
    )

    return render_template(
        "access_explorer/index.html",
        records=records
    )
