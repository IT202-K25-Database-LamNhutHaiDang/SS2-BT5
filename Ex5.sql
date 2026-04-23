CREATE DATABASE bank;

USE bank;

-- =====================
-- USERS
-- =====================
CREATE TABLE users (
    userID INT PRIMARY KEY,
    fullName VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- =====================
-- WALLETS
-- =====================
CREATE TABLE wallets (
    walletID INT PRIMARY KEY,

    balance DECIMAL(18,4) NOT NULL DEFAULT 0,
    -- đổi price → balance (đúng bản chất số dư)

    userID INT NOT NULL UNIQUE,
    -- UNIQUE: mỗi user chỉ có 1 ví

    CHECK (balance >= 0),
    -- không cho âm tiền

    FOREIGN KEY (userID) REFERENCES users(userID)
);

-- =====================
-- TRANSACTIONS
-- =====================
CREATE TABLE transactions (
    transactionID INT PRIMARY KEY,

    walletID INT NOT NULL,
    -- bỏ UNIQUE để cho phép nhiều giao dịch

    amount DECIMAL(18,4) NOT NULL,
    -- số tiền giao dịch

    transactionType VARCHAR(20),
    -- TOPUP / WITHDRAW / PAYMENT

    createAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    transactionStatus VARCHAR(20) NOT NULL DEFAULT 'SUCCESS',

    CHECK (amount <> 0),
    -- không cho giao dịch 0 tiền

    FOREIGN KEY (walletID) REFERENCES wallets(walletID)
);