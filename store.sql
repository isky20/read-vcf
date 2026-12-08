sqlite3 samples.db
  
CREATE TABLE samples (
    sample_id        TEXT PRIMARY KEY,
    condition        TEXT,
    unique_map_rate  REAL
);

INSERT INTO samples VALUES ('S1', 'case',    91.2);
INSERT INTO samples VALUES ('S2', 'control', 89.8);
INSERT INTO samples VALUES ('S3', 'case',    45.0);

SELECT * FROM samples;

SELECT sample_id, unique_map_rate
FROM samples
WHERE unique_map_rate < 70;
