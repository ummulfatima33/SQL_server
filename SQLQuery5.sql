
Create database db_instagram;


create table tbl_staff(
id int primary key identity(1,1),
uname varchar(100),
uemail varchar(120),
age int check(age >=18),
gender varchar(10),
salary int,
city varchar(20)
);

INSERT INTO tbl_staff (uname, uemail, age, gender, salary, city) VALUES
('Furhan', 'furhan@gmail.com', 24, 'male', 22000, 'USA'),
('Ayesha', 'ayesha@gmail.com', 25, 'female', 28000, 'Lahore'),
('Ahmed', 'ahmed@gmail.com', 30, 'male', 32000, 'Islamabad'),
('Sana', 'sana@gmail.com', 24, 'female', 25000, 'Karachi'),
('Bilal', 'bilal@gmail.com', 27, 'male', 29000, 'Rawalpindi'),
('Zainab', 'zainab@gmail.com', 26, 'female', 27000, 'Multan'),
('Usman', 'usman@gmail.com', 28, 'male', 31000, 'Islamabad'),
('Hashir', 'hashir@gmail.com', 23, 'male', 24000, 'Quetta'),
('Ali', 'ali@gmail.com', 29, 'male', 30000, 'Hyderabad'),
('Iqra', 'iqra@gmail.com', 21, 'female', 23000, 'Peshawar'),
('Imran', 'imran@gmail.com', 35, 'male', 34000, 'Sialkot'),
('Nimra', 'nimra@gmail.com', 22, 'female', 22000, 'Gujranwala'),
('Tariq', 'tariq@gmail.com', 32, 'male', 33000, 'Islamabad'),
('Laiba', 'laiba@gmail.com', 24, 'female', 25000, 'Bahawalpur'),
('Kashif', 'kashif@gmail.com', 31, 'male', 32500, 'Sukkur'),
('Anum', 'anum@gmail.com', 23, 'female', 23500, 'Rahim Yar Khan'),
('Salman', 'salman@gmail.com', 33, 'male', 35000, 'Abbottabad'),
('Mehwish', 'mehwish@gmail.com', 25, 'female', 26500, 'Islamabad'),
('Hamza', 'hamza@gmail.com', 26, 'male', 29000, 'Okara'),
('Maryam', 'maryam@gmail.com', 22, 'female', 22000, 'Karachi'),
('Junaid', 'junaid@gmail.com', 27, 'male', 29500, 'Islamabad'),
('Amna', 'amna@gmail.com', 24, 'female', 26000, 'Larkana'),
('Rizwan', 'rizwan@gmail.com', 29, 'male', 30500, 'Islamabad'),
('Fatima', 'fatima@gmail.com', 21, 'female', 21500, 'Nawabshah'),
('Shahzad', 'shahzad@gmail.com', 34, 'male', 34500, 'Dera Ghazi Khan'),
('Rabia', 'rabia@gmail.com', 23, 'female', 24500, 'Jhang'),
('Faizan', 'faizan@gmail.com', 28, 'male', 31500, 'Turbat'),
('Maha', 'maha@gmail.com', 25, 'female', 27000, 'Gwadar'),
('Noman', 'noman@gmail.com', 30, 'male', 32000, 'Chiniot'),
('Sadia', 'sadia@gmail.com', 26, 'female', 25500, 'Karachi');

update tbl_staff set uname='Hashir', uemail='hashir@gmail.com',gender='male' where id=8;

select * from tbl_staff; 

select Count(city) as TotalCity from tbl_staff where city = 'Islamabad';
select Count(city) as City from tbl_staff where city = 'Karachi';

select Count(gender) as TotalMaleCount from tbl_staff where gender = 'male';
select Count(gender) as TotalFemaleCount from tbl_staff where gender = 'female';

select Distinct city from tbl_staff;
select Distinct gender from tbl_staff;

Select SUM(salary) as KarachiSalary from tbl_staff where city = 'Karachi';
Select SUM(salary) as IslamabadSalary from tbl_staff where city = 'Islamabad';
Select SUM(salary) as QuettaSalary from tbl_staff where city = 'Quetta';
Select MIN(salary)  as MinSalary from tbl_staff;
Select MAX(salary)  as MaxSalary from tbl_staff;
Select AVG(salary)  as AVGSalary from tbl_staff;
Select AVG(age)  as AVGAge from tbl_staff;

Select * from tbl_staff order By age;
Select * from tbl_staff order By age DESC;

Select * from tbl_staff order By salary;
Select * from tbl_staff order By salary DESC;

Select city,COUNT(*) as CityCount from tbl_staff GROUP BY city;
Select city,COUNT(*) as CityCount from tbl_staff GROUP BY city ORDER BY CityCount DESC; 

Select  TOP 3 *  from tbl_staff;
Select  TOP 10 *  from tbl_staff;
Select  TOP 12 *  from tbl_staff;

Select  TOP 3 *  from tbl_staff ORDER BY uemail DESC;
Select  TOP 5 *  from tbl_staff ORDER BY id DESC;
Select  TOP 2 *  from tbl_staff ORDER BY city DESC;

SELECT COUNT(city) as CityCount from tbl_staff 
GROUP BY city
HAVING city = 'Karachi';

Select city, SUM(salary) AS average_salary
FROM tbl_staff
GROUP BY city
HAVING SUM(salary) > 25000;







drop table tbl_staff;

execute sp_rename 'customers', 'tbl_staff';














