create database tinhhinhnhansu;
use tinhhinhnhansu;
create table nhan_vien(
id INT Primary Key,
ho_ten VARCHAR(255),
phong_ban VARCHAR(100),
luong INT,
nam_sinh INT
);

insert into nhan_vien(id, ho_ten, phong_ban, luong, nam_sinh)
values (1, 'Nguyễn Văn An', 'Kỹ thuật', 25000000, 1990),
(2, 'Trần Thị Bình', 'Kinh doanh', 18000000, 1992),
(3, 'Lê Văn Cường', 'Kỹ thuật', 30000000, 1988),
(4, 'Phạm Thị Dung', 'Nhân sự', 16000000, 1995),
(5, 'Hoàng Văn Giang', 'Kỹ thuật', 22000000, 1991),
(6, 'Vũ Thị Hà', 'Kinh doanh', 19000000, 1996),
(7, 'Nguyễn Minh Hùng', 'Kỹ thuật', 35000000, 1989),
(8, 'Đặng Thu Lan', 'Marketing', 21000000, 1994),
(9, 'Bùi Văn Kiên', 'Nhân sự', 17000000, 1997),
(10, 'Ngô Bảo Ngọc', 'Kinh doanh', 20000000, 1993);

-- Phần 1: 
select * from nhan_vien
where ho_ten like '%Nguyễn%';

select * from nhan_vien
where luong between 15000000 and 20000000;

select * from nhan_vien
where phong_ban in ('Kinh Doanh','Nhân Sự');

-- Phần 2:
select count(id) as totalnhan_vien from nhan_vien;

select 
    MAX(luong),
    MIN(luong)
from nhan_vien;

select 
    AVG(luong)
from nhan_vien;

select phong_ban,
       COUNT(id) as so_luong
from nhan_vien
group by phong_ban;

select phong_ban,
    AVG(luong) 
from nhan_vien
group by phong_ban;

select phong_ban,
	COUNT(*) as so_luong
from nhan_vien
group by phong_ban
having COUNT(*) > 3;

select * from nhan_vien
order by luong desc
limit 3;