-- =========================================
-- TẠO DATABASE
-- =========================================
DROP DATABASE IF EXISTS hospital_multibranch_db;

CREATE DATABASE hospital_multibranch_db;
USE hospital_multibranch_db;

-- =========================================
-- CHI NHÁNH MIỀN BẮC
-- =========================================
CREATE TABLE Records_North(
	record_id INT,
    patient_name VARCHAR(100),
    diagnosis VARCHAR(255),
    record_date DATE
);

-- =========================================
-- CHI NHÁNH MIỀN NAM
-- =========================================
CREATE TABLE Records_South(
	record_id INT,
    patient_name VARCHAR(100),
    diagnosis VARCHAR(255),
    record_date DATE
);

-- =========================================
-- DỮ LIỆU MẪU MIỀN BẮC
-- =========================================
INSERT INTO Records_North
VALUES
(1, 'Nguyen Van A', 'Flu', '2025-05-01'),
(2, 'Tran Thi B', 'Diabetes', '2025-05-03'),
(3, 'Le Van C', 'Covid-19', '2025-05-05');

-- =========================================
-- DỮ LIỆU MẪU MIỀN NAM
-- =========================================
INSERT INTO Records_South
VALUES
(3, 'Le Van C', 'Covid-19', '2025-05-05'),
(4, 'Pham Thi D', 'Heart Disease', '2025-05-07'),
(5, 'Hoang Van E', 'Asthma', '2025-05-10');

-- =========================================
-- TẠO VIEW TOÀN QUỐC
-- =========================================
CREATE VIEW National_Record_View AS

SELECT
	record_id,
    patient_name,
    diagnosis,
    record_date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT
	record_id,
    patient_name,
    diagnosis,
    record_date,
    'South' AS Branch_Name
FROM Records_South;

-- =========================================
-- XEM DỮ LIỆU VIEW
-- =========================================
SELECT *
FROM National_Record_View;