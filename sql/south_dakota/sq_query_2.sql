-- Query 2: Large Bodies of Water Area by County
-- Purpose: Calculate the total area of large bodies of water in each county

-- Requirements:
-- - Use adminareas_a for counties (fclass = 'admin_level6')
-- - Use water_a for water (fclass = 'water')
-- - Use ST_Intersects to join water to counties
-- - Use ST_Intersection to clip water geometries to county boundaries
-- - Use ST_Area(geom::geography) for accurate measurements on WGS84
-- - Convert square meters to square kilometers (divide by 1,000,000)
-- - Group results by county name
-- - Include geom column for spatial visualization

-- Expected Output:
-- - county_name
-- - water_area_sq_km
-- - geom

SELECT
    aa.name AS county_name,
    SUM(ST_Area(ST_Intersection(w.geom, aa.geom)::geography)) / 1000000 AS water_area_sq_km,
    aa.geom
FROM
    adminareas_a AS aa
JOIN
    water_a AS w ON ST_Intersects(aa.geom, w.geom)
WHERE
    aa.fclass = 'admin_level6'
    AND w.fclass = 'water'
GROUP BY
    aa.name, aa.geom
ORDER BY
    water_area_sq_km DESC;