CREATE DATABASE IF NOT EXISTS ATMSystem;
USE ATMSystem;

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    PIN VARCHAR(4) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE,
    Status ENUM('Active', 'Inactive', 'Blocked') DEFAULT 'Active'
);

CREATE TABLE Branches (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(50) NOT NULL,
    Location VARCHAR(100),
    Manager VARCHAR(100),
    Established DATE
);

CREATE TABLE AccountNumbers (
    AccountNumber VARCHAR(20) PRIMARY KEY,
    CustomerID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Accounts (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    AccountType ENUM('Savings', 'Current', 'Salary', 'Fixed Deposit'),
    Balance DECIMAL(15,2) DEFAULT 0.00,
    OpenDate DATE,
    LastTransactionDate DATE,
    AccountNumber VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (AccountNumber) REFERENCES AccountNumbers(AccountNumber)
);

CREATE TABLE ATMMachines (
    ATMID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    BranchID INT,
    Status ENUM('Active', 'Maintenance', 'Out of Service'),
    CashBalance DECIMAL(15,2) DEFAULT 0.00,
    LastRefill DATE,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE TABLE Transactions (
    TransactionID BIGINT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    ATMID INT,
    TransactionType ENUM('Withdrawal', 'Deposit', 'Transfer', 'Balance Inquiry'),
    Amount DECIMAL(15,2),
    TransactionDate DATETIME,
    TransactionStatus ENUM('Success', 'Failed', 'Pending'),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (ATMID) REFERENCES ATMMachines(ATMID)
);

CREATE TABLE Beneficiaries (
    BeneficiaryID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    BeneficiaryName VARCHAR(100) NOT NULL,
    BeneficiaryAccount VARCHAR(20) NOT NULL,
    AddedDate DATE,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (BeneficiaryAccount) REFERENCES AccountNumbers(AccountNumber)
);

INSERT INTO Branches (BranchName, Location, Manager, Established)
 VALUES
('Main Branch', '123 Bank St, Karachi', 'Ahmed Khan', '2004-05-15'),
('North Branch', '456 Market Rd, Lahore', 'Fatima Ali', '2008-11-30'),
('East Branch', '789 Mall Ave, Islamabad', 'Zain Malik', '2012-03-22');

INSERT INTO ATMMachines (Location, BranchID, Status, CashBalance, LastRefill)
 VALUES
('Main Branch Lobby', 1, 'Active', 5000000.00, '2025-06-20'),
('North Branch Entrance', 2, 'Active', 3000000.00, '2025-06-18'),
('City Mall, Karachi', 1, 'Active', 2000000.00, '2025-06-15'),
('University Campus, Lahore', 2, 'Maintenance', 0.00, '2025-06-10');

INSERT INTO Customers (FullName, PIN, Phone, Email, JoinDate) 
VALUES
('Ali Khan', '1234', '03001234567', 'ali.khan@email.com', '2005-01-15'),
('Sara Ahmed', '5678', '03331234567', 'sara.ahmed@email.com', '2008-02-20'),
('Bilal Raza', '9012', '03111234567', 'bilal.raza@email.com', '2012-03-10'),
('Fatima Malik', '3456', '03211234567', 'fatima.malik@email.com', '2015-04-28'),
('Ahmed Hassan', '7890', '03451234567', 'ahmed.hassan@email.com', '2020-05-15');

INSERT INTO AccountNumbers (AccountNumber, CustomerID) 
VALUES
('ACC10001', 1),
('ACC10002', 2),
('ACC10003', 3),
('ACC10004', 1),
('ACC10005', 4),
('ACC10006', 5);

INSERT INTO Accounts (CustomerID, BranchID, AccountType, Balance, OpenDate, LastTransactionDate, AccountNumber) 
VALUES
(1, 1, 'Savings', 150000.00, '2005-02-15', '2025-06-20', 'ACC10001'),
(2, 1, 'Current', 500000.00, '2008-03-20', '2025-06-18', 'ACC10002'),
(3, 2, 'Salary', 75000.00, '2012-04-10', '2025-06-15', 'ACC10003'),
(1, 3, 'Fixed Deposit', 1000000.00, '2015-05-05', '2025-06-10', 'ACC10004'),
(4, 1, 'Savings', 25000.00, '2018-06-28', '2025-06-05', 'ACC10005'),
(5, 2, 'Savings', 50000.00, '2020-07-15', '2025-05-30', 'ACC10006');

INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus, TransactionDate) 
VALUES
(1, 1, 'Withdrawal', 5000.00, 'Success', '2015-06-20 10:00:00'),
(2, NULL, 'Deposit', 20000.00, 'Success', '2015-07-15 14:30:00'),
(3, 2, 'Withdrawal', 10000.00, 'Success', '2016-03-10 09:15:00'),
(1, 1, 'Transfer', 3000.00, 'Success', '2016-08-22 16:45:00'),
(2, 3, 'Withdrawal', 15000.00, 'Success', '2017-01-05 11:20:00'),
(4, NULL, 'Balance Inquiry', NULL, 'Success', '2017-09-30 10:00:00'),
(5, 1, 'Deposit', 25000.00, 'Success', '2018-05-18 13:10:00'),
(3, 2, 'Withdrawal', 8000.00, 'Failed', '2018-11-11 15:30:00'),
(1, 1, 'Withdrawal', 12000.00, 'Success', '2019-02-14 12:00:00'),
(2, 3, 'Transfer', 7000.00, 'Success', '2019-07-04 09:45:00'),
(4, NULL, 'Deposit', 5000.00, 'Success', '2020-04-28 14:20:00'),
(5, 1, 'Withdrawal', 10000.00, 'Success', '2020-08-15 16:30:00'),
(3, 2, 'Deposit', 15000.00, 'Success', '2021-01-10 10:15:00'),
(1, 1, 'Balance Inquiry', NULL, 'Success', '2021-06-30 11:00:00'),
(2, 3, 'Withdrawal', 25000.00, 'Success', '2022-03-15 13:45:00'),
(4, NULL, 'Transfer', 3000.00, 'Success', '2022-09-22 15:10:00'),
(5, 1, 'Withdrawal', 8000.00, 'Success', '2023-02-18 12:30:00'),
(3, 2, 'Deposit', 12000.00, 'Success', '2023-07-07 10:45:00'),
(1, 1, 'Withdrawal', 15000.00, 'Success', '2024-01-25 09:15:00'),
(2, 3, 'Balance Inquiry', NULL, 'Success', '2024-05-30 14:00:00'),
(1, 1, 'Withdrawal', 10000.00, 'Success', '2025-06-20 10:00:00'),
(1, 1, 'Balance Inquiry', NULL, 'Success', '2025-06-20 10:05:00'),
(2, 3, 'Withdrawal', 20000.00, 'Success', '2025-06-21 12:00:00'),
(3, 2, 'Deposit', 15000.00, 'Success', '2025-06-22 09:00:00'),
(1, 1, 'Transfer', 5000.00, 'Success', '2025-06-22 15:00:00'),
(4, NULL, 'Balance Inquiry', NULL, 'Success', '2025-06-23 08:00:00'),
(5, 1, 'Withdrawal', 10000.00, 'Failed', '2025-06-23 14:00:00'),
(2, 3, 'Withdrawal', 50000.00, 'Success', '2025-06-24 11:00:00');

INSERT INTO Beneficiaries (AccountID, BeneficiaryName, BeneficiaryAccount, AddedDate)
 VALUES
(1, 'Sara Ahmed', 'ACC10002', '2016-03-15'),
(1, 'Bilal Raza', 'ACC10003', '2017-08-22'),
(2, 'Ali Khan', 'ACC10001', '2018-05-10'),
(3, 'Fatima Malik', 'ACC10005', '2019-11-30');

-- 1. List all active customers
SELECT * FROM Customers WHERE Status = 'Active';

-- 2. Show accounts with balance > 100,000
SELECT AccountID, AccountType, Balance 
FROM Accounts 
WHERE Balance > 100000;

-- 3. Count transactions by type
SELECT TransactionType, COUNT(*) AS TransactionCount
FROM Transactions
GROUP BY TransactionType;

-- 4. Find customers who joined between 2010-2020
SELECT FullName, JoinDate 
FROM Customers 
WHERE YEAR(JoinDate) BETWEEN 2010 AND 2020;

-- 5. List ATMs with cash balance < 1,000,000
SELECT ATMID, Location, CashBalance 
FROM ATMMachines 
WHERE CashBalance < 1000000;

-- 6. Show customers with their account details
SELECT c.FullName, a.AccountType, a.Balance, b.BranchName
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
JOIN Branches b ON a.BranchID = b.BranchID;

-- 7. List all transactions with customer names
SELECT t.TransactionID, c.FullName, t.TransactionType, t.Amount, t.TransactionDate
FROM Transactions t
JOIN Accounts a ON t.AccountID = a.AccountID
JOIN Customers c ON a.CustomerID = c.CustomerID;

-- 8. Show ATMs with their branch information
SELECT a.ATMID, a.Location AS ATMLocation, b.BranchName, b.Location AS BranchLocation
FROM ATMMachines a
LEFT JOIN Branches b ON a.BranchID = b.BranchID;

-- 9. Find beneficiaries for each account
SELECT a.AccountID, c.FullName, b.BeneficiaryName, b.BeneficiaryAccount
FROM Accounts a
JOIN Beneficiaries b ON a.AccountID = b.AccountID
JOIN Customers c ON a.CustomerID = c.CustomerID;

-- 10. List failed transactions with customer details
SELECT t.TransactionID, c.FullName, t.TransactionType, t.Amount, t.TransactionDate
FROM Transactions t
JOIN Accounts a ON t.AccountID = a.AccountID
JOIN Customers c ON a.CustomerID = c.CustomerID
WHERE t.TransactionStatus = 'Failed';

-- 11. Total balance by account type
SELECT AccountType, SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

-- 12. Average transaction amount by ATM
SELECT a.Location, AVG(t.Amount) AS AvgTransactionAmount
FROM Transactions t
JOIN ATMMachines a ON t.ATMID = a.ATMID
WHERE t.TransactionType = 'Withdrawal'
GROUP BY a.Location;

-- 13. Number of customers per branch
SELECT b.BranchName, COUNT(DISTINCT a.CustomerID) AS CustomerCount
FROM Accounts a
JOIN Branches b ON a.BranchID = b.BranchID
GROUP BY b.BranchName;

-- 14. Yearly withdrawals
SELECT YEAR(TransactionDate) AS Year, SUM(Amount) AS TotalWithdrawals
FROM Transactions
WHERE TransactionType = 'Withdrawal'
GROUP BY YEAR(TransactionDate);

-- 15. Customer with the highest balance
SELECT c.FullName, a.Balance AS MaxBalance
FROM Accounts a
JOIN Customers c ON a.CustomerID = c.CustomerID
ORDER BY a.Balance DESC
LIMIT 1;

-- 16. Customers with no recent transactions (last 2 years)
SELECT FullName 
FROM Customers
WHERE CustomerID NOT IN (
    SELECT DISTINCT a.CustomerID
    FROM Transactions t
    JOIN Accounts a ON t.AccountID = a.AccountID
    WHERE t.TransactionDate > DATE_SUB(CURRENT_DATE(), INTERVAL 2 YEAR)
);

-- 17. ATMs needing refill (cash < 20% of average)
SELECT Location, CashBalance
FROM ATMMachines
WHERE CashBalance < (SELECT AVG(CashBalance)*0.2 FROM ATMMachines);

-- 18. Accounts with balance > average balance
SELECT AccountID, Balance
FROM Accounts
WHERE Balance > (SELECT AVG(Balance) FROM Accounts);

-- 19. Second highest account balance (handles ties)
SELECT c.FullName, a.Balance
FROM Accounts a
JOIN Customers c ON a.CustomerID = c.CustomerID
WHERE a.Balance = (
    SELECT DISTINCT Balance
    FROM Accounts
    ORDER BY Balance DESC
    LIMIT 1 OFFSET 1
);

-- 20. Customers with multiple accounts
SELECT c.FullName, COUNT(a.AccountID) AS AccountCount
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
GROUP BY c.FullName
HAVING COUNT(a.AccountID) > 1;

-- 21. Procedure for balance inquiry
DELIMITER $$
DROP PROCEDURE IF EXISTS BalanceInquiry$$
CREATE PROCEDURE BalanceInquiry(IN accid INT)
BEGIN
    SELECT Balance 
    FROM Accounts 
    WHERE AccountID = accid;
END$$
DELIMITER ;

-- 22. Procedure for cash withdrawal
DELIMITER $$
DROP PROCEDURE IF EXISTS WithdrawCash$$
CREATE PROCEDURE WithdrawCash(
    IN accid INT, 
    IN atmid INT, 
    IN amount DECIMAL(15,2),
    OUT status VARCHAR(50)
)
BEGIN
    DECLARE currentbal DECIMAL(15,2);
    DECLARE atmcash DECIMAL(15,2);
    
    SELECT Balance INTO currentbal FROM Accounts WHERE AccountID = accid;
    IF currentbal IS NULL THEN
        SET status = 'Failed - Invalid Account';
        INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus)
        VALUES (accid, atmid, 'Withdrawal', amount, 'Failed');
    ELSE
        SELECT CashBalance INTO atmcash FROM ATMMachines WHERE ATMID = atmid;
        IF atmcash IS NULL THEN
            SET status = 'Failed - Invalid ATM';	
            INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus)
            VALUES (accid, atmid, 'Withdrawal', amount, 'Failed');
        ELSEIF amount <= 0 THEN
            SET status = 'Failed - Invalid Amount';
            INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus)
            VALUES (accid, atmid, 'Withdrawal', amount, 'Failed');
        ELSEIF currentbal >= amount AND atmcash >= amount THEN
            UPDATE Accounts SET Balance = Balance - amount WHERE AccountID = accid;
            UPDATE ATMMachines SET CashBalance = CashBalance - amount WHERE ATMID = atmid;
            INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus)
            VALUES (accid, atmid, 'Withdrawal', amount, 'Success');
            SET status = 'Success';
        ELSE
            INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus)
            VALUES (accid, atmid, 'Withdrawal', amount, 'Failed');
            SET status = 'Failed - Insufficient Funds';
        END IF;
    END IF;
