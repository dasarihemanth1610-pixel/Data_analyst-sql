USE DA_09;

drop database da_09;
create table products(
prod_id int primary key,
prod_name varchar(30) not null,
prod_prince int ,
prod_qty int
); 

create database Da_09;
use Da_09;
CREATE TABLE Products (
 id INT,
 name VARCHAR(100),
 price DECIMAL(10,2),
 qty INT
 );

INSERT INTO Products VALUES
 (1, 'Pen', 10.00, 100),
 (2, 'Notebook', 25.00, 50),
 (3, 'Pencil', 5.00, 200),
 (4, 'Eraser', 3.00, 300),
 (5, 'Marker', 15.00, 80),
 (6, 'Scale', 20.00, 150),
 (7, 'Sharpener', 8.00, 120),
 (8, 'Geometry Box', 120.00, 40),
 (9, 'Sketch Pen', 60.00, 75),
 (10, 'Crayons', 90.00, 55);

select * from products;
select name , price,price+(price*0.12)AS price_with_tAX from products;
select name, price,price-5 as discount_price from products;
select name, price,qty, price*qty as inventory_price from products; 
-- update
set sql_safe_updates=0;
update products set qty=qty+2;
select * from products; 

update products set price = price-5;
update products set qty = qty*2 where name = 'eraser';
update products set qty = qty/2 where name = 'marker';
delete from products where qty < 100;

CREATE TABLE Student_Scores (
 id INT,
 name VARCHAR(100),
 subject VARCHAR(50),
 marks INT
 );


INSERT INTO Student_Scores VALUES
 (1, 'Alice', 'Math', 95),
 (2, 'Bob', 'Math', 76),
 (3, 'Charlie', 'Math', 59),
 (4, 'Diana', 'Math', 88),
 (5, 'Eve', 'Math', 40),
 (6, 'Frank', 'Math', 95),
 (7, 'Grace', 'Science', 67),
 (8, 'Henry', 'Science', 82),
 (9, 'Ivy', 'English', 91),
 (10, 'Jack', 'English', 55),
 (11, 'Kevin', 'Math', 73),
 (12, 'Lily', 'Science', 48),
 (13, 'Mia', 'English', 100),
 (14, 'Noah', 'Math', 64),
 (15, 'Olivia', 'Science', 79);

SELECT*FROM STUDENT_SCORES;

select * from STUDENT_SCORES where marks >= 60;
select * from STUDENT_SCORES where marks < 50;
select *from STUDENT_SCORES where marks = 95;
select * from STUDENT_SCORES where marks < 95; 
SELECT*FROM STUDENT_SCORES;

update STUDENT_SCORES set marks = marks + 10 where marks < 50;
update STUDENT_SCORES set marks = marks + 5 where marks <= 60;
update STUDENT_SCORES set marks =marks +2 where marks > 90;
update STUDENT_SCORES set marks = marks + 3 where marks >=  80;
update STUDENT_SCORES set marks = marks -1 where marks < 95;
update student_scores set marks = marks where marks = 95;

delete from STUDENT_SCORES where marks < 50;
delete from STUDENT_SCORES where marks <= 60;
delete from STUDENT_SCORES where marks < 90;
delete from student_scores where marks = 80 > marks;
delete from student_scores where marks != 95;
delete from student_scores where marks = 76;


 


