### Parameters:

* Analytics Pipe
* Pointer to HMBL bucket for BGT

### Initialize 
* Create New HMBL map inside the HMBL Bucket
* Create New Section in Document Database
* Open a Shout Thread Pipe
    * Spawn Shout Thread
* Open a Broadcast Thread Pipe
    * Spawn Broadcast Thread
* Open a New Connection Pipe
    * Spawn New Connection Thread
        * Send Pipe To Shout Thread
        * Send Reference to BGT Document DB 
* Open Socket

### Loop:
 
* Receive User Message
* Parse to JSON
* Verify User Token (From message header)
* Query HMBL to update Location (From message header)
    * Send Client a reconnect warning if not in proper thread
    * If a new user, Pipe socket into New Connection Thread
* Read Message Scope (From message header)
    * Pipe Messages into the Shout Queue
    * Pipe Messages into the Broadcast Queue
    * Pipe Messages into the Analytics Queue
* Update Objects in document DB