from .app import app
import monApp.views
from flask_login import LoginManager

login_manager = LoginManager(app)