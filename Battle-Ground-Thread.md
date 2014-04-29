### Parameters:

* Analytics Pipe
* Pointer to HMBL bucket for BGT

### Initialize 
* Create New HMBL map inside the HMBL Bucket
* Clone MongoDB object bases into new collection
* Open a Shout Thread Pipe
    * Spawn Shout Thread
* Open a Broadcast Thread Pipe
    * Spawn Broadcast Thread
* Open Socket

### Loop:
 
* Receive User Message
* Parse to JSON
* Verify User Token (From message header)
* Query HMBL to update Location (From message header)
    * Returns a list of relevant sockets
    * Send Client a reconnect warning if not in proper thread
* Read Message Scope (From message header)
    * Pipe Messages into the Shout Queue
    * Pipe Messages into the Broadcast Queue
    * Pipe Messages into the Analytics Queue