@echo off
echo Check if maven.zip exists
if exist maven.zip goto unzip
echo Downloading maven...
curl -L -o maven.zip https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.12/apache-maven-3.9.12-bin.zip
:unzip
if exist apache-maven-3.9.12 goto build
echo Unzipping maven...
tar -xf maven.zip
:build
echo Running build...
apache-maven-3.9.12\bin\mvn clean compile
