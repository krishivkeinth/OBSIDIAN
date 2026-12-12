from flask import Blueprint

access_explorer = Blueprint(
    "access_explorer",
    __name__,
    url_prefix="/access-explorer"
)

from app.access_explorer import routes
