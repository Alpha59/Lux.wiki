#### Parameters
* Map size 
* Bucket size
* Number of Buckets

#### Public API
* Create HMBL of BGTs 
    * Takes number of BGTs and Hashing Type
        * Sectioned Map (based on user location on a larger "map")
        * Separate Maps (based on users location which includes map#)
        * COD style with matching based on availability
    * Iterate through each Bucket
    * Get pointer to bucket
* Create HMBL in BGT Bucket
    * Jump to specific Bucket Array
    * Update Client Location
        * Delete previous location for that client
        * Save the client socket
        * Set an expiration so that clients who log-out don't continue to get messages
* Get Sockets for all the Members of a BGT
* Get Sockets for all Members of adjacent buckets
* Get Sockets for all Members of HMBL



