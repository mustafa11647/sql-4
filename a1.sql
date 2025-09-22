CREATE TABLE IF NOT EXISTS NOBEL_WIN (
    YEAR INTEGER,
    SUBJECT TEXT,
    WINNER TEXT,
    COUNTRY TEXT,
    CATEGORY TEXT
);

-- Insert sample data into the NOBEL_WIN table
INSERT INTO NOBEL_WIN (YEAR, SUBJECT, WINNER, COUNTRY, CATEGORY) VALUES
(1970, 'Physics', 'HANNES ALFVEN', 'SWEDEN', 'SCIENTIST'),
(1970, 'Physics', 'LOUIS NEEL', 'FRANCE', 'SCIENTIST'),
(1971, 'Physics', 'PAUL', 'FRANCE', 'SCIENTIST'),
(1971, 'Chemistry', 'HAMILTON', 'SWEDEN', 'LINGUIST'),
(1972, 'Literature', 'BERNARD KELSON', 'GERMANY', 'ECONOMIST'),
(1972, 'Economics', 'JOSEPH', 'RUSSIA', 'ECONOMIST'),
(1973, 'Biology', 'PHILIPS', 'USA', 'PRIME MINISTER'),
(1980, 'Biology', 'MARTIN', 'USA', 'PRESIDENT'),
(1981, 'Physiology', 'HANNAH', 'HUNGARY', 'SCIENTIST'),
(1975, 'Physics', 'PETER', 'CHILE', 'SCIENTIST');

-- Select all records from the NOBEL_WIN table where the subject does not start with 'P'
SELECT *
FROM NOBEL_WIN
WHERE SUBJECT NOT LIKE 'P%';
