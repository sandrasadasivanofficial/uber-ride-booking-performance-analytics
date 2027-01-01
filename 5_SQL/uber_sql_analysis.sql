
-- Create database
CREATE DATABASE uber;
USE uber;


-- 1. DATASET OVERVIEW
------------------------

-- Display the first 10 bookings
SELECT *
FROM uber
LIMIT 10;

-- Display table columns and data types
DESCRIBE uber;

-- Find the total number of rows
SELECT COUNT(*) AS total_rows
FROM uber;

-- Find the total number of bookings
SELECT COUNT(*) AS total_bookings
FROM uber;


-- Display all booking statuses
SELECT DISTINCT `Booking Status`
FROM uber;

-- Display all vehicle types
SELECT DISTINCT `Vehicle Type`
FROM uber;

-- Display all payment methods
SELECT DISTINCT `Payment Method`
FROM uber;

-- Find the earliest and latest booking dates
SELECT MIN(`Date`) AS earliest_date,
       MAX(`Date`) AS latest_date
FROM uber;

-- Count missing values in important columns
SELECT
    SUM(`Booking ID` IS NULL) AS missing_booking_ids,
    SUM(`Customer ID` IS NULL) AS missing_customer_ids,
    SUM(`Booking Value` IS NULL) AS missing_booking_values,
    SUM(`Ride Distance` IS NULL) AS missing_ride_distances,
    SUM(`Driver Ratings` IS NULL) AS missing_driver_ratings,
    SUM(`Customer Rating` IS NULL) AS missing_customer_ratings,
    SUM(`Payment Method` IS NULL) AS missing_payment_methods
FROM uber;


-- 2. BOOKING PERFORMANCE ANALYSIS
------------------------------------

-- Find the number of bookings for each booking status
SELECT `Booking Status`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Booking Status`
ORDER BY booking_count DESC;

-- Find the number of bookings for each vehicle type
SELECT `Vehicle Type`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Vehicle Type`
ORDER BY booking_count DESC;

-- Find the number of bookings for each payment method
SELECT `Payment Method`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Payment Method`
ORDER BY booking_count DESC;

-- Find vehicle types with more than 1000 bookings
SELECT `Vehicle Type`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Vehicle Type`
HAVING COUNT(*) > 1000
ORDER BY booking_count DESC;

