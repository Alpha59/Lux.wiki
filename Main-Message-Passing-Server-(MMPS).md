* Open a socket 
* Spawn a group of BGTs and Put them into HMBL 
    * Add a read from the config file to determine BGT type
*  Loop Forever 
    * Receive UserID/Token from client 
    * Verify UserID/ip matches client's Token (available from OAuth server API)
    * Lookup in Document Database the Clients current Location
    * Query HMBL for the appropriate BGT port
    * Send BGT Port to the client socket