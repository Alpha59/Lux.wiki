## HashMap Based Location ([HMBL](https://github.com/PhiladelphiaGameLab/Lux/wiki/HashMap-Based-Location)) -> Task 1 
**(5 days using std Map)**

*Mike?*

#### API

* Constructor(int Game Type, int Max Buckets) //MMPS
* Constructor(int[] MapCoordinates, int[] BucketSize) // BGT
* int addBGT() // MMPS
* HBML* getBGT(int[] client_location) // get the bucket that a client should go to
* int updateLocation(cli_addr, int[] client_location) // BGT && New Connection Thread
* std::list<struct sockaddr_in> getSockets() // Send Updates Thread && MMPS
* std::list<struct sockaddr_in> getSockets(int[] object_location) // Send Updates Thread


## Main Message Passing Server ([MMPS](https://github.com/PhiladelphiaGameLab/Lux/wiki/Main-Message-Passing-Server-(MMPS))) -> Task 2 
**(2 Days using assumed)**

*Jake*

#### API

## Battle Ground Thread ([BGT](https://github.com/PhiladelphiaGameLab/Lux/wiki/Battle-Ground-Thread)) -> Task 3 
**(7 days)**

*Paul*

#### API

## [Shout Thread](https://github.com/PhiladelphiaGameLab/Lux/wiki/Shout-Thread) -> Task 4 
**(2 days)**

*Jake*

#### API

## [Broadcast Thread](https://github.com/PhiladelphiaGameLab/Lux/wiki/Broadcast-Thread) -> Task 5 
**(2 days)**

*Jake*

#### API

## [Chat Server](https://github.com/PhiladelphiaGameLab/Lux/wiki/Chat-Server) -> Task 6 
**(10 days)**

*Justin*

* Graph Database
* Main thread stores Sockets
* requests to add friends/groups/ect
* Messages to HashMap sockets or friends 
* Send Messages to broadcast and shout threads like above 

#### API

## [OAuth](https://github.com/PhiladelphiaGameLab/Lux/wiki/OAuth) -> Task 7 
**(6 days)**

* php accessing a mysql database with named pipe for c++ to read from
* php generates user token for session after client is verified
* client reads the returned user token and uses it to connect to the MMPS 
* c++ process to read from pipe and write to shared mem Hash Table [token, IP, Name]
	* Client Token Table (CTT)	
* Client sign-ups handled in same API
* Basic Sign-up form avaliable but connects to server via API 

#### API

# Other Tasks with less priority

## Fail recovery Process 
	
* Process to relaunch failed threads
* Process to make sure that there is no interupt to gameplay on updates	
* Ensures reliablity across all other aspects

## Download and Patch Server

## Admin Server with stuff
* Auto-loading of maps and data
* 
## Analytics Server