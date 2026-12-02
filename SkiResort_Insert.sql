/* ============================================================================
   Ski Resort Management Database
   Sample Data – Version 1.0.0.0
   ============================================================================ */

USE SkiResort;

-- -----------------------------------------------------
-- PassType (fixed pricing from requirements)
-- -----------------------------------------------------
INSERT INTO PassType (PassName, DurationDays, IsAdult, Price) VALUES
('Day Pass',        1, TRUE,  250.00),
('Day Pass',        1, FALSE, 150.00),
('Three Day Pass',  3, TRUE,  500.00),
('Three Day Pass',  3, FALSE, 300.00),
('Season Pass',     0, TRUE, 1000.00),
('Season Pass',     0, FALSE, 600.00);

-- -----------------------------------------------------
-- Activity (individual ticket activities)
-- -----------------------------------------------------
INSERT INTO Activity (ActivityName, AdultPrice, MinorPrice) VALUES
('Ice Skating Rink',          25.00, 15.00),
('Snow-Tubing Park',          25.00, 15.00),
('Snow-Mobile Trails',        25.00, 15.00),
('Backwoods Snow-Shoe Trails',25.00, 15.00),
('Groomed Cross-Country Trails', 25.00, 15.00);

-- -----------------------------------------------------
-- RentalItem
-- -----------------------------------------------------
INSERT INTO RentalItem (ItemName, DailyRate, QuantityOnHand) VALUES
('Skis',              45.00, 80),
('Ski Boots',         25.00, 80),
('Ski Poles',         10.00, 100),
('Snowboard',         45.00, 60),
('Snowboard Boots',   25.00, 60),
('Cross Country Skis',35.00, 40),
('Snowshoes',         20.00, 50),
('Ice Skates',        15.00, 40),
('Snow Mobile',      150.00, 15);

-- -----------------------------------------------------
-- Customer
-- -----------------------------------------------------
INSERT INTO Customer (FirstName, LastName, DateOfBirth, Email, Phone) VALUES
('James',    'Carter',   '1985-03-12', 'james.carter@email.com',   '555-0101'),
('Sarah',    'Carter',   '1987-07-22', 'sarah.carter@email.com',   '555-0102'),
('Liam',     'Carter',   '2014-11-05', NULL,                       '555-0101'),
('Emma',     'Carter',   '2016-04-18', NULL,                       '555-0101'),
('Michael',  'Brooks',   '1990-01-30', 'mbrooks@email.com',        '555-0201'),
('Olivia',   'Brooks',   '1992-09-14', 'obrooks@email.com',        '555-0202'),
('Noah',     'Brooks',   '2015-06-21', NULL,                       '555-0201'),
('Ava',      'Martinez', '2001-12-03', 'ava.m@email.com',          '555-0301'),
('William',  'Thompson', '1978-05-19', 'wthompson@email.com',      '555-0401'),
('Sophia',   'Thompson', '1980-08-08', 'sthompson@email.com',      '555-0402'),
('Lucas',    'Thompson', '2012-02-27', NULL,                       '555-0401'),
('Isabella', 'Nguyen',   '1995-10-11', 'isabella.n@email.com',     '555-0501'),
('Mason',    'Patel',    '1988-04-02', 'mason.patel@email.com',    '555-0601'),
('Mia',      'Patel',    '2013-09-30', NULL,                       '555-0601'),
('Ethan',    'Wright',   '2003-07-15', 'ethan.w@email.com',        '555-0701');

-- -----------------------------------------------------
-- Waiver
-- Adults sign for themselves; minors have a guardian.
-- -----------------------------------------------------
INSERT INTO Waiver (CustomerId, GuardianCustomerId, SignedDate, SignatureName) VALUES
(1,  NULL, '2026-11-20', 'James Carter'),
(2,  NULL, '2026-11-20', 'Sarah Carter'),
(3,  1,    '2026-11-20', 'James Carter'),          -- Liam (minor) signed by James
(4,  2,    '2026-11-20', 'Sarah Carter'),          -- Emma (minor) signed by Sarah
(5,  NULL, '2026-11-21', 'Michael Brooks'),
(6,  NULL, '2026-11-21', 'Olivia Brooks'),
(7,  5,    '2026-11-21', 'Michael Brooks'),        -- Noah (minor)
(8,  NULL, '2026-11-22', 'Ava Martinez'),
(9,  NULL, '2026-11-22', 'William Thompson'),
(10, NULL, '2026-11-22', 'Sophia Thompson'),
(11, 9,    '2026-11-22', 'William Thompson'),      -- Lucas (minor)
(12, NULL, '2026-11-23', 'Isabella Nguyen'),
(13, NULL, '2026-11-23', 'Mason Patel'),
(14, 13,   '2026-11-23', 'Mason Patel'),           -- Mia (minor)
(15, NULL, '2026-11-24', 'Ethan Wright');

