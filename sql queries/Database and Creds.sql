create database CryptoDB;
Go

create login [your_username] with password = '[your_password]'
Go

Use CryptoDB;
Go
Create user [your_username] for login [your_username];
Go

Alter Role [db_owner] add member [your_username];
go