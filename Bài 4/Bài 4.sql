use session10;

CREATE TABLE Pharmacy_Inventory(
	Inventory_ID INT auto_increment primary key,
    Drug_Name Varchar(255),
    Batch_Number varchar(50),
    Expiry_Date DATE,
    Quantity INT
);

-- Dữ liệu mẫu để thử
INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES 
('Paracetamol 500mg', 'BATCH-2024-001', '2025-12-31', 1200),
('Amoxicillin 250mg', 'BATCH-2024-002', '2024-11-15', 800),
('Ibuprofen 400mg', 'BATCH-2024-003', '2026-06-20', 1500),
('Vitamin C 1000mg', 'BATCH-2024-004', '2025-01-10', 3000),
('Insulin Glargine', 'BATCH-2024-005', '2024-09-05', 150),
('Aspirin 81mg', 'BATCH-2024-006', '2025-08-12', 2000),
('Metformin 500mg', 'BATCH-2024-007', '2026-03-01', 5000),
('Ceftriaxone 1g', 'BATCH-2024-008', '2024-10-30', 250),
('Amoxicillin 250mg', 'BATCH-2024-009', '2025-05-15', 600), 
('Paracetamol 500mg', 'BATCH-2024-010', '2024-08-20', 400);

-- đơn lẻ
CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

-- kết hợp
DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;
CREATE INDEX idx_DrugName_ExpiryDate ON Pharmacy_Inventory(Drug_Name,Expiry_Date);


EXPLAIN SELECT * FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg' AND Expiry_Date < '2026-01-01';

-- Với dữ liệu ít từ bangr thì hiệu năng của 2 cái như nhau cả đơn độc lập và composite nhưng 
-- nếu với dữ liệu lớn thì em nghĩ composite sẽ có hiệu năng tốt hơn vì nó xử lý đồng thời 2 việc tìm kiếm mà người dùng cần cùng lúc được và chính xác

-- tách đơn lẻ INDEX nó sẽ tìm kiếm từng cột và phải nhảy qua nhảy lại làm cho nó rất tốn thời gian

