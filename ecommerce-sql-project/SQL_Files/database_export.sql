BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "customers" (
	"customer_id"	INTEGER,
	"name"	TEXT NOT NULL,
	"email"	TEXT NOT NULL UNIQUE,
	"signup_date"	DATE NOT NULL,
	"city"	TEXT,
	PRIMARY KEY("customer_id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "order_items" (
	"order_item_id"	INTEGER,
	"order_id"	INTEGER NOT NULL,
	"product_id"	INTEGER NOT NULL,
	"quantity"	INTEGER NOT NULL,
	"unit_price"	DECIMAL(10, 2) NOT NULL,
	PRIMARY KEY("order_item_id" AUTOINCREMENT),
	FOREIGN KEY("order_id") REFERENCES "orders"("order_id"),
	FOREIGN KEY("product_id") REFERENCES "products"("product_id")
);
CREATE TABLE IF NOT EXISTS "orders" (
	"order_id"	INTEGER,
	"customer_id"	INTEGER NOT NULL,
	"order_date"	DATE NOT NULL,
	"total_amount"	DECIMAL(10, 2) NOT NULL,
	PRIMARY KEY("order_id" AUTOINCREMENT),
	FOREIGN KEY("customer_id") REFERENCES "customers"("customer_id")
);
CREATE TABLE IF NOT EXISTS "products" (
	"product_id"	INTEGER,
	"product_name"	TEXT NOT NULL,
	"category"	TEXT NOT NULL,
	"price"	DECIMAL(10, 2) NOT NULL,
	PRIMARY KEY("product_id" AUTOINCREMENT)
);
INSERT INTO "customers" VALUES (1,'John Smith','john@email.com','2024-01-15','New York');
INSERT INTO "customers" VALUES (2,'Maria Garcia','maria@email.com','2024-02-10','Los Angeles');
INSERT INTO "customers" VALUES (3,'David Chen','david@email.com','2024-03-05','Chicago');
INSERT INTO "customers" VALUES (4,'Lisa Taylor','lisa@email.com','2024-01-20','Miami');
INSERT INTO "customers" VALUES (5,'Robert Kim','robert@email.com','2024-02-28','Seattle');
INSERT INTO "customers" VALUES (6,'Sarah Wilson','sarah@email.com','2024-03-15','Boston');
INSERT INTO "order_items" VALUES (1,1,1,1,999.99);
INSERT INTO "order_items" VALUES (2,1,2,1,29.99);
INSERT INTO "order_items" VALUES (3,2,3,1,149.99);
INSERT INTO "order_items" VALUES (4,2,6,1,34.99);
INSERT INTO "order_items" VALUES (5,3,4,2,12.99);
INSERT INTO "order_items" VALUES (6,3,5,3,9.99);
INSERT INTO "order_items" VALUES (7,4,7,1,49.99);
INSERT INTO "order_items" VALUES (8,4,8,1,24.99);
INSERT INTO "order_items" VALUES (9,5,1,1,999.99);
INSERT INTO "order_items" VALUES (10,5,5,2,9.99);
INSERT INTO "order_items" VALUES (11,6,3,1,149.99);
INSERT INTO "order_items" VALUES (12,7,7,1,49.99);
INSERT INTO "order_items" VALUES (13,8,1,1,999.99);
INSERT INTO "orders" VALUES (1,1,'2024-03-01',1049.98);
INSERT INTO "orders" VALUES (2,2,'2024-03-02',179.98);
INSERT INTO "orders" VALUES (3,3,'2024-03-03',162.98);
INSERT INTO "orders" VALUES (4,1,'2024-03-05',59.98);
INSERT INTO "orders" VALUES (5,4,'2024-03-06',199.98);
INSERT INTO "orders" VALUES (6,5,'2024-03-07',124.97);
INSERT INTO "orders" VALUES (7,2,'2024-03-08',49.99);
INSERT INTO "orders" VALUES (8,6,'2024-03-09',999.99);
INSERT INTO "products" VALUES (1,'Laptop Pro','Electronics',999.99);
INSERT INTO "products" VALUES (2,'Wireless Mouse','Electronics',29.99);
INSERT INTO "products" VALUES (3,'Desk Chair','Furniture',149.99);
INSERT INTO "products" VALUES (4,'Notebook','Stationery',12.99);
INSERT INTO "products" VALUES (5,'Coffee Mug','Home Goods',9.99);
INSERT INTO "products" VALUES (6,'Desk Lamp','Home Goods',34.99);
INSERT INTO "products" VALUES (7,'Backpack','Accessories',49.99);
INSERT INTO "products" VALUES (8,'Water Bottle','Accessories',24.99);
COMMIT;
