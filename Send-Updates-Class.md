### Contains 
* Shout Thread
* Broadcast Thread

### Initialize 

* Creates a new sending socket specific to this BGT's Shout Thread

### Loop
* Read next Message from Pipe
* Parse Message into JSON
* Reads the location parameter of each message 
* Queries HMBL for the list of sockets in adjacent buckets
    * or Queries HMBL for list of all sockets 
* Strip Message Header
* Write to DB writer Thread Pipe
* Convert message to string
* Uses socket send function to send message out to all sockets on list
