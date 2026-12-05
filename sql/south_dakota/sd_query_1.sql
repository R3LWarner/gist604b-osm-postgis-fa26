-- Query 1: Park Locations
-- Purpose: Extract park locations for spatial distribution analysis

-- Requirements:
-- - Use places_a for point features
-- - Filter POIs where fclass = 'park'
-- - Return raw point geometries
-- - (Optional) Clip to a specific region if needed

-- Expected Output:
-- - geom

SELECT
    geom
FROM
    pois
WHERE
    fclass = 'park';