END$$
DELIMITER ;

-- 23. Function to calculate interest
DELIMITER $$
DROP FUNCTION IF EXISTS CalculateInterest$$
CREATE FUNCTION CalculateInterest(
    balance DECIMAL(15,2), 
    rate DECIMAL(5,2), 
    years INT
) 
RETURNS DECIMAL(15,2)
DETERMINISTIC
BEGIN
    RETURN balance * (rate/100) * years;
END$$
DELIMITER ;

-- 24. View for customer account summary
DROP VIEW IF EXISTS CustomerAccountSummary;
CREATE VIEW CustomerAccountSummary AS
SELECT c.FullName, c.Phone, a.AccountID, a.AccountType, a.Balance
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID;

-- 25. Trigger to update last transaction date
DELIMITER $$
DROP TRIGGER IF EXISTS UpdateLastTransaction$$
CREATE TRIGGER UpdateLastTransaction
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    IF NEW.TransactionType IN ('Withdrawal', 'Deposit', 'Transfer') THEN
        UPDATE Accounts 
        SET LastTransactionDate = DATE(NEW.TransactionDate)
        WHERE AccountID = NEW.AccountID;
    END IF;
END$$
DELIMITER ;

-- 26. Yearly transaction report
SELECT 
    YEAR(TransactionDate) AS Year,
    SUM(CASE WHEN TransactionType = 'Withdrawal' THEN Amount ELSE 0 END) AS TotalWithdrawals,
    SUM(CASE WHEN TransactionType = 'Deposit' THEN Amount ELSE 0 END) AS TotalDeposits,
    COUNT(*) AS TransactionCount
