# API  Calls For Lux
## Asset Management API $_1^0$ [done]
The Asset Management API allows users to create Assets and store them in a specific Asset Database. This allows access to the Database via the standard commands, which gives users full access to the collections. The Asset Database can be broken down by collections which are defined by the developer. This Database (and set of collections) are the only ones with arbitrary structure defined by the Developer. 

### API
* Upsert
	* Query || _id
	* Update
	* Remove
* Adjust- Key:Value
	* Query || _id
	* Key
	* Value
* Query
	* Query || _id
	* Resolve (boolean)
	* ~access_token?

### API Elaborations
A Query with no access\_token will only return documents who have global access specified. All queries however should check access before returning a document. APIs should strip out lux\_info

### Related Website/Application
* Any game or website would find this useful
* Anything where user content is key
	* Wikipedia
	* Amazon
	* ect

### Relevant Project 
* Liberty
* Jason Anderson
* Any Game

### Linked UI Element
* Asset Management Software
* Any Graphic/3D creation tool

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database: | Assets |
| Collection(s): | * | 
| 3rd Party: | x |
		

### References

## User Management API $_1^0$ [done]
This API allows storage and creation of user documents, updating user values, and fetching the User's document. User documents should not be accessible via Upsert- but only Upsert- Key:Value and Fetch Me. Only a user should be able to access their own document, other user's should not have direct access to this document. If a User's profile information is to be made public to end-users, they should have a separate document for that in the User Profile API. This should contain log-in information, access_token, general system related info like settings. This is where their social access tokens are stored, however those are not exposed to the front-end. They should however be consistently refreshed so that they do not expire (unless they are given a lux expiration date). 

The difference between this and the User Profile API is that this information is protected/private information, so it should not be accessible outside of the server. Some information can be duplicated between this and the Users Profile API. 

### API
* Adjust (key->value)
	* email
	* name
	* phone number
	* Account Type
	* ect
* Fetch Me
* Adjust Profile Access Level
	* User _id
	* Level
* Adjust Account Suspension(User/Admin)

### API Elaborations
The key->value pairs are meant to be edited in user profile information. Change Profile Access level is an Admin functionality, and requires either dev access or the highest access level in the application. 

### Related Website/Application
* Any website where people log-in

### Relevant Project 
* Any project where users log-in

### Linked UI Element
* User management 

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | mongo |
| Database(s): | System |
| Collection(s): | Users | 
| 3rd Party: | x |

