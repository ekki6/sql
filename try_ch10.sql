--ch 10 - you know the drill

/*


ALTER TABLE meat_poultry_egg_establishments
ADD COLUMN meat_processing boolean;

ALTER TABLE meat_poultry_egg_establishments
ADD COLUMN poultry_processing boolean;


UPDATE meat_poultry_egg_establishments
SET meat_processing = TRUE
WHERE activities ILIKE '%meat processing%';

UPDATE meat_poultry_egg_establishments
SET poultry_processing = TRUE
WHERE activities ILIKE '%poultry processing%';

SELECT count(*)
FROM meat_poultry_egg_establishments
WHERE (meat_processing = TRUE)
    AND (poultry_processing = TRUE);
*/

-- you can just 'count' a boolean and it counts the 
-- TRUE ones
SELECT count(meat_processing), count(poultry_processing)
FROM meat_poultry_egg_establishments;