FROM Transactions
GROUP BY YEAR(TransactionDate);

-- 27. ATM cash status report
SELECT 
    a.Location AS ATMLocation,
    b.BranchName,
    a.CashBalance,
    DATEDIFF(CURRENT_DATE(), a.LastRefill) AS DaysSinceLastRefill
FROM ATMMachines a
LEFT JOIN Branches b ON a.BranchID = b.BranchID
ORDER BY a.CashBalance DESC;

-- 28. Customer transaction history
SELECT 
    c.FullName,
    t.TransactionType,
    t.Amount,
    t.TransactionDate,
    COALESCE(atm.Location, 'Online') AS ATMLocation
FROM Transactions t
JOIN Accounts a ON t.AccountID = a.AccountID
JOIN Customers c ON a.CustomerID = c.CustomerID
LEFT JOIN ATMMachines atm ON t.ATMID = atm.ATMID
ORDER BY t.TransactionDate DESC;

-- 29. Branch performance report
SELECT 
    b.BranchName,
    COUNT(DISTINCT a.AccountID) AS AccountsCount,
    SUM(a.Balance) AS TotalDeposits,
    COUNT(t.TransactionID) AS TransactionCount
FROM Branches b
LEFT JOIN Accounts a ON b.BranchID = a.BranchID
LEFT JOIN Transactions t ON a.AccountID = t.AccountID
GROUP BY b.BranchName;

