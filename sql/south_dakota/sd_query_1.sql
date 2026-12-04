-- Query 1: City Locations
-- Purpose: Extract City locations for spatial distribution analysis

-- Requirements:
-- - Use places_a for point features
-- - Filter POIs where fclass = 'city'
-- - Return raw point geometries
-- - (Optional) Clip to a specific region if needed

-- Expected Output:
-- - geom

SELECT
    geom
FROM
    places
WHERE
    fclass = 'city';