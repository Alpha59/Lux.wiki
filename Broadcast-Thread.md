### Parameters
* Broadcast Thread Pipe

### Initialize 
* Creates a new sending socket specific to this BGT's Broadcast Thread

### Loop
* Read next Message from Pipe
* Parse Message into JSON
* ~~Reads the location parameter of each message~~
* Queries HMBL for the list of sockets in ~~adjacent buckets~~ BGT HMBL
* Strip Message Header
* Convert message to string
* Uses socket send function to send message out to all sockets on list