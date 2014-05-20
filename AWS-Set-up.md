### Setting up Amazon Web Services

1. sudo yum update
* sudo yum install git
* sudo yum install boost
* sudo yum install compat-boost
* sudo yum install gcc
* sudo yum install gcc-c++
* git clone https://github.com/PhiladelphiaGameLab/<repo>.git Main
* git clone https://github.com/<username>/<repo>.git <name>

### Install Mongo driver (and c++)

* git clone https://github.com/mongodb/mongo-cxx-driver.git mongo
* cd mongo
* git checkout 26compat
* sudo yum install scons
* cd mongo
* sudo scons install-mongoclient --full --use-system-boost


### Install Mongo
* curl -O http://downloads.mongodb.org/linux/mongodb-linux-x86_64-2.6.1.tgz
* tar -zxvf mongodb-linux-x86_64-2.6.1.tgz
* mkdir -p mongodb
* cp -R -n mongodb-linux-x86_64-2.6.1/ mongodb
* mkdir -p /data/db
* /home/ec2-user/mongodb/mongodb-linux-x86_64-2.6.1/bin/mongod --dbpath /home/ec2-user/data/db
* startMongo