-- Compare booking statuses across vehicle types
SELECT `Vehicle Type`,
       `Booking Status`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Vehicle Type`, `Booking Status`
ORDER BY `Vehicle Type`, booking_count DESC;


-- 3. BOOKING VALUE AND RIDE DISTANCE ANALYSIS
------------------------------------------------

-- Find the total booking value
SELECT SUM(`Booking Value`) AS total_booking_value
FROM uber;

-- Find the average booking value
SELECT AVG(`Booking Value`) AS average_booking_value
FROM uber;

-- Find the highest and lowest booking values
SELECT MAX(`Booking Value`) AS highest_booking_value,
       MIN(`Booking Value`) AS lowest_booking_value
FROM uber;

-- Find the total and average ride distance
SELECT SUM(`Ride Distance`) AS total_ride_distance,
       AVG(`Ride Distance`) AS average_ride_distance
FROM uber;

-- Find bookings with a value greater than 1000
SELECT `Booking ID`, `Booking Value`
FROM uber
WHERE `Booking Value` > 1000;

-- Find bookings with a value between 500 and 2000
SELECT `Booking ID`, `Booking Value`
FROM uber
WHERE `Booking Value` BETWEEN 500 AND 2000;

-- Find bookings with a ride distance greater than 10
SELECT `Booking ID`, `Ride Distance`
FROM uber
WHERE `Ride Distance` > 10;

-- Find the 10 bookings with the highest booking values
SELECT `Booking ID`, `Vehicle Type`, `Booking Value`
FROM uber
WHERE `Booking Value` IS NOT NULL
ORDER BY `Booking Value` DESC
LIMIT 10;

-- Find the 10 longest rides
SELECT `Booking ID`,
       `Pickup Location`,
       `Drop Location`,
       `Ride Distance`
FROM uber
WHERE `Ride Distance` IS NOT NULL
ORDER BY `Ride Distance` DESC
LIMIT 10;

-- Find bookings with a value above the overall average
SELECT `Booking ID`, `Booking Value`
FROM uber
WHERE `Booking Value` > (
    SELECT AVG(`Booking Value`)
    FROM uber
);

-- Find rides longer than the average ride distance
SELECT `Booking ID`, `Ride Distance`
FROM uber
WHERE `Ride Distance` > (
    SELECT AVG(`Ride Distance`)
    FROM uber
);

-- Find bookings with the highest booking value
SELECT `Booking ID`, `Booking Value`
FROM uber
WHERE `Booking Value` = (
    SELECT MAX(`Booking Value`)
    FROM uber
);

-- Compare average and total booking value by vehicle type
SELECT `Vehicle Type`,
       AVG(`Booking Value`) AS average_booking_value,
       SUM(`Booking Value`) AS total_booking_value
FROM uber
GROUP BY `Vehicle Type`
ORDER BY total_booking_value DESC;

-- Find average ride distance by vehicle type
SELECT `Vehicle Type`,
       AVG(`Ride Distance`) AS average_ride_distance
FROM uber
GROUP BY `Vehicle Type`
ORDER BY average_ride_distance DESC;

-- Find average booking value by payment method
SELECT `Payment Method`,
       AVG(`Booking Value`) AS average_booking_value
FROM uber
GROUP BY `Payment Method`
ORDER BY average_booking_value DESC;

-- Find total booking value by payment method
SELECT `Payment Method`,
       SUM(`Booking Value`) AS total_booking_value
FROM uber
GROUP BY `Payment Method`
ORDER BY total_booking_value DESC;


-- 4. CUSTOMER AND DRIVER RATINGS ANALYSIS
---------------------------------------------

-- Find the average driver and customer ratings
SELECT AVG(`Driver Ratings`) AS average_driver_rating,
       AVG(`Customer Rating`) AS average_customer_rating
FROM uber;

-- Find bookings with driver ratings below 4
SELECT `Booking ID`, `Driver Ratings`
FROM uber
WHERE `Driver Ratings` < 4;

-- Find bookings with customer ratings below 4
SELECT `Booking ID`, `Customer Rating`
FROM uber
WHERE `Customer Rating` < 4;

-- Compare average ratings by vehicle type
SELECT `Vehicle Type`,
       AVG(`Driver Ratings`) AS average_driver_rating,
       AVG(`Customer Rating`) AS average_customer_rating
FROM uber
GROUP BY `Vehicle Type`
ORDER BY average_driver_rating DESC;

-- Find customers who made more than one booking
SELECT `Customer ID`,
       COUNT(*) AS total_bookings
FROM uber
WHERE `Customer ID` IS NOT NULL
GROUP BY `Customer ID`
HAVING COUNT(*) > 1
ORDER BY total_bookings DESC;

-- Count customers who made more than one booking
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT `Customer ID`
    FROM uber
    WHERE `Customer ID` IS NOT NULL
    GROUP BY `Customer ID`
    HAVING COUNT(*) > 1
) AS customer_bookings;


-- 5. CANCELLATION AND INCOMPLETE RIDE ANALYSIS
-------------------------------------------------

-- Count customer cancellations, driver cancellations and incomplete rides
SELECT
    SUM(`Cancelled Rides by Customer`) AS customer_cancellations,
    SUM(`Cancelled Rides by Driver`) AS driver_cancellations,
    SUM(`Incomplete Rides`) AS incomplete_rides
FROM uber;

-- Find the number of customer cancellations
SELECT COUNT(*) AS customer_cancelled_bookings
FROM uber
WHERE `Cancelled Rides by Customer` > 0;

-- Find the number of driver cancellations
SELECT COUNT(*) AS driver_cancelled_bookings
FROM uber
WHERE `Cancelled Rides by Driver` > 0;

-- Find the number of incomplete rides
SELECT COUNT(*) AS incomplete_bookings
FROM uber
WHERE `Incomplete Rides` > 0;

-- Compare cancellations across vehicle types
SELECT `Vehicle Type`,
       SUM(`Cancelled Rides by Customer`) AS customer_cancellations,
       SUM(`Cancelled Rides by Driver`) AS driver_cancellations,
       SUM(`Incomplete Rides`) AS incomplete_rides
FROM uber
GROUP BY `Vehicle Type`
ORDER BY driver_cancellations DESC;

-- Compare cancellations across booking statuses
SELECT `Booking Status`,
       COUNT(*) AS booking_count,
       SUM(`Cancelled Rides by Customer`) AS customer_cancellations,
       SUM(`Cancelled Rides by Driver`) AS driver_cancellations
FROM uber
GROUP BY `Booking Status`
ORDER BY booking_count DESC;


-- 6. PICKUP, DROP LOCATION AND ROUTE ANALYSIS
-------------------------------------------------

-- Find the number of bookings for each pickup location
SELECT `Pickup Location`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Pickup Location`
ORDER BY booking_count DESC;

