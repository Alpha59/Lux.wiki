## Process
### Auth Server
* Receive a Request for Authorization
    * Username
    * Password
    * Service ID (what game is being authorized)
* Hash password
* Check Database for username and hashed password in Service ID
    * Return client ID (static)
    * Auth level
* Respond to Request with clientID, Access Token, (Auth level?)
    * Username/Server Password/Time bucket

### Game Server
* Receive ClientID, Access Token
* Retrieve username from DB with ClientID
* Hash username/server Password/time bucket
* Compare new hash to Access Token
    * If same, then Authorization succeeded
    * If diff, then notify client that Auth failed

### OAuth
[specs](http://tools.ietf.org/html/rfc6749)
https://developers.google.com/accounts/docs/OAuth2Login