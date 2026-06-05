#!/usr/bin/env python3

from flask import Flask, render_template, request
from bandsintown import Client
from flask import url_for
from healthcheck import HealthCheck, EnvironmentDump

import urllib

app = Flask(__name__)

@app.route('/doodles')
def website_available():
    code = urllib.request.urlopen("https://www.google.com").getcode()
    print (code)
    if code == 200:
        return "Website up"
    else:
        return "Something is wrong!"