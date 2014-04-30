### Contains 
* Shout Thread
* Broadcast Thread

### Initialize 

* Creates a new sending socket specific to this BGT's Shout Thread

### Loop
* Read next Message from Pipe
* Parse Message into JSON
* Write to DB writer Thread Pipe
* Convert message to string
* Uses socket send function to send message out to all sockets on list
