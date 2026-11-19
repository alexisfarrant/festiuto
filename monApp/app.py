from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager

app = Flask ( __name__ )

# Config options - Make sure you created a 'config.py' file.
app.config.from_object('config')
# To get one variable, tape app.config['MY_VARIABLE']

app.config['SECRET_KEY'] = 'ziojé&"_éée_çnhhwxuch'

#app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://o22501394:o22501394@servinfo-maria/DBo22501394'
app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://root:root@localhost/festiuto'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

db = SQLAlchemy(app)
login_manager = LoginManager(app)
login_manager.login_view = "login"