
from flask import render_template, request, redirect, url_for, flash
from flask_login import login_user, logout_user, login_required
from datetime import datetime

from app.auth import auth
from app.extensions import db
from app.models import User

from app.services.audit_service import log_activity

from flask_login import login_user, logout_user, login_required, current_user

@auth.route("/login", methods=["GET", "POST"])
def login():

    if request.method == "POST":

        username = request.form.get("username", "").strip()
        password = request.form.get("password", "")

        user = User.query.filter_by(username=username).first()

        if user and user.check_password(password) and user.is_active:

            login_user(user)

            user.last_login = datetime.now()
            db.session.commit()

            log_activity(
                user_id=user.user_id,
                action_type="USER_LOGIN",
                action_description=f"User {user.username} logged into OBSIDIAN.",
                entity_type="USER",
                entity_id=user.user_id,
                ip_address=request.remote_addr,
                action_status="SUCCESS"
            )

            db.session.commit()

            flash("Login successful!", "success")
            return redirect(url_for("dashboard.index"))

        log_activity(
            user_id=user.user_id if user else None,
            action_type="LOGIN_FAILED",
            action_description="A failed login attempt occurred.",
            entity_type="USER",
            entity_id=user.user_id if user else None,
            ip_address=request.remote_addr,
            action_status="FAILED"
        )

        db.session.commit()     

        flash("Invalid username or password.", "danger")

    return render_template("auth/login.html")


@auth.route("/logout")
@login_required
def logout():

    user_id = current_user.user_id
    username = current_user.username

    log_activity(
        user_id=user_id,
        action_type="USER_LOGOUT",
        action_description=f"User {username} logged out of OBSIDIAN.",
        entity_type="USER",
        entity_id=user_id,
        ip_address=request.remote_addr,
        action_status="SUCCESS"
    )

    db.session.commit()

    logout_user()

    flash("You have been logged out.", "success")

    return redirect(url_for("auth.login"))