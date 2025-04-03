
# qr-generator-booking-experts

This app was created as a part job interview of technical assesment at Booking Experts. 


## Features: 
- QR Code generation with choosen content
    - QRs saved under logged in account 
    - Anonymous QR code creation
- Login form and authorisation
- QR Code deletion for logged in accounts
- Admin panel
    - Administer existing users and create new accounts 
    - View over user created QRs 

## Technologies used:
- Ruby on Rails 
- Bootstrap 5
- Postgresql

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

6. Create database, migrate and populate with seed data

    `bin/rails db:create`
    `bin/rails db:migrate`
    `bin/rails db:seed`

7. Run bundle install 

    `bundle install`

8. Run app server 

    `rails server --binding=127.0.0.1`

9. Visit 

    `http://localhost:3000/`


***
## Optional: Use Docker: 

1. Run `docker compose build` to build 
2. Run `docker compose up` to run app
3. Visit 
    `http://localhost:3000/`

***

# App Credentials 

To login as `adminUser` or `regularUser` use password `secret`.