-- 30. Find customers eligible for premium services (balance > 500,000)
SELECT 
    c.FullName,
    c.Phone,
    c.Email,
    a.AccountType,
    a.Balance
FROM Customers c
JOIN Accounts a ON c.CustomerID = c.CustomerID
WHERE a.Balance > 500000;

-- 31. Monthly transaction summary for current year
SELECT 
    YEAR(TransactionDate) AS Year,
    MONTH(TransactionDate) AS Month,
    TransactionType,
    COUNT(*) AS TransactionCount,
    SUM(COALESCE(Amount, 0)) AS TotalAmount
FROM Transactions
WHERE YEAR(TransactionDate) = YEAR(CURRENT_DATE())
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate), TransactionType
ORDER BY Year DESC, Month DESC;

-- 32. Dormant accounts (no transactions in last 12 months)
SELECT 
    a.AccountID,
    c.FullName,
    a.Balance,
    a.LastTransactionDate
FROM Accounts a
JOIN Customers c ON a.CustomerID = c.CustomerID
WHERE a.LastTransactionDate < DATE_SUB(CURRENT_DATE(), INTERVAL 12 MONTH)
   OR a.LastTransactionDate IS NULL;


INSERT INTO Transactions (AccountID, ATMID, TransactionType, Amount, TransactionStatus, TransactionDate)
VALUES (1, 1, 'Withdrawal', 5000.00, 'Success', '2025-06-25 14:30:00');


SELECT AccountID, LastTransactionDate FROM Accounts WHERE AccountID = 1;

-- drop database ATMSystem;