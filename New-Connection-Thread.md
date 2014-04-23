### Parameters
* Reference to BGT Document DB
* Pipe to Shout Thread

### Initialize 
* Connect to Static User Document DB
* Connect to BGT Document DB

### Loop
* Read from NCT Pipe
* Parse message into JSON
    * Client Socket
    * Client UserID/Token
* Verify UserID/Token
* Get Client Document and add to BGT Document DB
* Format new message for Shout Pipe from Document
* Send Message to Shout Pipe
