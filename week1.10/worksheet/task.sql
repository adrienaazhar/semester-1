-- W1
SELECT 
-- Display the information
    members.membership,
    COUNT (trips.trip_id),
    ROUND(SUM(trips.cost), 2) -- the total cost of those trips, rounded to 2 decimal places


-- Choose the table
FROM members 
JOIN trips -- connect the two table together
ON members.member_id=trips.member_id 
-- connects the members table and trips table by matching their member IDs.

GROUP BY members.membership

ORDER BY COUNT(trips.trip_id) DESC;
-- sorts the order from highest to lowest

-- W2
-- For every member who has taken more than 10 trips
-- Display their first and last name and number of trips

SELECT -- Choose from the members table
    members.first_name,
    members.last_name,
    COUNT (trips.trip_id) -- Count the trips for each person

FROM members

JOIN trips
-- Join the two table together
ON members.member_id = trips.member_id

-- Choose the members that have more than 10 trips
GROUP BY members.member_id,
    members.first_name,
    members.last_name
    HAVING COUNT(trips.trip_id) > 10

-- Sort the member using the alphabet A-Z
ORDER BY COUNT(trips.trip_id) DESC,
         members.last_name ASC

-- W3
--The longest trips
--For every trip longer than 60 minutes

SELECT -- Display the trip id, last name, started station and the durations
    trips.trip_id,
    members.last_name,
    stations.name,
    trips.duration_mins

FROM trips
-- Connect the two table (started station and the station id)
JOIN stations
ON trips.start_station = stations.station_id

-- connecting trips to members using member_id.
JOIN members
ON trips.member_id = members.member_id

-- Choose the trip more than 60 mins
WHERE trips.duration_mins > 60

-- Rearrange the order from highest to lowest
ORDER BY trips.duration_mins DESC;

-- W4

-- W5