* Creates a new sending socket specific to this BGT's Shout Thread
* Continually reads from a message queue
    * Reads the location parameter of each message 
    * Queries HMBL for the list of sockets in adjacent buckets
    * Convert message to string
    * Uses socket send tool to send message out to all sockets on list

* Contained within the BGT's Class 
* Query the HMBL specific to it's BGT