-- Find the number of bookings for each drop location
SELECT `Drop Location`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Drop Location`
ORDER BY booking_count DESC;


-- Find routes with the highest average booking value
SELECT `Pickup Location`,
       `Drop Location`,
       COUNT(*) AS route_bookings,
       AVG(`Booking Value`) AS average_booking_value
FROM uber
WHERE `Pickup Location` IS NOT NULL
  AND `Drop Location` IS NOT NULL
GROUP BY `Pickup Location`, `Drop Location`
HAVING COUNT(*) >= 10
ORDER BY average_booking_value DESC
LIMIT 10;

-- Find average ride distance by pickup location
SELECT `Pickup Location`,
       AVG(`Ride Distance`) AS average_ride_distance
FROM uber
GROUP BY `Pickup Location`
ORDER BY average_ride_distance DESC;


-- 7. DATE AND TIME ANALYSIS
------------------------------

-- Find daily booking counts
SELECT `Date`,
       COUNT(*) AS booking_count
FROM uber
GROUP BY `Date`
ORDER BY `Date`;

-- Find monthly booking counts
SELECT YEAR(`Date`) AS booking_year,
       MONTH(`Date`) AS booking_month,
       COUNT(*) AS booking_count
FROM uber
GROUP BY YEAR(`Date`), MONTH(`Date`)
ORDER BY booking_year, booking_month;

-- Find monthly total booking value
SELECT YEAR(`Date`) AS booking_year,
       MONTH(`Date`) AS booking_month,
       SUM(`Booking Value`) AS total_booking_value
FROM uber
GROUP BY YEAR(`Date`), MONTH(`Date`)
ORDER BY booking_year, booking_month;

-- Find booking counts by hour
SELECT HOUR(`Time`) AS booking_hour,
       COUNT(*) AS booking_count
FROM uber
WHERE `Time` IS NOT NULL
GROUP BY HOUR(`Time`)
ORDER BY booking_hour;

-- Find the busiest day of the week
SELECT DAYNAME(`Date`) AS booking_day,
       COUNT(*) AS booking_count
FROM uber
WHERE `Date` IS NOT NULL
GROUP BY DAYNAME(`Date`)
ORDER BY booking_count DESC;

-- Compare average booking value by day of the week
SELECT DAYNAME(`Date`) AS booking_day,
       AVG(`Booking Value`) AS average_booking_value
FROM uber
WHERE `Date` IS NOT NULL
GROUP BY DAYNAME(`Date`)
ORDER BY average_booking_value DESC;

-- Find the busiest booking hour
SELECT HOUR(`Time`) AS booking_hour,
       COUNT(*) AS booking_count
FROM uber
WHERE `Time` IS NOT NULL
GROUP BY HOUR(`Time`)
ORDER BY booking_count DESC
LIMIT 1;


-- 8. VEHICLE AND CUSTOMER ARRIVAL TIME ANALYSIS
--------------------------------------------------

-- Find average vehicle and customer arrival times
SELECT AVG(`Avg VTAT`) AS average_vtat,
       AVG(`Avg CTAT`) AS average_ctat
FROM uber;

-- Compare average arrival times by vehicle type
SELECT `Vehicle Type`,
       AVG(`Avg VTAT`) AS average_vtat,
       AVG(`Avg CTAT`) AS average_ctat
FROM uber
GROUP BY `Vehicle Type`
ORDER BY average_vtat;

-- Find bookings with vehicle arrival time greater than 10
SELECT `Booking ID`, `Avg VTAT`
FROM uber
WHERE `Avg VTAT` > 10;

-- Find bookings with customer arrival time greater than 10
SELECT `Booking ID`, `Avg CTAT`
FROM uber
WHERE `Avg CTAT` > 10;


-- 9. RANKING VEHICLE TYPES
-------------------------------

-- Rank vehicle types by number of bookings
SELECT `Vehicle Type`,
       COUNT(*) AS booking_count,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS vehicle_booking_rank
FROM uber
GROUP BY `Vehicle Type`;


-- 10. STRING FUNCTIONS
-------------------------

-- Display booking IDs in uppercase
SELECT UPPER(`Booking ID`) AS booking_id
FROM uber
LIMIT 10;

-- Display vehicle types in lowercase
SELECT LOWER(`Vehicle Type`) AS vehicle_type
FROM uber
LIMIT 10;

-- Find the length of booking IDs
SELECT `Booking ID`,
       LENGTH(`Booking ID`) AS booking_id_length
FROM uber
LIMIT 10;

-- Combine pickup and drop locations into a route
SELECT `Booking ID`,
       CONCAT(`Pickup Location`, ' - ', `Drop Location`) AS ride_route
FROM uber
LIMIT 10;


-- 11. CREATE OR UPDATE VIEWS
-------------------------------

-- Create or update a view containing booking details
CREATE  VIEW booking_details AS
SELECT `Booking ID`,
       `Date`,
       `Time`,
       `Booking Status`,
       `Customer ID`,
       `Vehicle Type`,
       `Pickup Location`,
       `Drop Location`,
       `Booking Value`,
       `Ride Distance`,
       `Payment Method`
FROM uber;

-- Display booking details from the view
SELECT *
FROM booking_details
LIMIT 100;

-- Create or update a view containing cancelled bookings
CREATE OR REPLACE VIEW cancelled_bookings AS
SELECT `Booking ID`,
       `Date`,
       `Booking Status`,
       `Vehicle Type`,
       `Pickup Location`,
       `Drop Location`
FROM uber
WHERE LOWER(`Booking Status`) LIKE '%cancel%';

-- Display cancelled bookings from the view
SELECT *
FROM cancelled_bookings
LIMIT 100;
