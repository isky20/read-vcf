-- Table 1: samples
CREATE TABLE samples (
    sample_id  TEXT PRIMARY KEY,
    project    TEXT NOT NULL,
    condition  TEXT,
    batch      TEXT
);

-- Table 2: runs
CREATE TABLE runs (
    run_id     SERIAL PRIMARY KEY,
    sample_id  TEXT NOT NULL REFERENCES samples(sample_id),
    status     TEXT
);

-- Table 3: qc_metrics
CREATE TABLE qc_metrics (
    run_id           INT PRIMARY KEY REFERENCES runs(run_id),
    total_reads      BIGINT,
    unique_map_rate  NUMERIC(5,2)
);

-- Add data t1
INSERT INTO samples VALUES
    ('S1', 'ProjectA', 'case',    'B1'),
    ('S2', 'ProjectA', 'control', 'B1'),
    ('S3', 'ProjectA', 'case',    'B2');
-- Add data t2

INSERT INTO runs (sample_id, status) VALUES
    ('S1', 'passed'),
    ('S2', 'passed'),
    ('S3', 'flagged');


-- Add data t3

INSERT INTO qc_metrics (run_id, total_reads, unique_map_rate)
SELECT r.run_id, v.total_reads, v.unique_map_rate
FROM (VALUES
        ('S1', 31000000, 91.20),
        ('S2', 29500000, 89.80),
        ('S3', 30200000, 45.00)
     ) AS v(sample_id, total_reads, unique_map_rate)
JOIN runs r ON r.sample_id = v.sample_id;

-- Show the three tables
SELECT * FROM samples;
SELECT * FROM runs;
SELECT * FROM qc_metrics;

SELECT s.sample_id, q.unique_map_rate
FROM samples s
JOIN runs r       ON r.sample_id = s.sample_id
JOIN qc_metrics q ON q.run_id = r.run_id
WHERE q.unique_map_rate < 70;
