# Lux  XDE

## Hardware Design Suite
The Hardware design suite should be geared towards users to develop hardware, PCBs, and layouts. It is meant for product prototyping from within the lux system, and should include easy access to a variety of tools and services. http://123d.circuits.io/

### Hardware Component Creator
The Component creator allows users to add components with real values to a system- and allows components to simulate code execution. 

### Hardware simulator & Code simulator (Arduino/Edison)
The hardware simulator should test both Code and circuits so that an entire first stage prototype can be built for any product before any parts are ordered. 

## Pixlr Editor
This provides both vector and pixel art to be performed from within the web browser/intranet tool and allows users to save their work to the cloud, as well as make it available to other system users. 

### Favicon Generator
The same as the pixlr editor, but geared towards Favicons. 

### Graphic Design Generator
The Same as the pixlr editor but geared towards UI/UX design and vector art. 

## 3D CAD/Animation
A full CAD and animation software available online. 

## GistBox
The GistBox allows users to share code within their organization or externally directly from the the IDE. 

## Component Marketplace
The Component Marketplace allows users to share any Components that are not proprietary for use outside the company, as well as to grab any internal components that exist. 

## Ad Exchange/Network/Cross Promotion Marketplace
This provides a network for users to access the marketplace and find ads to either sell or display. Ads can be added to a cart for display, or uploaded for marketing. 

## Tools/Libraries

### Sonic
Sonic Libraries should be included for device applications, and should have a JS wrapper that allows developers to easily and quickly use sonic within an application. 

### GitHub Integration
Elements should be syncable with github and have a local git repository available. You should be able to perform Pull Requests and Merges from within the application, as well as be able to fetch new code. This means that each users code base should be connected to a fork of a master. 

### App Store/Submission
The should be a deploy application to send applications to the app store, and an update feature that can update applications when necessary. 

### OS/Browser Emulator
The editors should have OS and Browser emulators available which render the elements and you can interact with.  

### CMS Hooks
Libraries should be avalable to easily create CMS hooks in the format 

		{{content}}
		{{about}}
		{{link}}[href]

or something similar.

These will be interpreted server side to be converted into CMS content- either to be replaced on the server side, or replaced on the client-side. This can be used in conjunction with the template renderer. 

### Cross Platform Tools
This should allow code to be written in JS/HTML and rendered on the appropriate device in a browser wrapper, and as a stand alone webpage. CSS should be rendered separately for each device type- and targeted at working across all devices. 

### Hardware integration Tools
JS wrappers for device functionality like: camera, gps, ect.

### Localization Toolkit 
A few lines of code to set-up how often the device location should be updated on the server  

### Ad Integration Library
A few lines of code to include an ad into a space- optimized for the device dimensions, pulled from lux, and fit to the container. Ads that are not shown on the page will not be fetched- and fetching ads can be set to happen after the page loads (to avoid ad block). Ads can also be triggered before videos, or full page ads after a button is pressed.

### Mobile App Management Library
MAM is the ability to control who can use an application and who is allowed to open an application based on their credentials. 

### Mobile Device Management 
MDM is a library that allows a company to control a devices functionality because this app was downloaded. This can be tied to Mobile App Management in that some applications are unusable if the MDM application is not installed. 

### App Monetization/in-App Sales Library
Similar to device hardware libraries, this allows developers to redirect users to the app store and manage what purchases have been made in the app store.  

### Automatic Offline Handling 
Saves data locally when connection is not available and forwards it later- prevents users from doing anything that requires connection if one is not available 

## App Store Optimization
App Store optimization uses the SEO tags on a page to generate ASO tags for automatic app submission. 

## Automated App Testing
Once a test are loaded programatically and can be executed on the server at given intervals- which will generate reports and send them to developers. 

## Beta Testing Distribution Set
Beta Testing distribution allows users to deploy an app via a web link opposed to via the app store. The user can also create Beta Testing prompts which can be deployed as a user interacts with the application as a prompt. 

