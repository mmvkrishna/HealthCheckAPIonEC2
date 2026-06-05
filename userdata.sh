#!/bin/bash

sudo yum update -y
sudo yum install python37
yes Y | sudo yum install pip
pip3 install --upgrade pip
pip3 install flask
python -m pip install flask
yes Y | sudo yum install python-virtualenv
mkdir healthcheck
cd healthcheck/
python3 -m venv venv
.ven/bin/activate
pip install Flask
pip install healthcheck
pip install six
pip install python-bandsintown
site="https://www.google.com"
healthcheckpath="/doodles"
email="mmvkrishna1621109@gmail.com"

#Python function to do health check 
echo "#!/usr/bin/env python3
from flask import Flask, render_template, request
from bandsintown import Client
from flask import url_for
from healthcheck import HealthCheck, EnvironmentDump

import urllib

app = Flask(__name__)

@app.route('$healthcheckpath')
def website_available():
    code = urllib.request.urlopen(\"$site\").getcode()
    print (code)
    if code == 200:
        return \"up\"
    else:
        return \"down\"" >> health_check.py

chmod 777 health_check.py
export FLASK_APP=health_check.py
flask run &

#Script to run as cronJob for constant check
# Make sure to update condition with right health check path
echo "#!/bin/bash

condition=\$(curl http://127.0.0.1:5000/doodles)
if [ \$condition == \"up\" ]
then
        echo \"checkpassed\"
else
        echo \"checkfailed\"
fi" >> /healthcheck/check.sh

chmod 777 /healthcheck/check.sh

#script to check log from healthcheck and create an alert
echo "#!/bin/bash

condition=\$(cat /var/log/healthlogs.log)
condition2=\$(cat /var/log/previousstate.log)
if [ condition == \"checkfailed\" ]
then
        echo \"failed\"   
        if [condition != condition2 ]
        then
                echo \"checkfailed\" >/var/log/previousstate.log
                mail -s 'Health Check Passed' $email
else
        echo \"passed\"   
        if [condition != condition2 ]
        then
                if [ condition2 == \"healthcheck\" ]
                then
                        echo \"checkpassed\" >/var/log/previousstate.log
                else
                        echo \"checkfailed\" >/var/log/previousstate.log
                        mail -s 'Health Check Failed' $email
                
fi" >> /healthcheck/mail.sh

chmod 777 mail.sh

sudo touch /var/log/healthlogs.log
sudo chown ec2-user:ec2-user /var/log/healthlogs.log

sudo touch /var/log/mail.log
sudo chown ec2-user:ec2-user /var/log/mail.log

sudo touch /var/log/previousstate.log
sudo chown ec2-user:ec2-user /var/log/previousstate.log

echo "healthcheck" > /var/log/healthlogs.log

echo "*/2 * * * * ec2-user /healthcheck/check.sh >/var/log/healthlogs.log" | sudo tee -a /etc/cron.d/health_check



echo "2-58/2 * * * * ec2-user /healthcheck/mail.sh >/var/log/mail.log" | sudo tee -a /etc/cron.d/mail



sudo systemctl enable crond.service
sudo systemctl start crond.service

