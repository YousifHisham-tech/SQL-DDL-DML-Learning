use master
go

create database Customer_Service
go

use Customer_Service
go
--dropping group--
drop table Customers;
drop table Order_Product;
drop table Products;
drop table Cashier;
drop database Customer_Service
--creating table called products--
create table Products(
Product_ID int primary key identity (1,1),
Product_Name nchar(100),
Price_of_this_product int);
--selection group--
select * from Products;
select * from Customers;
select * from Order_Product;
select * from Products union select * from Customers
--creating table called customers--
create table Customers(
Customer_ID int primary key identity (1,1),
Customer_Name nchar(100),
Telephone_Number int);
--inserting customers--
insert into Customers (Customer_Name,Telephone_Number)
values ('Yousif_Hisham_AbdElFatah','01023337817')

insert into Customers (Customer_Name,Telephone_Number)
values ('NourELDin_Hisham','01120585108')

insert into Customers (Customer_Name,Telephone_Number)
values ('Malek_Hisham','0')

insert into Customers (Customer_Name,Telephone_Number)
values ('Fatma_Mohamed','01023337817')

insert into Customers (Customer_Name,Telephone_Number)
values ('Assmaa_Mohamed','01028497598')

insert into Customers (Customer_Name,Telephone_Number)
values ('AbdElMaksood_Mohamed','01115846978')

insert into Customers (Customer_Name,Telephone_Number)
values ('Hager_Mohamed','01148507654')

insert into Customers (Customer_Name,Telephone_Number)
values ('Ahmed_Salem','01023849685')

insert into Customers (Customer_Name,Telephone_Number)
values ('Hisham_AbdElFatah','01159754198')

insert into Customers (Customer_Name,Telephone_Number)
values ('Mohamed_Hisham','01020854890')

insert into Customers (Customer_Name,Telephone_Number)
values ('Hisham_Sobbhi','01028954676')

insert into Customers (Customer_Name,Telephone_Number)
values ('Ahmed_Yehia_ElKahhki','01154956525')

insert into Customers (Customer_Name,Telephone_Number)
values ('AbdElRahman_AlaaElDin','01025257585')

insert into Customers (Customer_Name,Telephone_Number)
values ('Adam_AlaaElDin','01156958522')

insert into Customers (Customer_Name,Telephone_Number)
values ('Mostafa_Dahi','01250418942')

insert into Customers (Customer_Name,Telephone_Number)
values ('Nermin_AbdElRaoof','01252417485')

insert into Customers (Customer_Name,Telephone_Number)
values ('Rami_Hamdi','01294845465')

insert into Customers (Customer_Name,Telephone_Number)
values ('Amal_Maher','01025874136')
--creating table called order product--
create table Order_Product(
Order_Product_ID int primary key identity (1,1),
Customer_ID int,
Product_ID int,
Quantity_Product int,
Price_of_products int,
Foreign key (Customer_ID) references Customers(Customer_ID),
Foreign key (Product_ID) references Products(Product_ID));
--inserting orders--
insert into Order_Product (Customer_ID,Product_ID,Quantity_Product,Price_of_products)
values ('1','1','2','50')

insert into Order_Product (Customer_ID,Product_ID,Quantity_Product,Price_of_products)
values ('1','2','2','240')

insert into Order_Product (Customer_ID,Product_ID,Quantity_Product,Price_of_products)
values ('1','10','2','14')
--Getting values in an easy way--
select * from Customers
join Order_Product
on Customers.Customer_ID = Order_Product.Customer_ID
--creating table called cashier--
create table Cashier(
Customer_ID int,
Cashier_turn int primary key identity (1,1),
Order_Product_ID int,
Total_cash int,
Foreign key (Customer_ID) references Customers(Customer_ID),
Foreign key (Order_Product_ID) references Order_Product(Order_Product_ID));
--inserting products--
insert into Products (Product_Name,Price_of_this_product)
values ('Litre_Milk','25')

insert into Products (Product_Name,Price_of_this_product)
values ('1Kg_Cheese_natural','120')

insert into Products (Product_Name,Price_of_this_product)
values ('1Kg_Roomi','150')

insert into Products (Product_Name,Price_of_this_product)
values ('Pepsi_Litre','15')

insert into Products (Product_Name,Price_of_this_product)
values ('Pepsi_2_Litre','22')

insert into Products (Product_Name,Price_of_this_product)
values ('Pepsi_Cans','7')

insert into Products (Product_Name,Price_of_this_product)
values ('Sprite_litre','17')

insert into Products (Product_Name,Price_of_this_product)
values ('Colacola_1.5L','20')

insert into Products (Product_Name,Price_of_this_product)
values ('Hohos','5')

insert into Products (Product_Name,Price_of_this_product)
values ('Ice_cream_friday','7')

insert into Products (Product_Name,Price_of_this_product)
values ('Twinkes','5')

insert into Products (Product_Name,Price_of_this_product)
values ('Kit_Kat','10')

insert into Products (Product_Name,Price_of_this_product)
values ('Nesquiq_1Kg','30')

insert into Products (Product_Name,Price_of_this_product)
values ('Nestlant_1L','7')

insert into Products (Product_Name,Price_of_this_product)
values ('Dasani_1L','7')

insert into Products (Product_Name,Price_of_this_product)
values ('Aquafina_1L','7')

insert into Products (Product_Name,Price_of_this_product)
values ('Obourland_Chesse_0.5Kg','45')

insert into Products (Product_Name,Price_of_this_product)
values ('Obourland_Chesse_0.25Kg','25')
