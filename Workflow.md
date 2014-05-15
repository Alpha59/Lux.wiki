## Forking 

1. go to https://github.com/PhiladelphiaGameLab/Lux
2. Fork the repository under your account
3. Clone the repository to your local machine

		$ git clone https://github.com/<username>/Lux.git
		$ cd Lux

4. Enter Username/password
5. Assign upstream to the original 

		$ git remote add upstream https://github.com/PhiladelphiaGameLab/Lux.git
		$ git fetch upstream
		
6. Push commits to local repository

		$ git add <file1> <file2>
		$ git commit -m "message about changes"

7. Push commits to your fork

		$ git push origin master
		
8. When needed you can pull in and update your repository with 

		$ git fetch upstream
		$ git merge upstream/master
		
9. Create pull request on github when your section is complete
10. Changes will be confirmed and merged on github

### Amazon Web Services
1. From a ssh client:
    * Terminal 
    * [online](https://chrome.google.com/webstore/detail/secure-shell/pnhechapfaindjhompbnflcldabbghjo)
    * [PuTTY](http://www.putty.org/)
2. Use the Lux.pem that was distributed via email
3. Connect through the ip: 

		54.187.102.63

4. user name 

		ec2-user

5. total command:
 
		$ ssh -i <path>/Lux.pem ec2-user@54.187.102.63 (ssh cmd line only)


6. After connecting, in the home folder- fork your repo (using your name)

		$ git clone https://github.com/<username>/Lux.git <firstname>

7. and in order to download latest:

		$ cd <firstname>
		$ git fetch; git merge origin/master;
or 

		$ cd <firstname>
		$ latest

8. Then compile and execute as normal (g++) is installed. 

