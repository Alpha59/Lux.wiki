### Initialize 
* Creates a new sending socket specific to this BGT's SUT

### Loop
* Read next Message from Pipe
* Write to DB writer Thread Pipe
* Write Messages into the Analytics Queue
* Parse Message into JSON
* Break message from queue into SocketList and Object update
* Convert Object update to string
* Uses socket send function to send message out to all sockets on list
