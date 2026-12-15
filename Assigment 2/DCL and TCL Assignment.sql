-- DCL and TCL Assignment --
create database Bank;
use Bank;

-- Create the account table --
create table account (
    account_id int primary key,
    account_holder varchar(50),
    balance decimal(12,2),
    branch varchar(50)
);

-- Create a database user --
desc account;
start transaction;

-- Insert first account --
insert into account(account_id, account_holder, balance, branch)values(1, 'Arun', 50000, 'Chennai');
savepoint insert1;

-- Insert second account --
insert into account(account_id, account_holder, balance, branch)values(2, 'Priya', 75000, 'Bangalore');
savepoint insert2;

-- Update account balance --
update account set balance = 90000 where account_id = 2;
savepoint update1;

-- Rollback to insert1 --
rollback to insert1;

-- Check records --
select * from account;

-- Commit transaction --
commit;

