[Workflow](https://github.com/PhiladelphiaGameLab/Lux/wiki/Workflow)

[Platform Notes](https://github.com/PhiladelphiaGameLab/Lux/wiki/Brandon's-Platform-notes)

## HashMap Based Location ([HMBL](https://github.com/PhiladelphiaGameLab/Lux/wiki/HashMap-Based-Location)) -> Task 1 
**(5 days using std Map)**

*Mike?*

#### API
##### Find BGT class
* Constructor(int Game Type, int Max Buckets) //MMPS
* int addBGT() // MMPS
* sockaddr_in getBGT(json_t EU_document, int match_type) // get the bucket that a client should go to

##### HBML (inside BGT)
* Constructor(int[] MapCoordinates, int[] BucketSize) // BGT
* int updateLocation(cli_addr, json_t client_document) // BGT && New Connection Thread
* int[] getRelevantBuckets(int[] client_location);
* std::list<struct sockaddr_in> getSockets() // Send Updates Thread && MMPS
* std::list<struct sockaddr_in> getSockets(int[] object_location, int radius) // Send Updates Thread


## Main Message Passing Server ([MMPS](https://github.com/PhiladelphiaGameLab/Lux/wiki/Main-Message-Passing-Server-(MMPS))) -> Task 2 
**(2 Days using assumed)**

*Jake*

#### API
* HTTPS server to respond to clients
* int main(argc, argv[]) 
    * Any set-up options needed 

## Battle Ground Thread ([BGT](https://github.com/PhiladelphiaGameLab/Lux/wiki/Battle-Ground-Thread)) -> Task 3 
**(7 days)**

*Paul*

#### API

## [Send Updates Thread](https://github.com/PhiladelphiaGameLab/Lux/wiki/Send-Updates-Class) -> Task 4 
**(2 days)**

*Jake*

#### API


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

#### Auth Server API
* HTTP: json getUser(access_token, id_token);
    * game access token
    * game client ID

#### Verify Class API
* static/public
    * string CreateAccessToken(end-user_ID, Server_Secret_Password);
    * bool AuthenticateJWT(JWT, Client_API_KEY);
    * bool AuthenticateAccessToken(Access_Token, end-user_ID, Server_Secret_Password);
    * bool compareCSRF(sessionCSRF, returnedCSRF);
    * string generateCSRF(string ... );
    * json refreshUser(game access_token, game client_ID);
        * new game access token
        * same game client ID
        * needs to check that passed access token is in current or last time bucket

### Banking

* https://github.com/OpenBankProject/OBP-API/wiki/REST-API-V1.2
* Get HTTP request and response (C++)
* Connecting to a MySQL database (C++)
* Build outline of Verify class
    * Make token
    * Verify Token 

#### API

# Other Tasks with less priority

## Fail recovery Process 
	
* Process to relaunch failed threads
* Process to make sure that there is no interupt to gameplay on updates	
* Ensures reliablity across all other aspects

## Download and Patch Server

## Admin Server with stuff
* Auto-loading of maps and data

## Analytics Server

## AI process

## "Interaction process"

* MMPS needs to decide where everything is set-up 
* Needs to decide which processor to put a process on
* Needs to launch more processes when necessary 

