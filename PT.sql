CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

-- sử dụng 2 index độc lập 
create index idx_drug_name on Pharmacy_Inventory(Drug_Name);
create index idx_expiry_date on Pharmacy_Inventory(Expiry_Date);

-- sử dung Composite Index
create index idx_drug_expiry on Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- phân tích kỹ thuật với explain 
explain select * from Pharmacy_Inventory
where Drug_Name = 'Paracetamol' AND Expiry_Date < '2026-12-31';

-- Thêm Full-text Index
ALTER TABLE Pharmacy_Inventory ADD FULLTEXT(Drug_Name);

-- Truy vấn tốc độ cao
SELECT * FROM Pharmacy_Inventory 
WHERE MATCH(Drug_Name) AGAINST('Paracetamol' IN NATURAL LANGUAGE MODE);