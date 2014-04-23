### Parameters
* Static Port

### Initialize
* Open a socket for listening
* Create analytics Pipe
* Spawn a group of BGTs and Put them into HMBL Buckets
    * Pass in analytics pipe
    * Pass in pointer to HMBL Bucket

### Loop
* Receive Message from client
* Parse to JSON
* Receive UserID/Token from client 
* Verify UserID/ip matches client's Token (available from OAuth server API)
* Lookup in Document Database the Clients current Location
* Query HMBL for the appropriate BGT port
* Send BGT Port to the client socket


### fvd5t
* yjy6hh
   * y6jc