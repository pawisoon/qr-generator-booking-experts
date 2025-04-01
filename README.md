
# qr-generator-booking-experts

This app was created as a part job interview of technical assesment at Booking Experts. 

***

# Getting Started with local development

1. Install Postgresql: 

    `brew install postgresql`

2. Include postgresql binary in path

    `echo 'export PATH="/usr/local/opt/postgresql@10/bin:$PATH"' >> ~/.bash_profile`

3. Restart shell and then start a service 

    `brew services start postgresql@10`

4. Create a Database Role for application 

    `createuser -P -d qrgenerator`
5. Store your password in an environment variable at login

    `echo 'export qrgenerator_DATABASE_PASSWORD="<YourRolePassword>"' >> ~/.bash_profile`

6. Create database

    `rails db:create`