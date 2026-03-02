#!/bin/bash
sudo yum update -y
#install java 17 (supported by jenkins)
sudo yum install -y java-17-amazon-corretto
#add jenkins repo
sudo wget -O /etc/yum.repos.d/jenkins.repo \
https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
#install jenkins
sudo yum install -y jenkins
#start jenkins
sudo systemctl daemon-reload
sudo systemctl enable jenkins
sudo systemctl start jenkins
#check status
sudo systemctl status jenkins
