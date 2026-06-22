-- Create and select clinical database
CREATE DATABASE IF NOT EXISTS clinical_genomics;
USE clinical_genomics;


-- Drop table if it exists to cleanly reload data via automated scripts
DROP TABLE IF EXISTS patient_variants;