-- -----------------------------------------------------
-- Pass
-- -----------------------------------------------------
INSERT INTO Pass (CustomerId, PassTypeId, PurchaseDate, StartDate, EndDate) VALUES
-- James (adult) – Season
(1, 5, '2026-11-20', '2026-11-20', '2027-04-15'),
-- Sarah (adult) – Season
(2, 5, '2026-11-20', '2026-11-20', '2027-04-15'),
-- Liam (minor) – Season
(3, 6, '2026-11-20', '2026-11-20', '2027-04-15'),
-- Emma (minor) – Three Day
(4, 4, '2026-11-20', '2026-11-25', '2026-11-27'),
-- Michael (adult) – Day
(5, 1, '2026-11-21', '2026-11-25', '2026-11-25'),
-- Olivia (adult) – Three Day
(6, 3, '2026-11-21', '2026-11-25', '2026-11-27'),
-- Noah (minor) – Day
(7, 2, '2026-11-21', '2026-11-25', '2026-11-25'),
-- Ava (adult) – Season
(8, 5, '2026-11-22', '2026-11-22', '2027-04-15'),
-- William (adult) – Three Day
(9, 3, '2026-11-22', '2026-12-01', '2026-12-03'),
-- Lucas (minor) – Three Day
(11, 4, '2026-11-22', '2026-12-01', '2026-12-03'),
-- Isabella (adult) – Day
(12, 1, '2026-11-23', '2026-11-28', '2026-11-28'),
-- Ethan (adult) – Season
(15, 5, '2026-11-24', '2026-11-24', '2027-04-15');

-- -----------------------------------------------------
-- Ticket (individual activity tickets)
-- -----------------------------------------------------
INSERT INTO Ticket (CustomerId, ActivityId, PurchaseDate, PricePaid) VALUES
(5,  1, '2026-11-25', 25.00),   -- Michael – Ice Skating
(6,  2, '2026-11-25', 25.00),   -- Olivia – Snow-Tubing
(7,  2, '2026-11-25', 15.00),   -- Noah – Snow-Tubing (minor)
(9,  3, '2026-12-01', 25.00),   -- William – Snow-Mobile
(11, 4, '2026-12-01', 15.00),   -- Lucas – Snow-Shoe (minor)
(12, 1, '2026-11-28', 25.00),   -- Isabella – Ice Skating
(12, 5, '2026-11-28', 25.00),   -- Isabella – Cross-Country
(8,  3, '2026-11-26', 25.00);   -- Ava – Snow-Mobile

-- -----------------------------------------------------
-- Rental
-- -----------------------------------------------------
INSERT INTO Rental (CustomerId, RentalDate, ReturnDate) VALUES
(1,  '2026-11-25', '2026-11-25'),
(3,  '2026-11-25', '2026-11-25'),
(5,  '2026-11-25', NULL),
(6,  '2026-11-25', '2026-11-27'),
(9,  '2026-12-01', NULL),
(12, '2026-11-28', '2026-11-28');

-- -----------------------------------------------------
-- RentalDetail
-- -----------------------------------------------------
INSERT INTO RentalDetail (RentalId, RentalItemId, Quantity, RateCharged) VALUES
(1, 1, 1, 45.00),   -- James – Skis
(1, 2, 1, 25.00),   -- James – Ski Boots
(1, 3, 1, 10.00),   -- James – Ski Poles
(2, 4, 1, 45.00),   -- Liam – Snowboard
(2, 5, 1, 25.00),   -- Liam – Snowboard Boots
(3, 1, 1, 45.00),   -- Michael – Skis
(3, 2, 1, 25.00),   -- Michael – Ski Boots
(4, 6, 2, 35.00),   -- Olivia – Cross Country Skis (2)
(5, 9, 1, 150.00),  -- William – Snow Mobile
(6, 8, 1, 15.00);   -- Isabella – Ice Skates

-- -----------------------------------------------------
-- Trail
-- -----------------------------------------------------
INSERT INTO Trail (TrailName, TrailType, Difficulty, LengthMiles, MaxElevationFeet, IsOpen) VALUES
('Bunny Slope',           'Ski/Snowboard', 'Easy',         0.40, 4200, TRUE),
('Meadow Run',            'Ski/Snowboard', 'Easy',         1.20, 4500, TRUE),
('Pine Ridge',            'Ski/Snowboard', 'Intermediate', 2.10, 5100, TRUE),
('Eagle Crest',           'Ski/Snowboard', 'Intermediate', 2.80, 5600, TRUE),
('Black Diamond Drop',    'Ski/Snowboard', 'Expert',       1.50, 6200, TRUE),
('Avalanche Alley',       'Ski/Snowboard', 'Expert',       2.30, 6800, FALSE),
('Lakeside Loop',         'Cross-Country', 'Easy',         3.00, 4300, TRUE),
('Forest Connector',      'Cross-Country', 'Intermediate', 5.50, 4800, TRUE),
('Summit Trek',           'Cross-Country', 'Expert',       8.00, 5900, TRUE),
('Willow Path',           'Snowshoe',      'Easy',         1.80, 4100, TRUE),
('Ridge Walk',            'Snowshoe',      'Intermediate', 3.20, 5200, TRUE),
('Backcountry Traverse',  'Snowshoe',      'Expert',       6.00, 6100, FALSE);
