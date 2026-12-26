BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Categories" (
	"CategoryID"	INTEGER NOT NULL,
	"Category"	TEXT NOT NULL,
	PRIMARY KEY("CategoryID")
);
CREATE TABLE IF NOT EXISTS "FullNames" (
	"FullNameID"	INTEGER NOT NULL,
	"FullName"	TEXT NOT NULL,
	"SecondName"	TEXT NOT NULL,
	"FirstName"	TEXT NOT NULL,
	"ThirdName"	TEXT NOT NULL,
	PRIMARY KEY("FullNameID")
);
CREATE TABLE IF NOT EXISTS "Manufacturers" (
	"ManufacturerID"	INTEGER NOT NULL,
	"Manufacturer"	TEXT NOT NULL,
	PRIMARY KEY("ManufacturerID")
);
CREATE TABLE IF NOT EXISTS "Orders" (
	"OrderID"	INTEGER NOT NULL,
	"OrderNum"	INTEGER,
	"OrderDate"	DATE,
	"ProductID"	INTEGER NOT NULL,
	"CategoryID"	INTEGER NOT NULL,
	"ManufacturerID"	INTEGER NOT NULL,
	"FullNameID"	INTEGER NOT NULL,
	"Size"	INTEGER NOT NULL,
	"Amount"	INTEGER,
	"PriceForOne"	TEXT,
	PRIMARY KEY("OrderID"),
	FOREIGN KEY("CategoryID") REFERENCES "Categories"("CategoryID"),
	FOREIGN KEY("FullNameID") REFERENCES "FullNames"("FullNameID"),
	FOREIGN KEY("ManufacturerID") REFERENCES "Manufacturers"("ManufacturerID"),
	FOREIGN KEY("ProductID") REFERENCES "Products"("ProductID"),
	FOREIGN KEY("Size") REFERENCES "Sizes"("Size")
);
CREATE TABLE IF NOT EXISTS "Products" (
	"ProductID"	INTEGER NOT NULL,
	"Product"	TEXT,
	"CategoryID"	INTEGER NOT NULL,
	"SubcategoryID"	INTEGER NOT NULL,
	"ManufacturerID"	INTEGER NOT NULL,
	"Image"	TEXT,
	"Description"	TEXT,
	"Composition"	TEXT,
	"Price"	INTEGER,
	PRIMARY KEY("ProductID"),
	FOREIGN KEY("CategoryID") REFERENCES "Categories"("CategoryID"),
	FOREIGN KEY("ManufacturerID") REFERENCES "Manufacturers"("ManufacturerID"),
	FOREIGN KEY("SubcategoryID") REFERENCES "Subcategories"("SubcategoryID")
);
CREATE TABLE IF NOT EXISTS "Roles" (
	"RoleID"	INTEGER NOT NULL,
	"Role"	TEXT NOT NULL,
	PRIMARY KEY("RoleID")
);
CREATE TABLE IF NOT EXISTS "Sizes" (
	"Size"	INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS "StockItems" (
	"ProductID"	INTEGER NOT NULL,
	"ManufacturerID"	INTEGER NOT NULL,
	"Size"	INTEGER NOT NULL,
	"AvaAmount"	INTEGER,
	FOREIGN KEY("ManufacturerID") REFERENCES "Manufacturers"("ManufacturerID"),
	FOREIGN KEY("ProductID") REFERENCES "Products"("ProductID"),
	FOREIGN KEY("Size") REFERENCES "Sizes"("Size")
);
CREATE TABLE IF NOT EXISTS "Subcategories" (
	"SubcategoryID"	INTEGER NOT NULL,
	"Subcategory"	TEXT NOT NULL,
	PRIMARY KEY("SubcategoryID")
);
CREATE TABLE IF NOT EXISTS "Users" (
	"UserID"	INTEGER NOT NULL,
	"SecondNameID"	INTEGER NOT NULL,
	"FirstNameID"	INTEGER NOT NULL,
	"ThirdNameID"	INTEGER NOT NULL,
	"Login"	TEXT,
	"RoleID"	INTEGER NOT NULL,
	PRIMARY KEY("UserID"),
	FOREIGN KEY("FirstNameID") REFERENCES "FullNames"("FullNameID"),
	FOREIGN KEY("RoleID") REFERENCES "Roles"("RoleID"),
	FOREIGN KEY("SecondNameID") REFERENCES "FullNames"("FullNameID"),
	FOREIGN KEY("ThirdNameID") REFERENCES "FullNames"("FullNameID")
);
INSERT INTO "Categories" VALUES (1,'������� ������� ������');
INSERT INTO "Categories" VALUES (2,'������� ������� ������');
INSERT INTO "Categories" VALUES (3,'������� ������� ������');
INSERT INTO "FullNames" VALUES (1,'��������� ������ ����������','���������','������','����������');
INSERT INTO "FullNames" VALUES (2,'������� ������� �������','�������','�������','�������');
INSERT INTO "FullNames" VALUES (3,'�������� ����� ���������','��������','�����','���������');
INSERT INTO "FullNames" VALUES (4,'����� ����� ���������','�����','�����','���������');
INSERT INTO "FullNames" VALUES (5,'�������� ���� ���������','��������','����','���������');
INSERT INTO "FullNames" VALUES (6,'�������� ������� ��������','��������','�������','��������');
INSERT INTO "FullNames" VALUES (7,'������� ����� ����������','�������','�����','����������');
INSERT INTO "FullNames" VALUES (8,'����� ����� ����������','�����','�����','����������');
INSERT INTO "FullNames" VALUES (9,'������� ����� ���������','�������','�����','���������');
INSERT INTO "FullNames" VALUES (10,'����� ������ ��������','�����','������','��������');
INSERT INTO "FullNames" VALUES (11,'������� ���� ����������','�������','����','����������');
INSERT INTO "FullNames" VALUES (12,'��������� ����� ���������','���������','�����','���������');
INSERT INTO "FullNames" VALUES (13,'������ ������ ����������','������','������','����������');
INSERT INTO "FullNames" VALUES (14,'���������� ������ ����������','����������','������','����������');
INSERT INTO "FullNames" VALUES (15,'������� ����� �����������','�������','�����','�����������');
INSERT INTO "FullNames" VALUES (16,'������ ����� ���������','������','�����','���������');
INSERT INTO "FullNames" VALUES (17,'����� �������� ����������','�����','��������','����������');
INSERT INTO "FullNames" VALUES (18,'������ ���������� ��������','������','����������','��������');
INSERT INTO "FullNames" VALUES (19,'��������� ������ ����������','���������','������','����������');
INSERT INTO "FullNames" VALUES (20,'��������� ���� ���������','���������','����','���������');
INSERT INTO "Manufacturers" VALUES (1,'�������� ����');
INSERT INTO "Manufacturers" VALUES (2,'������� �����');
INSERT INTO "Manufacturers" VALUES (3,'��������� ���');
INSERT INTO "Manufacturers" VALUES (4,'������ �����');
INSERT INTO "Manufacturers" VALUES (5,'����� �������');
INSERT INTO "Manufacturers" VALUES (6,'����� ������');
INSERT INTO "Orders" VALUES (1,1001,'05.03.2027',1,1,1,1,44,1,'12742,5');
INSERT INTO "Orders" VALUES (2,1001,'05.03.2027',7,1,4,1,46,1,'8242,5');
INSERT INTO "Orders" VALUES (3,1001,'05.03.2027',24,3,6,1,110,2,'6367,5');
INSERT INTO "Orders" VALUES (4,1002,'18.03.2027',14,2,1,2,52,1,'14242,5');
INSERT INTO "Orders" VALUES (5,1002,'18.03.2027',28,3,6,2,104,1,'2992,5');
INSERT INTO "Orders" VALUES (6,1002,'18.03.2027',12,1,4,2,46,1,'5617,5');
INSERT INTO "Orders" VALUES (7,1003,'31.03.2027',4,1,4,3,44,1,'13492,5');
INSERT INTO "Orders" VALUES (8,1003,'31.03.2027',2,1,2,3,48,1,'11617,5');
INSERT INTO "Orders" VALUES (9,1003,'31.03.2027',26,3,6,3,116,1,'5467,5');
INSERT INTO "Orders" VALUES (10,1004,'01.04.2027',14,2,1,4,54,1,'18990');
INSERT INTO "Orders" VALUES (11,1004,'01.04.2027',16,2,4,4,50,1,'12742,5');
INSERT INTO "Orders" VALUES (12,1004,'01.04.2027',25,3,1,4,128,1,'6742,5');
INSERT INTO "Orders" VALUES (13,1005,'07.04.2027',5,1,5,5,46,1,'11242,5');
INSERT INTO "Orders" VALUES (14,1005,'07.04.2027',11,1,3,5,44,2,'5992,5');
INSERT INTO "Orders" VALUES (15,1005,'07.04.2027',29,3,5,5,134,1,'3217,5');
INSERT INTO "Orders" VALUES (16,1005,'07.04.2027',5,1,5,5,54,1,'11242,5');
INSERT INTO "Orders" VALUES (17,1006,'14.04.2027',8,1,5,6,46,1,'6742,5');
INSERT INTO "Orders" VALUES (18,1006,'14.04.2027',28,3,6,6,110,1,'3990');
INSERT INTO "Orders" VALUES (19,1006,'14.04.2027',1,1,1,6,48,1,'16990');
INSERT INTO "Orders" VALUES (20,1007,'23.04.2027',20,2,2,7,58,1,'10867,5');
INSERT INTO "Orders" VALUES (21,1007,'23.04.2027',17,2,3,7,52,1,'11617,5');
INSERT INTO "Orders" VALUES (22,1007,'23.04.2027',24,3,6,7,116,2,'8490');
INSERT INTO "Orders" VALUES (23,1008,'30.04.2027',23,2,2,8,50,1,'5242,5');
INSERT INTO "Orders" VALUES (24,1007,'23.04.2027',24,3,6,7,116,2,'8490');
INSERT INTO "Orders" VALUES (25,1008,'30.04.2027',22,2,4,8,46,1,'6217,5');
INSERT INTO "Orders" VALUES (26,1008,'30.04.2027',31,3,3,8,152,1,'4192,5');
INSERT INTO "Orders" VALUES (27,1009,'01.05.2027',5,1,5,9,48,1,'14990');
INSERT INTO "Orders" VALUES (28,1009,'01.05.2027',32,3,5,9,158,1,'3667,5');
INSERT INTO "Orders" VALUES (29,1009,'01.05.2027',3,1,3,9,42,1,'10117,5');
INSERT INTO "Orders" VALUES (30,1009,'01.05.2027',0,2,1,9,52,1,'9742,5');
INSERT INTO "Orders" VALUES (31,1010,'08.05.2027',4,1,4,3,42,2,'13492,5');
INSERT INTO "Orders" VALUES (32,1010,'08.05.2027',13,1,5,3,44,1,'4867,5');
INSERT INTO "Orders" VALUES (33,1010,'08.05.2027',26,3,6,3,110,1,'5467,5');
INSERT INTO "Orders" VALUES (34,1011,'12.05.2027',30,3,6,0,122,1,'3442,5');
INSERT INTO "Products" VALUES (1,'������� ������� ����',1,1,1,'IMG_W01.png','�������� ���������� ������� � ������� ���������� � ������� ���������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',16990);
INSERT INTO "Products" VALUES (2,'������� ������ �����',1,1,2,'IMG_W02.png','���������� �������� ������� �� ������ �� ������� ������������ �������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',15490);
INSERT INTO "Products" VALUES (3,'������� ���������',1,1,3,'IMG_W03.png','������������ ����������� ������� � �������� ���������� � �������� ���������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',13490);
INSERT INTO "Products" VALUES (4,'������ ������� �����������',1,2,4,'IMG_W04.png','�������� ���������� ������ ����� ���� � ��������� � ������.','����: ������ 70%, ��������� 30%. ���������: ������� 55%, ��������� 45%.',17990);
INSERT INTO "Products" VALUES (5,'������ ������ ������',1,2,5,'IMG_W05.png','������ ������������ ����� ������� ���� � �������� ���������.','����: ������ 70%, ��������� 30%. ���������: ������� 55%, ��������� 45%.',14990);
INSERT INTO "Products" VALUES (6,'������ ��������',1,2,3,'IMG_W06.png','���������� ������-����� �� ��������� ������ � ������� ������.','����: ������ 70%, ��������� 30%. ���������: ������� 55%, ��������� 45%.',15990);
INSERT INTO "Products" VALUES (7,'����� ����������� ������',1,3,4,'IMG_W07.png','������� ����� � ������� ����� �������, ������ � �������� ��������.','����: ������ 65%, ��������� 35%. ���������: ��������� 100%.',10990);
INSERT INTO "Products" VALUES (8,'���� ������� ������',1,3,5,'IMG_W08.png','����-������� ���� � ��������� � ������������ ����� �� ������.','����: ������ 100% � �������������� ���������. ���������: ��������� 100%.',8990);
INSERT INTO "Products" VALUES (9,'����� ��������� ����',1,4,1,'IMG_W09.png','Ҹ���-������� ���������� ����� � �������� �� ����� � ��������� ��������.','����: ������ 65%, ��������� 35%. ��������� � ����������: ��������� 100%.',12990);
INSERT INTO "Products" VALUES (10,'����� �������� ������',1,4,2,'IMG_W10.png','���������� ����� �������� ����� � ������������� ������� � ������������ ���������.','����: ������ 65%, ��������� 35%. ��������� � ����������: ��������� 100%.',13990);
INSERT INTO "Products" VALUES (11,'������ ������� �����',1,5,3,'IMG_W11.png','������-����� �������� ������ � ����������-������� � ������ �����������.','����: ��������� 100%. ���������: ������ 100%. ����������: ��������� 100%.',7990);
INSERT INTO "Products" VALUES (12,'������ ����������',1,5,4,'IMG_W12.png','��������� ������ �� �������� ������ � ���������� ���������� ���������.','����: ������ 98%, ������� 2%. ���������: ��������� 100%.',7490);
INSERT INTO "Products" VALUES (13,'������ ������ ������',1,5,5,NULL,'�������� ������ ������ � �������� �� ���� � ��������� �� ������.','����: ��������� 100%. ���������: ��������� 100%.',6490);
INSERT INTO "Products" VALUES (14,'������� ��������� ��������',2,1,1,'IMG_M01.png','׸���� ���������� ������� � ������������ ��������� � �������� ���������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',18990);
INSERT INTO "Products" VALUES (15,'������� �Ҹ���� ����',2,1,2,'IMG_M02.png','Ҹ���-����� ������� ������� ���� � ������� ���������� � ����������� ���������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',16490);
INSERT INTO "Products" VALUES (16,'������ ������� �����',2,2,4,'IMG_M03.png','���������� ����������� ������ � �������� ���������� � ������ �����.','����: ������ 70%, ��������� 30%. ���������: ������� 55%, ��������� 45%.',16990);
INSERT INTO "Products" VALUES (17,'������ ������',2,2,3,'IMG_M04.png','�������� ���������� ������ ������� ����������� ����� � �������� ���������.','����: ������ 70%, ��������� 30%. ���������: ������� 55%, ��������� 45%.',15490);
INSERT INTO "Products" VALUES (18,'������ ������ ������',1,2,5,'IMG_W05.png','������ ������������ ����� ������� ���� � �������� ���������.','����: ������ 70%, ��������� 30%. ���������: ������� 55%, ��������� 45%.',14990);
INSERT INTO "Products" VALUES (19,'����� �������� ������',2,4,1,'IMG_M05.png','��������� ������ ����� � ������������ ������ � �������� ���������.','����: ������ 65%, ��������� 35%. ��������� � ����������: ��������� 100%.',14990);
INSERT INTO "Products" VALUES (20,'����� �������� �����',2,4,2,'IMG_M06.png','Ҹ���-����� ���������� ����� � ���������� ������� � ������� ���������.','����: ������ 65%, ��������� 35%. ��������� � ����������: ��������� 100%.',14490);
INSERT INTO "Products" VALUES (21,'���� ���������� ������',2,3,5,'IMG_M07.png','Ҹ���-����� ���� �� ������ � �������� ������� � �������� ���������.','����: ������ 100% � �������������� ���������. ���������: ��������� 100%.',9990);
INSERT INTO "Products" VALUES (22,'������ ��������',2,5,4,'IMG_M08.png','���������� ��������� ������ � �������� ���������� � ���������� ��������.','����: ������ 98%, ������� 2%. ���������: ��������� 100%.',8290);
INSERT INTO "Products" VALUES (23,'������ ���������� ������',2,5,2,'IMG_M09.png','���������� ������ ������ �� ������ �� ������� � ������������ ����.','����: ��������� 100%. ���������: ��������� 100%.',6990);
INSERT INTO "Products" VALUES (24,'������� �������� �������',3,1,6,'IMG_K01.png','Ƹ���� ������� �� ������� ��������� � ����������������� �� �������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',8490);
INSERT INTO "Products" VALUES (25,'������� ���������� ����',3,1,1,'IMG_K02.png','���������� ���������� ������� � ������������ ��������� � ������� ����������.','���� � ���������: ��������� 100%. �����������: ��� 80%, ���� 20%.',8990);
INSERT INTO "Products" VALUES (26,'����� ������� ������',3,4,6,'IMG_K03.png','������� ���������� ����� � �������� � ��������� �� �������.','����: ������ 65%, ��������� 35%. ��������� � ����������: ��������� 100%.',7290);
INSERT INTO "Products" VALUES (27,'����� �������� �����',3,4,3,'IMG_K04.png','�������� ����� � ��������� � ��������������� ������� �� ������.','����: ������ 65%, ��������� 35%. ��������� � ����������: ��������� 100%.',7690);
INSERT INTO "Products" VALUES (28,'�������� ������',3,3,6,'IMG_K05.png','����-����� ������������� ���� � ���������, �������� � �������� �� ������.','����: ������ 100% � �������������� ���������. ���������: ��������� 100%.',3990);
INSERT INTO "Products" VALUES (29,'�������� �������',3,3,5,'IMG_K06.png','������ ������������� ���� � ���������� ������� � ��������� ��� ���������.','����: ������ 100% � �������������� ���������. ���������: ��������� 100%.',4290);
INSERT INTO "Products" VALUES (30,'������ ��������� �����',3,5,6,'IMG_K07.png','˸���� ����������� ������ � ��������� ������, ����� ����� � ���������.','����: ��������� 100%. ���������: ��������� 100%.',4590);
INSERT INTO "Products" VALUES (31,'������ ������ ���',3,5,3,'IMG_K08.png','��������� �������� ������ � ������ ����������� � ������� �� ����������.','����: ��������� 100%. ���������: ������ 100%. ����������: ��������� 100%.',5590);
INSERT INTO "Products" VALUES (32,'������ ������ ������',3,5,5,NULL,'˸���� ������ �������-�������� ����� � ����������� ���������.','����: ��������� 100%. ���������: ��������� 100%.',4890);
INSERT INTO "Roles" VALUES (1,'�������������');
INSERT INTO "Roles" VALUES (2,'��������');
INSERT INTO "Roles" VALUES (3,'�������������� ������������');
INSERT INTO "Sizes" VALUES (40);
INSERT INTO "Sizes" VALUES (42);
INSERT INTO "Sizes" VALUES (44);
INSERT INTO "Sizes" VALUES (46);
INSERT INTO "Sizes" VALUES (48);
INSERT INTO "Sizes" VALUES (50);
INSERT INTO "Sizes" VALUES (52);
INSERT INTO "Sizes" VALUES (54);
INSERT INTO "Sizes" VALUES (56);
INSERT INTO "Sizes" VALUES (58);
INSERT INTO "Sizes" VALUES (60);
INSERT INTO "Sizes" VALUES (98);
INSERT INTO "Sizes" VALUES (104);
INSERT INTO "Sizes" VALUES (110);
INSERT INTO "Sizes" VALUES (116);
INSERT INTO "Sizes" VALUES (122);
INSERT INTO "Sizes" VALUES (128);
INSERT INTO "Sizes" VALUES (134);
INSERT INTO "Sizes" VALUES (140);
INSERT INTO "Sizes" VALUES (146);
INSERT INTO "Sizes" VALUES (152);
INSERT INTO "Sizes" VALUES (158);
INSERT INTO "Sizes" VALUES (164);
INSERT INTO "Sizes" VALUES (52);
INSERT INTO "Sizes" VALUES (46);
INSERT INTO "StockItems" VALUES (1,1,42,5);
INSERT INTO "StockItems" VALUES (1,1,44,8);
INSERT INTO "StockItems" VALUES (1,1,46,7);
INSERT INTO "StockItems" VALUES (1,1,48,3);
INSERT INTO "StockItems" VALUES (2,2,44,0);
INSERT INTO "StockItems" VALUES (2,2,46,1);
INSERT INTO "StockItems" VALUES (2,2,48,2);
INSERT INTO "StockItems" VALUES (3,3,40,1);
INSERT INTO "StockItems" VALUES (3,3,42,2);
INSERT INTO "StockItems" VALUES (3,3,44,1);
INSERT INTO "StockItems" VALUES (4,4,42,2);
INSERT INTO "StockItems" VALUES (4,4,44,3);
INSERT INTO "StockItems" VALUES (4,4,46,0);
INSERT INTO "StockItems" VALUES (5,5,44,1);
INSERT INTO "StockItems" VALUES (5,5,46,2);
INSERT INTO "StockItems" VALUES (5,5,48,3);
INSERT INTO "StockItems" VALUES (6,3,46,0);
INSERT INTO "StockItems" VALUES (6,3,48,0);
INSERT INTO "StockItems" VALUES (7,4,44,0);
INSERT INTO "StockItems" VALUES (7,4,46,1);
INSERT INTO "StockItems" VALUES (8,5,46,2);
INSERT INTO "StockItems" VALUES (8,5,48,0);
INSERT INTO "StockItems" VALUES (9,1,44,6);
INSERT INTO "StockItems" VALUES (9,1,46,9);
INSERT INTO "StockItems" VALUES (9,1,48,4);
INSERT INTO "StockItems" VALUES (9,1,50,3);
INSERT INTO "StockItems" VALUES (10,2,46,3);
INSERT INTO "StockItems" VALUES (10,2,48,6);
INSERT INTO "StockItems" VALUES (10,2,50,4);
INSERT INTO "StockItems" VALUES (11,3,42,6);
INSERT INTO "StockItems" VALUES (11,3,44,12);
INSERT INTO "StockItems" VALUES (11,3,46,8);
INSERT INTO "StockItems" VALUES (12,4,44,7);
INSERT INTO "StockItems" VALUES (12,4,46,8);
INSERT INTO "StockItems" VALUES (12,4,48,5);
INSERT INTO "StockItems" VALUES (13,5,42,4);
INSERT INTO "StockItems" VALUES (13,5,44,6);
INSERT INTO "StockItems" VALUES (13,5,46,3);
INSERT INTO "StockItems" VALUES (14,1,50,4);
INSERT INTO "StockItems" VALUES (14,1,52,7);
INSERT INTO "StockItems" VALUES (14,1,54,6);
INSERT INTO "StockItems" VALUES (14,1,56,2);
INSERT INTO "StockItems" VALUES (15,2,48,0);
INSERT INTO "StockItems" VALUES (15,2,50,2);
INSERT INTO "StockItems" VALUES (15,2,52,1);
INSERT INTO "StockItems" VALUES (16,4,48,3);
INSERT INTO "StockItems" VALUES (16,4,50,4);
INSERT INTO "StockItems" VALUES (0,1,52,1);
INSERT INTO "StockItems" VALUES (16,4,52,2);
INSERT INTO "StockItems" VALUES (17,3,50,2);
INSERT INTO "StockItems" VALUES (17,3,52,1);
INSERT INTO "StockItems" VALUES (17,3,54,2);
INSERT INTO "StockItems" VALUES (19,1,50,7);
INSERT INTO "StockItems" VALUES (19,1,52,9);
INSERT INTO "StockItems" VALUES (19,1,54,6);
INSERT INTO "StockItems" VALUES (20,2,56,5);
INSERT INTO "StockItems" VALUES (20,2,58,8);
INSERT INTO "StockItems" VALUES (20,2,60,4);
INSERT INTO "StockItems" VALUES (21,5,48,0);
INSERT INTO "StockItems" VALUES (21,5,50,4);
INSERT INTO "StockItems" VALUES (22,4,46,2);
INSERT INTO "StockItems" VALUES (22,4,48,4);
INSERT INTO "StockItems" VALUES (22,4,50,7);
INSERT INTO "StockItems" VALUES (23,2,48,6);
INSERT INTO "StockItems" VALUES (20,2,62,2);
INSERT INTO "StockItems" VALUES (23,2,50,10);
INSERT INTO "StockItems" VALUES (23,2,52,4);
INSERT INTO "StockItems" VALUES (24,6,104,4);
INSERT INTO "StockItems" VALUES (24,6,110,7);
INSERT INTO "StockItems" VALUES (24,6,116,9);
INSERT INTO "StockItems" VALUES (24,6,122,6);
INSERT INTO "StockItems" VALUES (25,1,122,1);
INSERT INTO "StockItems" VALUES (25,1,128,1);
INSERT INTO "StockItems" VALUES (25,1,134,0);
INSERT INTO "StockItems" VALUES (26,6,110,5);
INSERT INTO "StockItems" VALUES (26,6,116,7);
INSERT INTO "StockItems" VALUES (26,6,122,3);
INSERT INTO "StockItems" VALUES (27,3,134,1);
INSERT INTO "StockItems" VALUES (27,3,140,2);
INSERT INTO "StockItems" VALUES (28,6,98,4);
INSERT INTO "StockItems" VALUES (28,6,104,6);
INSERT INTO "StockItems" VALUES (28,6,110,8);
INSERT INTO "StockItems" VALUES (29,5,128,5);
INSERT INTO "StockItems" VALUES (29,5,134,9);
INSERT INTO "StockItems" VALUES (29,5,140,6);
INSERT INTO "StockItems" VALUES (30,6,116,5);
INSERT INTO "StockItems" VALUES (30,6,122,9);
INSERT INTO "StockItems" VALUES (30,6,128,7);
INSERT INTO "StockItems" VALUES (31,3,146,3);
INSERT INTO "StockItems" VALUES (31,3,152,8);
INSERT INTO "StockItems" VALUES (31,3,158,5);
INSERT INTO "StockItems" VALUES (32,5,152,0);
INSERT INTO "StockItems" VALUES (32,5,158,1);
INSERT INTO "StockItems" VALUES (32,5,164,2);
INSERT INTO "StockItems" VALUES (26,6,116,7);
INSERT INTO "Subcategories" VALUES (1,'��������');
INSERT INTO "Subcategories" VALUES (2,'������');
INSERT INTO "Subcategories" VALUES (3,'�����');
INSERT INTO "Subcategories" VALUES (4,'�����');
INSERT INTO "Subcategories" VALUES (5,'������');
INSERT INTO "Users" VALUES (1,1,1,1,'mplatonova',1);
INSERT INTO "Users" VALUES (2,2,2,2,'akorneev',1);
INSERT INTO "Users" VALUES (3,3,3,3,'dsinitsyna',1);
INSERT INTO "Users" VALUES (4,4,4,4,'progov',1);
INSERT INTO "Users" VALUES (5,5,5,5,'kfilatova',2);
INSERT INTO "Users" VALUES (6,6,6,6,'ysafronov',2);
INSERT INTO "Users" VALUES (7,7,7,7,'omaslova',2);
INSERT INTO "Users" VALUES (8,8,8,8,'dzorin',2);
INSERT INTO "Users" VALUES (9,9,9,9,'alapshina',2);
INSERT INTO "Users" VALUES (10,10,10,10,'lburov',2);
INSERT INTO "Users" VALUES (11,11,11,11,'ngalkina',2);
INSERT INTO "Users" VALUES (12,12,12,12,'selizarova',3);
INSERT INTO "Users" VALUES (13,13,13,13,'kvlasov',3);
INSERT INTO "Users" VALUES (14,14,14,14,'pmelnikova',3);
INSERT INTO "Users" VALUES (15,15,15,15,'rlebedev',3);
INSERT INTO "Users" VALUES (16,10,10,10,'lburov',2);
INSERT INTO "Users" VALUES (17,16,16,16,'abelova',3);
INSERT INTO "Users" VALUES (18,17,17,17,'vyudina',3);
INSERT INTO "Users" VALUES (19,18,18,18,'kvlasov',3);
INSERT INTO "Users" VALUES (20,19,19,19,'mselivanov',3);
INSERT INTO "Users" VALUES (21,20,20,20,'ibarsukova',3);
INSERT INTO "Users" VALUES (22,14,14,14,'PMELNIKOVA',3);
COMMIT;