### References
[Stormpath](http://docs.stormpath.com/rest/product-guide/#accounts)
[userapp](https://www.userapp.io/)
[apigee](http://apigee.com/docs/app-services/content/working-user-data)



## User Profile API $_3^0$
The User Profile API is part of the Social network and stores public information about the user that can be accessed by any user who is authorized in the system. Information availability can be limited further by setting permissions on certain parts of a profile. This information is stored in the social network (neo4j), and not in mongo. 

### API
* Adjust (key->value):
	* About
	* age_range
	* bio
	* birthday
	* context
	* photo
	* education
	* email
	* favorites
	* first_name
	* gender
	* hometown
	* inspirations
	* website
	* ect
* Fetch Me
* Get User

### API Elaborations
Fetch User can be restricted by user preferences (must be in network, must be a direct edge), but is otherwise public.

### Related Website/Application
* Any Game or application that has social elements

### Relevant Project 
* Smokr

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | neo4j |
| Database(s): | SocialNetwork |
| Collection(s): | x | 
| 3rd Party: | x |
		
### References

[Facebook](https://developers.facebook.com/docs/graph-api/reference)

## User Asset Ownership API $_2^0$
The User Ownership API is designed to track what Asset's a user is permitted to update. This API is designed to be hooked into the User Profile Document, and should automatically be checked from the Assets API to see if the user has proper permissions to change that Asset. 

Some Assets will be globally alterable, and should thus be stored under a Global User. Some assets will be alterable by multiple users, and will therefore need multiple users to reference the Assset's Id.

### API
* Adjust Permission level
* Fetch Permission level
* Fetch Owned Assets
* Get Asset's Owner
* Get User's Assets


### API Elaborations
Get User's Assets refers to getting assets that another user owns (public assets only). Fetch Permission level is the permission level that the User has on the Asset/

### Related Website/Application
* Flickr
* GitHub
* Youtube
* Anything were only a certain group of users can make changes to any given Asset

### Relevant Project 
* Phonics

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Users | 
| 3rd Party: | x |

### References

## Scoreboard $_1^0$
Scoreboard allows developers to easily keep track of user's score and Game state on a user By User bases. This is what is used by Leaderboard to asses user scores. 

### API
* Adjust Level Array 
* Adjust Level
* Adjust Metric
* Adjust item
* fetch User Scoreboard
* fetch user statistics
* fetch user items


### API Elaborations
Adjust item should include functionality to "Use" an item. Some items can be used multiple times- so creating an item should require a value of how often an item can be used, with a default of 1. 

Adjust Level Array is to create an array that can be used, like: levels, checkpoints, ect. 

### Related Website/Application
* Any Game

### Relevant Project 
* Phonics
* Liberty

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Stats |
| Collection(s): | Scoreboard | 
| 3rd Party: | x |

### References

[Reference](https://api.playfab.com/Documentation/)

## Real-Time Updates (Websockets and UDP)  $_4^0$
Real-time updates allow users to receive all Updates to the Asset Collection which match queries they are subscribed to over WebSockets or UDP. This will follow the existing architecture, but with improved threading ability and no-sticking or faulting. 

### API
* Query
* Upsert
* Subscribe
* Unsubscribe

### API Elaborations
All of the Upserts and queries are in reference to the Asset Database, other parameters need to be changed via HTTP requests for now. It is important that this functionality work well- and on a large scale, even with a small (single core) server.

### Related Website/Application
* Any Real-time application or Realtime game

### Relevant Project 
* Liberty
* Games

### Linked UI Element
* Asset Statistics Manager

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System && Assets |
| Collection(s): | Pub && Sub | 
| 3rd Party: | x |


### References

[Reference](https://www.pubnub.com/docs/javascript/api/reference.html#)

## Template Engine Render (Jade, Markdown, JMU [JSON MarkUp]) $_3^1$
This Service allows developers to query for a document and have it rendered into HTML, pdf, or another format before it is delivered to the End-User. This service will also connect to the CMS, to pull content items. The Template render should also include routing options to tell HTTP requests which file should be accessed. 

The initial implementation only needs to handle Rendering HTML, and needs to be able to handle routing problems. 

### API
* Fetch Page
* Change Render Settings

### API Elaborations
Content From the hooks are pulled from the CMS service. Multiple Pages can be concatenated in order to allow headers and footers to be used. 

The flow is: fetch page, switch out content, render as html, echo to page. Mustache style loops can be implemented for information that may be variable (a list or items or time entries). 

### Related Website/Application
* Any website with static content (PGL website, most corporate websites)

### Relevant Project
* PGL website, Lux Website

### Linked UI Element
Online IDE/Text Editor for Renderable markup languages

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Settings && Templates| 
| 3rd Party: | x |
		
### References

## Groups API $_1^1$
The Groups API is tied to the Social Network, and gives all the functionality described in the User Profile API. The Groups API also allows subgroups to exist for Admins or other functionality. 

### API
* Upserts (key->value)
	* Photo
	* description
	* email
	* icon
	* link
	* name
	* owner
	* parent
	* privacy
	* last_updated
* Get Group

### API Elaborations

### Related Website/Application
* Anything with cohorts:
	* Games
	* Education tools
	* Social tools
	* ect

### Relevant Project 
* Phonics

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | neo4j |
| Database(s): | Social Network |
| 3rd Party: | x |

### References

## Groups Profile API $_3^1$
See the User Profile API section

## Groups Asset Ownership API $_2^1$
This API functions much the same as the User Equivalent- however any permissions given to groups are able to be propagated down into the group members, making it possible to limit who can query for or alter an Asset, and limiting not only to groups but group admins or subgroups. 

### API
* Adjust Permission level
* Adjust Permission level on Asset to Group
* Check Permission level
* Get Owned Assets
* Check Editing rights
* Get Owners


### API Elaborations

### Related Website/Application
* A community site
* NOBE

### Relevant Project 
* None

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Groups | 
| 3rd Party: | x |

### References



## GeoLocation $_1^1$
This function is specifically for logging the location of a user in a system so it can be used for the POI API and the GeoFencing API

### API
* Adjust User Location
* Fetch User Location
* Get Other User Location
* Adjust Location Sharing Settings

### API Elaborations
Retrieve other use location can have parameters adjusted to limit who can find you and how accurate that is.

### Related Website/Application
* Tinder
* Google Maps
* Any Location based app

### Relevant Project 
* Sonic
* Scavunt

### Linked UI Element
* Admin Map

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Users | 
| 3rd Party: | x |

### References
[Mongo](http://docs.mongodb.org/manual/reference/operator/query-geospatial/)

## CMS API $_1^1$
This API allows developers to add content to a CMS which can be edited from within the Lux Intranet CMS Tool. The CMS API allows content to be uploaded and edited. Content can also be queried from the CMS API so that it can be rendered for the End-User.

### API
* Adjust Field
* Get Field
* Adjust Field Render Options

### API Elaborations
Adjust Field Render options refers to access level required to get a field.

### Related Website/Application
* Wordpress 
* Drupal

### Relevant Project 
* PGL Website
* Anything with any text

### Linked UI Element
* CMS UI

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Content | 
| 3rd Party: | x |
		
### References
[Wordpress](http://codex.wordpress.org/XML-RPC_WordPress_API)
[Drupal](https://www.drupal.org/)

## Session Management $_1^1$
The Sesssion management system allows specific devices to save session variables (mobile, web, ect) on the server-side, so that when moving between pages/sections, or if there is a disconnect- then variables can be saved. Developers can also save access_tokens in the session so that user's who leave the page for extended periods do not need to loose temporary data. Session is the only thing that is validated by the requesting device and not the user's access token. Devices that can hold cookies can also use a cookie as the identifier for a session. All session information is written into Mongo on each call- in order to save sessions for extended periods (without adjusting php attributes).

\$LF should also be able to access session info automatically in any other API.

Sessions are held in both the Mongo DB and the PHP Session.

### API
* Adjust attribute 
* Fetch session
* Fetch attribute
* Renew Session
* Adjust attribute timeout
* Adjust Session Timeout
* Fetch attribute
* Annihilate Session
* Mimic User Session (admin)

### API Elaborations
Adjust Session Attribute should create a new session if none exists. Sessions are accessible via an "id". The Session tool can be used to store anything and if a session id is passed into another API then $LF should access the session variables associated with it. 

Mimic User Session is accessible only via the admin, and returns the session variables for a particular user.  Lux info should be stripped out when the whole session is requested by the javascipt

### Related Website/Application
* Any Non-SPA

### Relevant Project 
* Jason Anderson 
 
### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Sessions | 
| 3rd Party: | PHP Sessions |


		$_SESSION[] = ...;



### References
[php session](http://php.net/manual/en/ref.session.php)
[php SESSION](http://php.net/manual/en/reserved.variables.session.php)


## File Management API $_3^1$
The file management API allows users to upload or access files that are stored on S3 or glacier- as well as access the elastic transcoder, and other server side file functionality. Assets can also be linked to Files, and Files can be given permissions and Access Rights from within the File Management API

### API
* Upload File
* Get/Fetch All files
* Get/Fetch File Count
* Get/Fetch File by name
* Get/Fetch Files by Type
* Remove File
* Remove All Files
* Upload File linked to user
* Upload File linked to group
* Grant Access
* Revoke Access
* Archive File
* Un-Archive File

### API Elaborations
All Uploads are to S3, but management and access is via mongo

### Related Website/Application
* Most websites and development environments
* Dropbox/drive

### Relevant Project 
* Phonics
* CMS

### Linked UI Element
* File Management System

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Files |
| Collection(s): | * | 
| 3rd Party: | S3 |


### References

[Reference](http://docs.aws.amazon.com/AmazonS3/latest/API/RESTObjectOps.html)

## Transaction API $_1^1$
The transaction server acts as the banking system within a Lux instance, and can be used to hold virtual currency or credits which are traded between players. Certain actions may be 

### API
* Make Request
* Encode Item Array
* Transaction
* Add User Account
* Remove User Account
* add Sub account
* remove sub account
* get Transaction History
* get transaction detail
* get account info
* get subaccount info
* add item to subaccount
* remove item from sub account

### API Elaborations
This system needs to be distinguished by it's ability to handle any transaction, and it's ability to function as an in-game banking system. Security is also paramount to this system. 

### Related Website/Application
* Most Games and some websites that might have a tradeable item

### Relevant Project 
* Smokr

### Linked UI Element
* Bank Management System

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Transactions |
| Collection(s): | * | 
| 3rd Party: | x |


### References

[Reference](https://www.plaid.com/) ?

## API Proxy Service $_1^1$
This allows any Proxy that is set-up to the queried from the JS by forwarding the API call to the Proxy and returning the direct results of that API call to the JS.

The API Proxy service includes a way to make OAuth calls by looking for the User's access\_token and making calls with that.

### API
* Make Call
* Update API keys
* Update a call's parameters

### API Elaborations

### Related Website/Application
* Any website that cross references (Netflix:Rotten Tomatos)

### Relevant Project 
* Apollo

### Linked UI Element
* 3rd Party API Manager 

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | API | 
| 3rd Party: | x |

### References

------

## Social Network $_3^2$
The social network Allows users to be connected within this application/Lux instance specifically- and allows for user's to add friends, join, groups, ect. The functionality of a social network is limitless. This combined with the POI API could be very useful in finding nearby friends. 

### API
* Add Friend
* Add to group
* Add Tag Category
* Add Tag to Category
* Add Media
* Add Activity
* Add Blog Post
* Comment On Blog Post
* Comment on Activity
* Comment on Comment

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |


### References
[Reference](http://developer.ning.com/docs/ningapi/1.0/index.html)
[Reference](https://developers.facebook.com/docs/graph-api/reference)

## Asset Voting And Rating System $_1^2$
This API is designed to allow assets to be rated, voted, and commented on. 

### API
* Upvote Asset
* Downvote Asset
* Upvote Comment
* Downvote Comment
* Create Comment To Asset
* Edit Comment To Asset
* Remove Comment To Asset
* Create Subcomment
* Edit Subcomment
* Remove Subcomment
* Create Rating to Asset
* Edit Rating to Asset
* Remove Rating to Asset
* Create Rating to Comment
* Edit Rating to Comment
* Remove Rating to Comment

### Related Website/Application
* Facebook
* Twitter
* Netflix 
* Everything

### Relevant Project 
* Apollo

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Stats |
| Collection(s): | AVR | 
| 3rd Party: | x |

### References

## Tag API $_1^2$
The Tag system allows tags to be added to an Asset and should be stored directly in the Asset. The Tag API allows developers to query based on tag, add tags, and get the most popular tags without writing custom queries for each operation. Tags are short (1 word or a short sentence) describing a user or Asset. 

### API
* Add Tag to Asset/User Profile
* Remove Tag From Asset/User Profile
* Edit Tag From Asset/User Profile
* Fetch Asset/User Tags
* Get Assets/Users By Tag
* Get Similar Tags

### Related Website/Application
* Twitter
* Tumblr
* ect

### Relevant Project 
* Chinese Kids thing
* Apollo

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Stats |
| Collection(s): | AVR | 
| 3rd Party: | x |


			// Part of AVR
			,tags:[]
		
### References

## Leaderboard $_1^2$
Leaderboard allows you to query for leaderboard results based on a variety of criteria. This API has no alteration functionality- only a series of queries. All of the Fetches should have parameters to define how the leaderboard is calculated

### API
* Fetch friend Leaderboard
* Fetch Leaderboard
* Fetch Facebook Friend leaderboard
* Fetch Leaderboard around user


### API Elaborations

### Related Website/Application
* Any Game

### Relevant Project 
* Liberty
* Phonics

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo or MySQL |
| Database(s): | Stats |
| Collection(s): | Scoreboard | 
| 3rd Party: | Facebook |

### References

[Reference](https://api.playfab.com/Documentation/)


## Massive Asset Voting And Rating System
This API is designed to allow assets to be rated, voted, and commented on. The only difference is that this one is geared towards extremely comment heavy applications and will use MySQL instead of Mongo.

### API
* Upvote Asset
* Downvote Asset
* Upvote Comment
* Downvote Comment
* Create Comment To Asset
* Edit Comment To Asset
* Remove Comment To Asset
* Create Subcomment
* Edit Subcomment
* Remove Subcomment
* Create Rating to Asset
* Edit Rating to Asset
* Remove Rating to Asset
* Create Rating to Comment
* Edit Rating to Comment
* Remove Rating to Comment

### Related Website/Application
* Imgur
* Reddit

### Relevant Project 
* Apollo

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | MySQL |
| Database(s): | AVR |
| Collection(s): | * | 
| 3rd Party: | x |

### References

## Achievements/Badges
Achievements/Badges are criteria that are automatically met based on Elements on the scoreboard. Users can attach actions to Achievements and track the number of actions that have been taken. Achievements can then be queried to find updates or new Achievements. Badges work in the same way as achievements, but there may be some subtle differences?

### API
* Upsert Achievement
* Earn achievement
* Fetch all achievements
* Check for achievement
* Fetch user achievements
* Upsert Achievement criteria

### API Elaborations

### Related Website/Application
* Any Game

### Relevant Project 
* Liberty 
* Phonics

### Linked UI Element
* Achievement Creator

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Stats |
| Collection(s): | Scoreboard && Achievements | 
| 3rd Party: | x |


		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}

### References
[Reference](https://api.playfab.com/Documentation/)

## Social 
The Social API allows users to post to a variety of social media outlets from the Front-end, and allows Lux to track those social media postings. A developer should only need to send a single request to Lux in order to Post... whatever... and then the post should be processed By Lux- including access tokens, refresh tokens, ect.

The API should open up any functionality of the Social Media outlets API that is necessary- posting to their wall, getting their likes, ect... Developers should not need to connect to the Social Media API at all, but instead run all functions via Lux.  

### Facebook API
### Twitter API
### Google API
### GitHub API
### Ect

### API Elaborations

### Related Website/Application
* Any Website/Game that posts to facebook

### Relevant Project 
* Sticky Pigs
* Liberty

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | System |
| Collection(s): | Users | 
| 3rd Party: | Facebook, Twitter, ect |

			// Part of Users doc
			,permissions:{
				facebook:{

				},
				twitter:{
	
				},
				ect.
			}

### References
[Reference](https://api.playfab.com/Documentation/)
[Reference](https://docs.oneall.com/services/implementation-guide/)

## Wishlist API
The Wishlist API allows users to save specific items into several Wishlists. Wishlists can be moved into the shopping cart with an API call. 

### API
* Move to Cart
* Create wishlist
* Upsert item
* Fetch Items
* Fetch item
* isEmpty
* Checkout
* Set Quantity
* Increase Quantity
* Decrease Quantity
* Clear All items


### API Elaborations

### Related Website/Application
* Amazon or any E-commerce website

### Relevant Project 
* Apollo 



### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Stats |
| Collection(s): | Cart | 
| 3rd Party: | x |


		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}
		
### References
[Reference](http://docs.shopify.com/manual)

## GeoFencing $_1^2$
This API allows for certain functions to be executed when a User is within a given area. Allows you to add a published document to the set when a Geo Fence is triggered. This will need a script running specifically for geofencing "cron" jobs.

### API
* Create Geo Fence
* Add Member to Fence
* Remove Member
* Update Callback
* Check Triggers
* Remove Triggers
* Set Fence Expiration
* Get All Geo Fences
* Get Active GeoFences

### API Elaborations

### Related Website/Application
* Find Friends
* Starbucks App
* Location Based Games

### Relevant Project 
* Sonic
* Scavunt

### Linked UI Element
* Admin Map
* GeoFence Creator

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: | Mongo |
| Database(s): | Geo |
| Collection(s): | Fences | 
| 3rd Party: | x |


		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}
		
### References
[Google](https://developers.google.com/maps/documentation/tracks/geofences)
[Mongo](http://docs.mongodb.org/manual/reference/operator/query-geospatial/)

## Auth/Custom Auth $_3^2$
The OAuth should provide access to any OAuth provider that the developer chooses by adding only a single link. Custom Auth should allow users to create a profile and log-in using only the API. Users can have multiple accounts linked (Facebook, Google, Custom) to a single Lux Account. Things like account reset, and Reset Password are included in the Custom Auth functionality. 

### API

### API Elaborations

### Related Website/Application

### Relevant Project 

### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References
[Reference](http://oauth.net/articles/authentication/)
[Reference](http://lepture.com/en/2013/create-oauth-server)
[Reference](http://docs.stormpath.com/rest/product-guide/)

## Roles & Rule Set
Roles and Rule sets can be arbitrarily applied to users and must be controlled on the front-end by adding calls to check the user's permissions on a given page. A User's roles and rules can dictate editing rights, page access rights, or ability to alter Rules & Roles.  

### API
* Create Rule Set
* Create Access Level
* Attach Rule to User
* Attach Rule to Asset
* Attach Rule to Page
* Attach Rule to xxxx

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Form Validation 
This can be used to access specific form element types and validate their input serverside. This can be as simple as checking that an email is properly formatted to sending an email to check that their email is valid or verify a phone number is legitimate. 

### API
* required
* min length
* max length
* exists (in assets/user)
* range length
* min value
* max value
* email (tests that it is real)
* url (tests that it is real)
* date
* date ISO
* number
* digits
* credit card (checks that it is real)
* equalTo
* file Type
* phone number

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References
[Reference](http://www.html5rocks.com/en/tutorials/forms/constraintvalidation/)

## Timer Service
The timer Service creates an instance of a clock on a server which can be referenced as a "game time" or other use of standard timing (auction, ect) in order to determine when something expires according to server time. Timer callbacks are messages that can be published to the real-time script.

### API
* Create timer
	* w/ callback
	* periodic timer (infinite or finite)
* update timer
* start/stop timer
* delete timer
* clear periodic
* reset periodic
* check time

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References
[Reference](https://api.dartlang.org/apidocs/channels/stable/dartdoc-viewer/dart:async.Timer)


## Facilitated Communication
Facilitated communication is meant to add a social element to a website, allowing users to communicate either via Video, Audio or Text. 

### Chat

#### API 
* Send Message 
* Send Typing 
* Send Read Reciept
* Check messages
* Set Status

[Reference](http://developers.livechatinc.com/rest-api/#!introduction)

### Inbox (PM)

#### API
* Get messages
* create message
* send message
* view messages with user
* delete message
* delete message thread
* mark thread as read
* mark thread as unread
* mark thread as important
* mark message as read
* mark message as unread
* mark message as important
* ect

[Reference](https://documentation.mailgun.com/api-sending.html#sending)

### Video Chat
[Reference](https://tokbox.com/opentok/libraries/client/js/)

### Audio Chat & VOIP
[Reference](https://www.twilio.com/docs/api/rest)

### Feed tool
This provides a Social network based feed that users can post content to, and can query for the latest contacts from their network.

## Match Maker API
The match maker is built on both the Social network, leaderboard, and achievements (as well as First come first serve matching), allowing you to query for a match- create a group- or create an instance of a game in order to play. The match Maker API can also be used for matching individuals on a dating site to give recommended matches. 

### API
* Get current Games
* Get Game Server
* Find match
* Start Game
* check for matches
* Join Match
* Leave Match
* Fetch Match User's Info
* Update Match info
* Fetch Match Info


### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://api.playfab.com/Documentation/Matchmaker)


## Survey Tool
This is a tool designed to allow the simple creation of survey's which can be viewed and edited via the intranet tool. Surveys are available as either anonymous or sign-in, and can be deployed internally or externally. Survey answers can be viewed in the intranet tool.

### API
* Create survey
* add question
* remove question
* update order
* get survey
* submit survey answers
* fetch survey answers

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Feedback And Helpdesk API
This API allows developers to add buttons and input boxes to the page which allow users to either 


----------


 the business, or request help. It can be linked to a chat system, or just an inbox system. The API should allow for messages to be both input to the system and Pulled out (on both the customer and business side). This will be linked to the Lux Intranet tool- which will provide an interface for businesses to view any feedback or help tickets that have been logged. 

### API
* Create ticket
	* email
	* name
	* requester_id
	* subject
	* descritption
	* status
	* priority
	* source
	* deleted
	* spam
	* responder_id
	* group_id
	* ticket_type
	* cc_email
	* is_escalated
	* attachments
	* due_by
	* cc_emails
* Create ticket w/ attachment
* View ticket
* View Ticket List
* Update Ticket
* Pick a ticket
* Delete a ticket
* Restore a ticket
* Assign a ticket
* get All ticket fields
* add note to a ticket
* add note with attachment
* view user tickets
* view users on ticket
* make agent
* view agent
* view all agents

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](http://freshdesk.com/api#introduction)

## Ad Exchange/Network/Cross Promotion API
The Differences between these 3 boils down to where the ads are sourced from/how much is being paid for them, but the API would be wrapped into one- allowing you to pull ads based on the user, the page, ect. The API would determine (based on your criteria, and your account) which ad should be displayed. The ad Exchange/Network/Cross Promotion Portal would be located on the Lux Intranet Tools, and allows users to both post ads and use them. The Ad Portal should also be available outside of the Lux system, and linked to any Ad networks that we can link it to. The Ad Portal should be API based as well. 

### API
* Create ad object
* Create segment
* Create ad unit (object, segment, geo, type [video, graphic, image], size)
* Create GeoTag
* Fetch ad Unit (by segment, geo, ect)
* Fetch ad Object
* Report Ad 

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References
[Reference](http://openx.com/)

## POI API
This API does not provide POI, but allows assets to be given "Locations" and allows querying to happen in reference to those locations. This means that you can query for assets and sort the results by distance, or some other criteria within a given distance. Developers are still expected to provide their own Assets/POI, the API just makes it easier to query for them. 

### API
* Get all points
* create geo point
* get nearby points
* get points in circle
* remove geo point
* alter-geo point

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://www.yelp.com/developers/documentation)

## Forum Tool 
This API acts as expected, allowing you to post to, or query a forum, as well as access elements of the forum like "reply" and creating threads. This may very well be integrated into the AVR set if necessary. 

### API
* Create Forum category
* update category
* view category
* view all categories
* delete category
* create forum
* update forum
* view forum
* delete forum
* create topic
* update topic
* view topic
* delete topic
* create post
* update post
* delete post

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](http://blog.vanillaforums.com/api/)

## IMAP access
Access an IMAP (or gmail) server and do all the normal functions (mark as read, read, send, ect) according to the user's account and via the API. 

### API
* Append Message
* Get Body
* check mailbox
* clear flags
* create folder
* delete message
* fetch body
* fetch header
* fetch mime header
* fetch structure
* get quota
* get subscribed
* compose mail
* move mail
* send mail
* num messages
* num recent messages
* num unread messages
* search mailbox
* get thread
* subscribe to folder
* get status of folder
* undelete message
* unsubscribe from folder

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](http://php.net/manual/en/book.imap.php)

## Gift Management API
This API is focused on giving and recieving gifts within the social network- and just adds specific edges that are formatted as "gifts". It also contains a Mongo portion that allows for the creation and deletion of gift definitions, and can be used in parallel to either the payment API or the transaction server.  

### API
* Create Gift
* Distribute Gifts
* Send Gift
* Request Gift
* Get Gift Requests
* Accept Gift Request
* Reject Gift Request
* Remove Gifts
* Get All gifts
* Get Gift Count
* Get Gift By Name
* Get Gift By Tag
* Delete Gift by Name


### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References


## Payment API
The Payment API is a method of integrating credit card payments into the site so they are naturally processed on the server- including setting up reoccurring payments, setting up future payments, processing credit cards, and automatically disabling features/access if payment is not processed. The Payment system can originally be a wrapper for the PayPal API, but later should be developed as a custom Direct Deposit payment system. The Payment system makes security crucial. 

### API

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://stripe.com/docs/checkout)
[Reference](https://developer.paypal.com/docs/api/)

## Inventory API
The inventory API allows developers to add and remove items from an inventory in order to track inventory. 

### API

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Shopping Cart API
The Shopping cart acts as it should with links to Assets and allows Checking out which ties directly to the Payment system

### API
* Create cart
* Add item
* Get Items
* Get item
* is Empty
* Checkout
* Set Quantity
* Increase Quantity
* Decrease Quantity
* Remove Item
* Remove All items
### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](http://docs.shopify.com/manual)

## Order API
The Order API allows users to place orders into an order system, and allows a second API to "fulfill" orders. Order Fulfillment is tied to the inventory system as well, and inventory and Shopping cart system as well. 

### API

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## AJAX Search API
The AJAX Search API acts as a querying functionality for Assets- but is tailored to search tags, multiple collections, and return a projected set of information to the database. Results can also be limited to a certain number- however a cursor object is created which allows them to view more results by querying just that cursor object. 

### API
* Search for 
* Add to selected

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Collection Querying
Collection Querying allows for any arbitrary collection in any database to be queried, but not upserted. 

### API
* Query

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Newsletter API
The newsletter API allow you to add or remove members from a mailing list- add or remove newsletters to be sent out, and is linked to the User's document, so that suspending their account will remove them from the list, and updating the email on their account can update the email on the list. Non-account emails can also be added to the list. The newsletter API automatically appends an unsubscribe link, and allows you to send HTML based newsletters or mass emails out to Users and Subscribers. This will use the Amazon Message Sending Service (the one for mass no-reply emails). 

### API

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://apidocs.mailchimp.com/api/downloads/)
 
## Image Processing API
This API Allows you to run server side image processing on a file that has been uploaded to S3, and save that file back to S3 as well as return the original file to the Developer query. 

### API
* Create Editing Object
* Resize
* Thumbnail
* Scale
* Crop
* Convert Format
* Add Filter
* Add Layer
* Tile
* Rotate
* Slice image 
* Add Object to Layer
* Transform/Move

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://github.com/6px-io/6px-api-docs)

## Short Code Generator
This API can be used to generate Short Codes and link them to a user or an Asset. It also allows developers to verify the Short code and return the Document that is linked to it. When a short code is 

### API 
* Generate Code
* Attach to user
* attach to reward
* attach to location
* attach to discount
* redeem code
* get code owner

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Reward Service API
Rewards, which are often mapped to short codes (or have short codes mapped to them) can work as a discount when using the payment system- and payment will be partially paid via a corporate account opposed to the user's account. Rewards can be given and tracked in a variety of ways. Rewards can also just be counted as a discount opposed to actually subtracting from the corporate account. 

### API
* Create reward
* Get reward description
* Redeem reward
* add reward to account
* remove reward from account
* use reward
* Pass reward into payment

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Push Messaging
This is to be built on top of Amazons push notification service, but we will manage the user's account preferences and stuff?

### API
* Add device
* Send Notification to User
* Send Notification to Group
* Publish Notification for subscribers
* Create notification
* Change notification settings
* Subscribe user to notifications query
* Unsubscriber user to notifications query

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://pushover.net/api)

## Auction API
This provides auction selling and buying functionality for unique Assets. 

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](https://go.developer.ebay.com/api-documentation)

## Recommendations Engine 
This needs more planning- but originally will just recommend assets based on the current asset. Eventually it should track user activity, user searches, previous purchases, ect to come up with exactly which asset is desired

### API
* Add to User preference
* Add to User history
* Get user Recommendations
* Get Similar
* Get by .... 

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Virtual Server API
The virtual server API creates a temporary server box that users can access using API calls and file uploads, these boxes can be saved and destroyed via API, and output from terminal execution can be returned via API

### API

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Server Code Execution System
This API Allows users to simply execute a script that has been loaded via FTP onto the server, either by an HTTP Call or as a Cron Job. Server Code can be tested using the Virtual Server API. The Server code Execution system can be used to add custom functionality or add custom logic to a game which can (or should not) be executed on the client machine. 

### API
* Get Server Script Id
* Run Server Script
* Get Revision History
* Set Published Revision
* Update Cloud Script
* Test Cloud Script

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Avatar Service
Create an avatar by plugging in certain variables and getting a full Model/image returned (which can be saved for quick generation). This is a silly add-on type feature and not a necessary element. 

### API
* Create Avatar
* Get All Avatars
* Get Avatar by Name
* Update Avatar
* Remove Avata
* Avatar From image
* Adjust Feature
	* Clothes
	* Hair
	* ect

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

## Logging API
The Logging API is primarily used for Analytics/Crash testing, and allows developers to log User Actions or Application Level Errors into a Lux Collection. The Timestamp, IP, and Other information will be automatically added as well. 

### API
* Log Event
* Fetch Logs By error
* Fetch Logs by ...

### API Elaborations

### Related Website/Application

### Relevant Project 



### Linked UI Element

### Document Structure

| Property | Value |
|----------|-------|
| DB Provider: |  |
| Database(s): |  |
| Collection(s): |  | 
| 3rd Party: |  |

		{ 
			_id: ObjectId("507f1f77bcf86cd799439011"),
		}


### References

[Reference](http://api.shephertz.com/app42-docs/app-logging-service/)


----------------------------------

