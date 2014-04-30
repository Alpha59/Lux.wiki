### Parameters:

* Analytics Pipe
* Pointer to HMBL bucket for BGT

### Initialize 
* Create New HMBL map inside the HMBL Bucket
* Clone MongoDB object bases into new collection
* Open several SUT Pipes
    * Spawn several SUT
* Open Socket

### Loop:
 
* Receive User Message
* Parse to JSON
* Verify User Token (From message header)
* Query HMBL to update Location (From message header)
    * Returns a list of relevant sockets
    * Send Client a reconnect warning if not in proper thread
* Query HMBL for list of relevant sockets for each object update
* Pipe Messages into the random SUT pipe