### Generate BGTs 
* Create BGTs and pass to HMBL
* Clone MongoDB object bases into new collection
* Write the port of BGT to mongoDB
* Monitor the number of sockets in HMBL and spawn new BGTs as needed?

### HTTP server
* Receive HTTP request from client
    * Access Token
    * End-user ID
* Parse POST to json_t
* Verify access Token with verify class
* Query MongoDB with End User ID return client document
* Query HMBL for BGT socket & ID
* Query HMBL to find relevant buckets
* Query MongoDB for all objects in BGT & relevant Bucket
* return BGT socket and BGT Objects