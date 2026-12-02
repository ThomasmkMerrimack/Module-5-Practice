/* ============================================================================
   Ski Resort Management Database
   Version 1.0.0.0
   ============================================================================ */

DROP DATABASE IF EXISTS SkiResort;
CREATE DATABASE SkiResort;
USE SkiResort;

-- -----------------------------------------------------
-- Customer
-- -----------------------------------------------------
CREATE TABLE Customer (
    CustomerId      INT NOT NULL AUTO_INCREMENT,
    FirstName       VARCHAR(50) NOT NULL,
    LastName        VARCHAR(50) NOT NULL,
    DateOfBirth     DATE NOT NULL,
    Email           VARCHAR(100),
    Phone           VARCHAR(20),
    PRIMARY KEY (CustomerId)
);

-- -----------------------------------------------------
-- Waiver
-- A customer must have a signed waiver.
-- If the customer is a minor, GuardianCustomerId is required.
-- -----------------------------------------------------
CREATE TABLE Waiver (
    WaiverId            INT NOT NULL AUTO_INCREMENT,
    CustomerId          INT NOT NULL,
    GuardianCustomerId  INT NULL,
    SignedDate          DATE NOT NULL,
    SignatureName       VARCHAR(100) NOT NULL,
    PRIMARY KEY (WaiverId),
    CONSTRAINT fk_waiver_customer
        FOREIGN KEY (CustomerId) REFERENCES Customer (CustomerId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_waiver_guardian
        FOREIGN KEY (GuardianCustomerId) REFERENCES Customer (CustomerId)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- -----------------------------------------------------
-- PassType
-- Defines the available all-inclusive pass options and prices.
-- -----------------------------------------------------
CREATE TABLE PassType (
    PassTypeId      INT NOT NULL AUTO_INCREMENT,
    PassName        VARCHAR(50) NOT NULL,          -- e.g. 'Day Pass', 'Three Day Pass', 'Season Pass'
    DurationDays    INT NOT NULL,                  -- 1, 3, or 0 for season
    IsAdult         BOOLEAN NOT NULL,              -- TRUE = 18+, FALSE = minor
    Price           DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (PassTypeId)
);

-- -----------------------------------------------------
-- Pass
-- A purchased all-inclusive pass.
-- -----------------------------------------------------
CREATE TABLE Pass (
    PassId          INT NOT NULL AUTO_INCREMENT,
    CustomerId      INT NOT NULL,
    PassTypeId      INT NOT NULL,
    PurchaseDate    DATE NOT NULL,
    StartDate       DATE NOT NULL,
    EndDate         DATE NOT NULL,
    PRIMARY KEY (PassId),
    CONSTRAINT fk_pass_customer
        FOREIGN KEY (CustomerId) REFERENCES Customer (CustomerId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_pass_type
        FOREIGN KEY (PassTypeId) REFERENCES PassType (PassTypeId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- -----------------------------------------------------
-- Activity
-- Activities that can be purchased with individual tickets.
-- -----------------------------------------------------
CREATE TABLE Activity (
    ActivityId      INT NOT NULL AUTO_INCREMENT,
    ActivityName    VARCHAR(100) NOT NULL,
    AdultPrice      DECIMAL(6,2) NOT NULL,
    MinorPrice      DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (ActivityId)
);

-- -----------------------------------------------------
-- Ticket
-- Individual activity ticket purchase.
-- -----------------------------------------------------
CREATE TABLE Ticket (
    TicketId        INT NOT NULL AUTO_INCREMENT,
    CustomerId      INT NOT NULL,
    ActivityId      INT NOT NULL,
    PurchaseDate    DATE NOT NULL,
    PricePaid       DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (TicketId),
    CONSTRAINT fk_ticket_customer
        FOREIGN KEY (CustomerId) REFERENCES Customer (CustomerId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ticket_activity
        FOREIGN KEY (ActivityId) REFERENCES Activity (ActivityId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- -----------------------------------------------------
-- RentalItem
-- Equipment available in the rental shop.
-- -----------------------------------------------------
CREATE TABLE RentalItem (
    RentalItemId    INT NOT NULL AUTO_INCREMENT,
    ItemName        VARCHAR(50) NOT NULL,
    DailyRate       DECIMAL(6,2) NOT NULL,
    QuantityOnHand  INT NOT NULL DEFAULT 0,
    PRIMARY KEY (RentalItemId)
);

-- -----------------------------------------------------
-- Rental
-- A rental transaction (one or more items for a customer).
-- -----------------------------------------------------
CREATE TABLE Rental (
    RentalId        INT NOT NULL AUTO_INCREMENT,
    CustomerId      INT NOT NULL,
    RentalDate      DATE NOT NULL,
    ReturnDate      DATE NULL,
    PRIMARY KEY (RentalId),
    CONSTRAINT fk_rental_customer
        FOREIGN KEY (CustomerId) REFERENCES Customer (CustomerId)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- -----------------------------------------------------
-- RentalDetail
-- Line items for a rental.
-- -----------------------------------------------------
CREATE TABLE RentalDetail (
    RentalId        INT NOT NULL,
    RentalItemId    INT NOT NULL,
    Quantity        INT NOT NULL DEFAULT 1,
    RateCharged     DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (RentalId, RentalItemId),
    CONSTRAINT fk_rd_rental
        FOREIGN KEY (RentalId) REFERENCES Rental (RentalId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_rd_item
        FOREIGN KEY (RentalItemId) REFERENCES RentalItem (RentalItemId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- -----------------------------------------------------
-- Trail
-- Ski, snowboard, cross-country, and snowshoe trails.
-- -----------------------------------------------------
CREATE TABLE Trail (
    TrailId             INT NOT NULL AUTO_INCREMENT,
    TrailName           VARCHAR(100) NOT NULL,
    TrailType           ENUM('Ski/Snowboard', 'Cross-Country', 'Snowshoe') NOT NULL,
    Difficulty          ENUM('Easy', 'Intermediate', 'Expert') NOT NULL,
    LengthMiles         DECIMAL(5,2) NOT NULL,
    MaxElevationFeet    INT NOT NULL,
    IsOpen              BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (TrailId)
);
