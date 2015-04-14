### Amazon Web Services
1. From a ssh client:
    * Terminal 
    * [online](https://chrome.google.com/webstore/detail/secure-shell/pnhechapfaindjhompbnflcldabbghjo)
    * [PuTTY](http://www.putty.org/)
2. Use the Lux.pem that was distributed via email
3. Connect through the ip: 

		54.209.204.41

4. user name 

		ec2-user

5. total command:
 
		$ ssh -i <path>/Lux.pem ec2-user@54.209.204.41 (ssh cmd line only)


6. After connecting, in the home folder- fork your repo (using your name)

		$ cd /var/www/html/
		$ git clone https://github.com/<username>/Lux.git <firstname>
		$ cd <firstname>
		$ git remote add upstream https://github.com/PhiladelphiaGameLab/Lux.git
		$ git fetch

7. and in order to download latest:

		$ cd <firstname>
		$ git fetch; git merge origin/master;
or 

		$ cd <firstname>
		$ git pull

8. Then compile and execute as normal (g++) is installed


### Setting up Amazon Web Services

1. sudo yum update
* sudo yum install git -y
* sudo yum install gcc -y
* sudo yum install gcc-c++ -y 
* sudo yum install cmake -y
* sudo yum install lynx -y
* sudo yum prce-devel -y
* git clone https://github.com/PhiladelphiaGameLab/<repo>.git Main
* git clone https://github.com/<username>/<repo>.git <name>

### Install System Boost
* cd /usr/local
* curl -OL http://sourceforge.net/projects/boost/files/boost/1.55.0/boost_1_55_0.tar.gz/download
* tar -zxvf boost_1_55_0.tar.gz
* cd boost_1_55_0
* sudo ./bootstrap.sh
* sudo ./b2 install (repeat until complete)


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
* mkdir mongodb
* sudo mv mongodb-linux-x86_64-2.6.1/ mongodb
* mkdir data
* cd data
* mkdir db
* cd .. (twice)
* /home/ec2-user/mongodb/mongodb-linux-x86_64-2.6.1/bin/mongod --dbpath /home/ec2-user/data/db
* startMongo

### Install Neo4j
* curl -OL http://dist.neo4j.org/neo4j-community-2.0.3-unix.tar.gz
* tar -zxvf  neo4j-community-2.0.3-unix.tar.gz

### Install curlpp
* git clone https://github.com/datacratic/curlpp.git
* cd curlpp
* cmake CMakeLists.txt

### Install/Set-up Apache
* curl -OL http://www.gtlib.gatech.edu/pub/apache//httpdhttpd-2.4.9.tar.gz
* gzip -d httpd-2.4.9.tar.gz
* tar xvf httpd-2.4.9.tar
* rm -rf httpd-*.tar
* cd httpd-2.4.9
* curl -OL http://apache.arvixe.com//apr/apr-1.5.1.tar.gz
* gzip -d apr-1.5.1.tar.gz
* tar xvf apr-1.5.1.tar
* cp apr-1.5.1 ./srclib/apr -r
* curl -OL http://apache.arvixe.com//apr/apr-util-1.5.3.tar.gz
* gzip -d apr-util-1.5.3.tar.gz
* tar xvf apr-util-1.5.3.tar
* cp apr-util-1.5.3 ./srclib/apr-util -r
* rm -rf apr-*
* ./configure
* make
* make install
* vim conf/httpd.conf
* bin/apachectl -k start

