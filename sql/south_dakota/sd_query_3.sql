-- Query 4: River Density by County
-- Purpose: Calculate River density (km per sq km) in each county

-- Requirements:
-- - Use adminareas_a for counties (fclass = 'admin_level6')
-- - Use waterways for line features
-- - Use ST_Intersects to match waterways to counties
-- - Use ST_Intersection to clip waterway segments to county boundaries
-- - Use ST_Length(geom::geography) for accurate waterway lengths
-- - Convert meters to kilometers (divide by 1,000)
-- - Use ST_Area(geom::geography) for county area
-- - Convert square meters to square kilometers (divide by 1,000,000)
-- - Use a CTE to calculate intermediate metrics
-- - Calculate waterway density = total_river_length_km / county_area_sq_km
-- - Order results by river density (highest first)

-- Expected Output:
-- - county_name
-- - total_river_length_km
-- - county_area_sq_km
-- - river_density_km_per_sq_km
-- - geom

WITH county_metrics AS (
    SELECT
        aa.name AS county_name,
        SUM(ST_Length(ST_Intersection(w.geom, aa.geom)::geography)) / 1000 AS total_river_length_km,
        ST_Area(aa.geom::geography) / 1000000 AS county_area_sq_km,
        aa.geom
    FROM
        adminareas_a AS aa
    JOIN
        waterways AS w ON ST_Intersects(aa.geom, w.geom)
    WHERE
        aa.fclass = 'admin_level6'
    GROUP BY
        aa.name, aa.geom
)

SELECT
    county_name,
    total_river_length_km,
    county_area_sq_km,
    total_river_length_km / county_area_sq_km AS river_density_km_per_sq_km,
    geom
FROM
    county_metrics
ORDER BY
    river_density_km_per_sq_km DESC;