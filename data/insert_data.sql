-- Insert data into vendors
INSERT INTO vendors VALUES
(1,'ABC Supplies','Domestic','Hyderabad','India','2022-01-10'),
(2,'Global Tech','International','Bangalore','USA','2021-11-05'),
(3,'Omega Services','Domestic','Chennai','India','2022-03-20'),
(4,'Prime Logistics','Domestic','Mumbai','India','2021-08-15'),
(5,'Zenith Corp','International','Pune','UK','2020-06-12'),
(6,'Delta Systems','Domestic','Delhi','India','2023-02-01'),
(7,'Nova Traders','Domestic','Kolkata','India','2023-05-19'),
(8,'Apex Solutions','International','Bangalore','Germany','2021-09-25'),
(9,'Skyline Services','Domestic','Hyderabad','India','2023-11-11'),
(10,'Vertex Global','International','Mumbai','Singapore','2022-04-07'),
(11,'BlueOcean Pvt Ltd','Domestic','Chennai','India','2022-12-02'),
(12,'NextGen IT','International','Bangalore','Canada','2021-10-10'),
(13,'Sunrise Traders','Domestic','Jaipur','India','2023-01-18'),
(14,'Everest Supplies','Domestic','Delhi','India','2022-05-30'),
(15,'CloudNine Corp','International','Pune','USA','2020-08-21'),
(16,'Rapid Transport','Domestic','Mumbai','India','2023-03-14'),
(17,'TechSphere','International','Hyderabad','Ireland','2021-06-01'),
(18,'Metro Services','Domestic','Bangalore','India','2022-07-09'),
(19,'Omni Solutions','International','Chennai','Australia','2021-02-17'),
(20,'Inactive Vendor','Domestic','Indore','India','2024-01-01');

-- Insert data into purchase_orders
INSERT INTO purchase_orders VALUES
(101,1,'2024-01-05',50000,'Closed'),
(102,2,'2024-01-12',120000,'Closed'),
(103,3,'2024-01-18',30000,'Open'),
(104,4,'2024-01-22',45000,'Closed'),
(105,5,'2024-02-01',90000,'Closed'),
(106,6,'2024-02-08',60000,'Open'),
(107,7,'2024-02-15',35000,'Closed'),
(108,8,'2024-02-20',150000,'Closed'),
(109,9,'2024-03-01',40000,'Open'),
(110,10,'2024-03-05',110000,'Closed'),
(111,11,'2024-03-10',55000,'Closed'),
(112,12,'2024-03-15',130000,'Closed'),
(113,13,'2024-03-18',28000,'Open'),
(114,14,'2024-03-22',47000,'Closed'),
(115,15,'2024-03-28',98000,'Closed'),
(116,16,'2024-04-02',42000,'Open'),
(117,17,'2024-04-06',125000,'Closed'),
(118,18,'2024-04-10',36000,'Closed'),
(119,19,'2024-04-14',140000,'Closed'),
(120,1,'2024-04-18',26000,'Closed');

-- Insert data into invoices
INSERT INTO invoices VALUES
(1001,1,101,'2024-01-10','2024-02-10',50000,'Paid'),
(1002,2,102,'2024-01-15','2024-02-15',120000,'Partially Paid'),
(1003,3,103,'2024-01-20','2024-02-20',30000,'Unpaid'),
(1004,4,104,'2024-01-25','2024-02-25',45000,'Paid'),
(1005,5,105,'2024-02-05','2024-03-05',90000,'Paid'),
(1006,6,106,'2024-02-10','2024-03-10',60000,'Unpaid'),
(1007,7,107,'2024-02-18','2024-03-18',35000,'Paid'),
(1008,8,108,'2024-02-25','2024-03-25',150000,'Partially Paid'),
(1009,9,109,'2024-03-05','2024-04-05',40000,'Unpaid'),
(1010,10,110,'2024-03-10','2024-04-10',110000,'Paid'),
(1011,11,111,'2024-03-15','2024-04-15',55000,'Paid'),
(1012,12,112,'2024-03-20','2024-04-20',130000,'Partially Paid'),
(1013,13,113,'2024-03-25','2024-04-25',28000,'Unpaid'),
(1014,14,114,'2024-03-30','2024-04-30',47000,'Paid'),
(1015,15,115,'2024-04-02','2024-05-02',98000,'Paid'),
(1016,16,116,'2024-04-06','2024-05-06',42000,'Unpaid'),
(1017,17,117,'2024-04-10','2024-05-10',125000,'Paid'),
(1018,18,118,'2024-04-15','2024-05-15',36000,'Paid'),
(1019,19,119,'2024-04-18','2024-05-18',140000,'Partially Paid'),
(1020,1,120,'2024-04-22','2024-05-22',26000,'Paid');

-- Insert data into payments
INSERT INTO payments VALUES
(1,1001,'2024-01-28',50000,'NEFT'),
(2,1002,'2024-02-05',60000,'RTGS'),
(3,1002,'2024-02-18',30000,'UPI'),
(4,1004,'2024-02-28',45000,'NEFT'),
(5,1005,'2024-03-20',90000,'RTGS'),
(6,1007,'2024-03-25',35000,'UPI'),
(7,1008,'2024-03-30',70000,'NEFT'),
(8,1008,'2024-04-05',50000,'RTGS'),
(9,1010,'2024-04-10',110000,'NEFT'),
(10,1011,'2024-04-15',55000,'UPI'),
(11,1012,'2024-04-20',65000,'RTGS'),
(12,1012,'2024-04-28',30000,'NEFT'),
(13,1014,'2024-05-01',47000,'UPI'),
(14,1015,'2024-05-05',98000,'RTGS'),
(15,1017,'2024-05-12',125000,'NEFT'),
(16,1018,'2024-05-15',36000,'UPI'),
(17,1019,'2024-05-20',60000,'NEFT'),
(18,1019,'2024-05-28',40000,'RTGS'),
(19,1020,'2024-05-25',26000,'UPI'),
(20,1002,'2024-03-01',20000,'NEFT');

-- Insert data into employees
INSERT INTO employees VALUES
(1,'Ravi Kumar','Finance','Manager'),
(2,'Anita Sharma','Finance','Analyst'),
(3,'Suresh Rao','Operations','Lead'),
(4,'Neha Verma','Finance','Senior Analyst'),
(5,'Arjun Mehta','Operations','Manager'),
(6,'Kiran Patel','Procurement','Executive'),
(7,'Pooja Singh','Finance','Executive'),
(8,'Rahul Das','Audit','Auditor'),
(9,'Sneha Iyer','Finance','Controller'),
(10,'Amit Joshi','Operations','Coordinator');

-- Insert data into invoice_approvals
INSERT INTO invoice_approvals VALUES
(1,1001,1,'2024-01-15','Approved'),
(2,1002,2,'2024-01-22','Approved'),
(3,1003,3,'2024-02-05','Pending'),
(4,1004,4,'2024-02-10','Approved'),
(5,1005,1,'2024-03-01','Approved'),
(6,1006,5,'2024-03-15','Pending'),
(7,1007,6,'2024-03-20','Approved'),
(8,1008,7,'2024-03-28','Approved'),
(9,1009,8,'2024-04-08','Pending'),
(10,1010,9,'2024-04-12','Approved');

