# Lux – Platform Notes – 2014/04/04

### Philadelphia Game Lab

  

  * Source (developer)

    * Git Hub

    * Source Forge

  

  * Client (user, per product)

    * Hosted (eg school partnership)

    * Partner integrations (eg Steam, GOG)

    * Other types of products (eg website)

  

  * Installation

    * PC

    * Mac

    * Linux

    * Plug-in

  

  * Account

    * Registration + Authentication (proprietary, FB/G+)

      * Name

      * Age

      * Email

      * Location

      * Etc

    * User creation / storage / updating (eg db + overall framework)

    * Billing

      * Secure payments + storage + compliance

      * Partner integrations (Amazon, Google, PayPal) 

  

  * Updates

    * Launcher

      * Synchronization

      * Patches

      * Content streaming

  

  * Character Creation

    * Full initial profile creation as required by product

  

  * Tutorials / progression

    * Logging and tracking (user actions)

    * Scripted / forced

    * Passive / reminder

    * Optional

    * Achievements

    * Help

      * Knowledge base

      * CS / GM integrations and admin

  

  * News

    * Daily news

    * Daily bonus

    * Daily mission

    * Feed

      * Proprietary Big Data

        * Need a separate structure to house, analyze and use the data that we gain from the game. Make sure it doesn’t disrupt live game playing.

          * Query-based engines to mine

          * Message queues 

      * SNS

  

  * Character

    * Profile

    * Level (+XP, passive and / or active)

    * Skills

    * Rank

    * Wallet

    * Inventory

      * Consumables

      * Equipment

      * Crafting

        * Materials

        * Results

  

  * Economy

    * Currency

      * Earned currency

      * Paid currency

        * Partner integrations

      * Clan currency

      * Faction currency

      * Loyalty currency

    * Market

      * Storefronts

      * Item display

      * Pricing

      * CMS

        * Features / Shelf space

        * Pricing

        * Categorization

        * Bundles

        * Promotions

  

  * Social

    * Chat / Messaging

      * SMS

      * Email

      * Channels

        * World

        * Local

        * Guild

        * Private / Custom

    * Leaderboards

    * Group 

      * Party, small-group

      * Raid, large group

    * Players

      * Search

      * Profiles

      * Friend

      * Block

    * Friends list

      * Friends

      * Blocked

    * Tournaments

      * Ladder

      * Seasons

      * Partner integrations

        * Twitch

        * YouTube

        * MLG

    * Guild

      * Management

        * Creation

        * Recruiting

        * Benefits

          * Goals

          * Access

          * Rewards

        * Admin

          * Roles

            * Leaders

            * Officers

            * Members

            * Recruits

          * Inventory

          * Profile

            * UGC news and updates

            * Emblem

  

  * Options

    * Graphics

    * Sound

    * Controls

    * Game play

    * Network

    * Other

  

  * Game play

    * Product / Genre / Mode

      * Shooter

      * Adventure / RPG

      * Sports

      * Lobby

      * Website

    * Client

    * Custom backend components / servers

  

  * Admin

    * Analytics

      * KPIs (key-performance indicators)

        * Monthly active users, daily active users, etc.

      * Dashboard

        * Curated

        * Query based

      * Telemetry

        * In-depth analysis of behavior that’s not through raw numbers but requires telemetrics.

          * Example for shooter mmo, use heat-map.

      * Heuristics

      * Partner integrations (eg mixpanel)

      * Proprietary Big Data (mentioned above, as well)

        * Need a separate structure to house, analyze and use the data that we gain from the game. Make sure it doesn’t disrupt live game playing.

          * Query-based engines to mine

          * Message queues 

    * GM

      * Ban

      * Reward

      * Review

      * Reports / tickets

      * Bugs

      * Logs

      * Announcements

      * RP

    * Anti cheating / hacking

    * CMS / Dev tools

      * Market

        * Pricing

        * Promotions

        * Catalog management

      * Missions

        * Authoring

        * Deployment

      * Items

        * Authoring

        * Deployment

  

  * Client / game play concepts

    * Elemental (petri dish)

      * Thoughts: “strains of things”, “molecules”

      * Want to make sure it’s emotionally compelling

      * Make something that is interesting to study (hence “petri dish”)

        * Work around a decision tree with networked effects

      * Petri dish view (as in bird’s eye view looking down and “studying” – on a molecular level, how do we socialize and interact, etc.) – can toggle between the “scientific” view and the “agent” view. Think Darwinia.

        * Thinking of totem as a DNA strand that evolves and grow.

        * Also think of Neo in the matrix, seeing The Matrix for the first time and seeing how everything else is interacting.

        * Other idea: have certain areas of the map light up when, for example, fights are happening in a certain area.

        * Idea: Big world, every player has their own base/world, competing with other gods/players. Can transport consciousness into an individual thing.

        * Collective consciousness

      * Play Dark Souls! Do it.

      * Spore: look at it for reference.

      * Have a world with a few resources and then let everyone go. People go out and start building their own world, areas. Then interesting interactions start happening.

        * What if you get annihilated?

          * Respond a start a new base.

    * Cyberspace (3d web)

      * Trend: potential 3D web (especially with WebGL)

        * Hypothesis: people are going to start making 3D websites like Flash websites, back in the day.

        * Where does this evolve? Like the Futurama episode.

        * Imagine Facebook in the 3D web. Basically like an MMO.

        * So, create a set of “stuff” that is like the 3D web. Create a “cool” open-source toolkit for 3D web using a MMO. 

    * D&amp;D (Will be “eliminated”)

      * While Everquest Next is pushing high-end of 3D environments in PC environments, how about something for mobile and tablets that replicates the D&amp;D experience (DM and user) and reconstructs it into 16-bit MMO final fantasy-era experience (look at Never Winter nights and look at world-building tools to simplify for this paradigm)

        * Especially geared towards touch experience and portability so friends are able to meet to play D&amp;D – basically the digital version D&amp;D so you get rid of pen and paper.

          * Toolkit for D&amp;D

      * Light on the MMO, but character can be persistent and campaign sharable.

      * User-generated content. So have a persistent part with character and then add-ons that are user-generated.

  

  

  * Open source MMO comps

    * Planeshift

    * Ryzom

    * The World

    * WorldForge

    * CrossFire

    * The Mana World

    * Multiverse

  * Open source engines / SDKs

    * id 1-4

    * Blender

    * Cocos

    * Ogre

  * Commercial engines / SDKs

    * Unity

      * C#, not as powerful. Very black-box, wouldn’t be able to open-source it. 

      * However, we could rapidly prototype.

    * Unreal

      * Um, no. They take 5% and C++ documentation is very sparse. Their current version is a work in progress. So forget about it.

    * GameMaker

    * WebGL (for cyberspace concept)

  * General UI

    * Creating front-ends for each of the things that need a front-end (like chat)

  * API

    * How the client will interact with the backend

      * Probably a simple http based API

  

  

  

  

  

  

  

  

  

  

  

  

  

  

  

  

**Next steps:**

  1. Vet list to make sure we have everything for backend (research MMOs)

  2. Tech Vet: Feature-by-feature, figure out how to implement

    1. Technologies to use, where it sits in architecture of the platform, etc.

    2. What does server infrastructure look like

    3. Start tutorials on node.js if you don’t know it already – validate that for each feature, we should use it. Also decide if you need other languages to cover certain aspects of a backend feature.

  3. Production timeline: waterfall.

    1. Backend – get it done.

    2. We can mess around with the front-end.

  4. Look at all open source MMO (esp for help with backend), open source SDKs, commercial engine SDK.

  5. Alex – compile images and data about the various games that were mentioned. Flesh out ideas for game designs. 

  6. Jun – look at general UI

  

**Three questions to answer when making a product:**

  1. Why (for the backend)?

    1. We make an MMO platform (backend) that is open-sourced that enables the indie development community to spend time making the fun front-end.

  2. What?

    1. List of backend features.

  3. How?

    1. Go through all the features and decide how to implement.

  

**Front-end**

  1. Why?

    1. Show off our the back-end we’ve developed

    2. Make a new kind of MMO that is _not_ a WoW clone

  2. What?

    1.   3. How?