Create database if not exists demo26052026 ;
use demo26052026 ;

create table Customers (
Customer_ID varchar(10) primary key ,
Full_Name varchar(50) not null ,
Phone_Number varchar(15) not null unique ,
Email varchar(150) not null unique ,
Join_Date date default (CURRENT_DATE)
);

create table Insurance_Packages(
Package_ID varchar(10) primary key ,
Package_Name varchar(50) not null unique ,
Max_Limit decimal(12,2) check (Max_Limit > 0) ,
Base_Premium decimal(12,2) check (Base_Premium > 0)
);

create table Policies(
Policy_ID varchar(10) primary key ,
Customer_ID varchar(10) not null references Customers(Customers),
Package_ID varchar(10) not null references Insurance_Packages(Insurance_Packages),
Start_Date date not null ,
End_Date date not null ,
Status enum('Active','Expired','Cancelled') default 'Active',
check(Start_Date < End_Date)
);

create table Claims(
Claim_ID varchar(10) primary key ,
Policy_ID varchar(10) not null references Policies(Policy_ID),
Claim_Date date default (CURRENT_DATE),
Claim_Amount decimal(12,2) check (Claim_Amount > 0),
Status enum('Pending','Approved','Rejected') default 'Pending'
);

create table Claim_Processing_Log(
Log_ID int auto_increment primary key ,
Claim_ID varchar(10) not null references Claims(Claim_ID),
Action_Detail text not null ,
Recorded_At date default (CURRENT_DATE) ,
Processor varchar(50) not null
);

-- Câu1-10điểm
-- Viết các câu lệnh
-- INSERT INTO 
-- đểthêmtoànbộdữliệutrênvàocácbảngtươngứng.
insert into Customers(Customer_ID,Full_Name,Phone_Number,Email,Join_Date)
values ('C001','Nguyen Hoang Long','0901112223','long.nh@gmail.com','2024-01-15'), 
('C002','Tran Thi Kim Anh','0988877766','anh.tk@yahoo.com','2024-03-10' ),
('C003','Le Hoang Nam','0903334445','nam.lh@outlook.com','2025-05-20' ),
('C004','Pham Minh Duc','0355556667','duc.pm@gmail.com','2025-08-12' ),
('C005','Hoang Thu Thao','0779998881','thao.ht@gmail.com','2025-12-20' ) ;

insert into Insurance_Packages(Package_ID,Package_Name,Max_Limit,Base_Premium )
values ('PKG01','Bảo hiểm Sức khỏe Gold',500000000,5000000),
('PKG02','Bảo hiểm Ô tô Liberty',1000000000,15000000),
('PKG03','Bảo hiểm Nhân thọ An Bình',2000000000,25000000),
('PKG04','Bảo hiểm Du lịch Quốc tế',100000000,1000000),
('PKG05','Bảo hiểm Tai nạn 24/7',200000000,2500000);

insert into Policies(Policy_ID,Customer_ID,Package_ID,Start_Date,End_Date,Status)
values ('POL101','C001','PKG01','2024-01-15','2025-01-15','Expired' ),
('POL102','C002','PKG02','2024-03-10','2027-03-10','Active' ),
('POL103','C003','PKG03','2025-05-20','2035-05-20','Active' ),
('POL104','C004','PKG04','2025-08-12','2025-09-12','Expired' ),
('POL105','C005','PKG01','2026-01-01','2027-01-01','Active');

insert into Claims(Claim_ID,Policy_ID,Claim_Date,Claim_Amount,Status )
values ('CLM901','POL102','2024-06-15',12000000,'Approved'),
('CLM902','POL103','2025-10-20',50000000,'Pending' ),
('CLM903','POL101','2024-11-05',5500000,'Approved' ),
('CLM904','POL105','2026-01-15',2000000,'Rejected' ),
('CLM905','POL102','2025-02-10',120000000,'Approved' ) ,
('CLM906','POL105','2026-06-01',600000000,'Pending' );

insert into Claim_Processing_Log(Claim_ID,Action_Detail,Recorded_At,Processor)
values ('CLM901','Đã nhận hồ sơ hiện trường','2024-06-15 09:00:00','Admin_01'),
('CLM901','Chấp nhận bồi thường xe tai nạn','2024-06-20 14:30:00','Admin_01'),
('CLM902','Đang thẩm định hồ sơ bệnh án','2025-10-21 10:00:00','Admin_02'),
('CLM903','Payment processed to customer','2024-11-06 10:00:00','SYSTEM'),
('CLM904','Từ chối do lỗi cố ý của khách hàng','2026-01-16 16:00:00','Admin_03'),
('CLM905','Đã thanh toán qua chuyển khoản','2025-02-15 08:30:00','Accountant_01');




-- Câu2-5điểm
-- Dochiphívậnhànhtăngcao,phòngtàichínhyêucầutăngphíbảohiểmcơbảnthêm15%cho
-- các gói bảohiểmcóhạnmứcchitrảtrên500,000,000VNĐ.
-- Hãyviết câulệnh
-- UPDATE 
-- đểthựchiệnyêucầutrên.
update Insurance_Packages
set Base_Premium = Base_Premium + (Base_Premium*0.15)
where Max_Limit > 500000000 ;

-- Câu3-5điểm
-- Nhằmdọndẹphệthốngvàloạibỏcácdữliệucũkhôngcầnthiết,hãyviếtcâulệnh
-- xóa toànbộcácnhậtkýxửlýbồithườngtrongbảng
-- DELETE 
-- để
-- Claim_Processing_Log 
-- đượcghinhận
-- trước ngày
delete from Claim_Processing_Log
where Recorded_At < '2025-06-17' ;


-- III. TRUY VẤN DỮ LIỆU CƠ BẢN - 15 điểm

-- Câu 1 - 5 điểm
-- Liệt kê thông tin cách hợp đồng bảo hiểm gồm:
-- - Mã hợp đồng
-- - Mã khách hàng
-- - Ngày kết thúc
-- - Trạng thái

-- Điều kiện:
-- - Trạng thái hợp đồng là Active
-- - Ngày kết thúc thuộc năm 2027
select Policy_ID,Customer_ID,End_Date,Status from Policies 
 where status = 'Active' and year(End_Date) = 2027;

-- Câu 2 - 5 điểm
-- Lấy thông tin khách hàng gồm:
-- - Họ tên
-- - Email

-- Điều kiện:
-- - Tên khách hàng có chứa chữ Hoang
-- - Ngày tham gia từ ngày 2025-01-01 trở đi
select Full_Name ,email from Customers
where Full_Name like '%Hoang%' and Join_Date >= '2025-01-01' ;

-- Câu 3 - 5 điểm
-- Hiển thị danh sách yêu cầu bồi thường theo điều kiện sau:
-- - Sắp xếp các yêu cầu bồi thường theo Claim_Amount giảm dần
-- - Bỏ qua 1 dòng đầu tiên
-- - Lấy 3 yêu cầu tiếp theo 1

-- Nói cách khác:
-- Lấy dữ liệu từ vị trí thứ 2 đến vị trí thứ 4 theo thứ tự giảm dần của số tiền yêu cầu bồi thường

select * from Claims order by Claim_Amount desc limit 3 offset 1 ;


-- IV. TRUY VẤNDỮLIỆUNÂNGCAO-20điểm
-- Câu1-6điểm
-- Sửdụng
-- JOIN 
-- đểhiểnthịthôngtin:
-- Tênkháchhàng
-- Têngói bảohiểm
-- Ngàybắtđầuhợpđồng
-- Sốtiền bồi thườngnếucó
-- Yêu cầu:
-- Sửdụng
-- thị. 
-- LEFT JOIN 
-- đểcáchợpđồngchưaphátsinhyêucầubồithườngvẫnđượchiển
-- Nếumộthợpđồngcónhiềuyêucầubồithường,mỗiyêucầubồithườngđượchiểnthịtrên
-- mộtdòngriêng.

select c.Full_Name,ip.Package_Name,p.Start_Date,cl.Claim_Amount from Customers c
left join Policies p on c.Customer_ID = p.Customer_ID
left join Insurance_Packages ip on p.Package_ID = ip.Package_ID
left join Claims cl on p.Policy_ID = cl.Policy_ID ;

-- Câu2-7điểm
-- Thốngkêtổngsốtiềnbồithườngđãđượcduyệtchotừngkháchhàng.
-- Hiển thị:
-- Mãkháchhàng
-- Họtênkháchhàng
-- Tổngsốtiềnbồithườngđãđượcduyệt
-- Điều kiện:
-- Chỉ tính các yêucầubồithườngcó
-- Claims.Status = 'Approved' 
-- Chỉ hiển thị các kháchhàngcótổngtiềnbồithườnglớnhơn
-- 50,000,000 VNĐ 

select c.Customer_ID, c.Full_Name , sum(Claim_Amount) as totalAmount from Customers c
join Policies p on c.Customer_ID = p.Customer_ID
join Claims cl on p.Policy_ID = cl.Policy_ID
where cl.Status = 'Approved' 
group by c.Customer_ID, c.Full_Name 
having totalAmount > 50000000 ;

-- Câu3-7điểm
-- Tìmgóibảohiểmcósốlượngkháchhàngđăngkýnhiềunhất.
-- Yêu cầu:
-- Đếmsốlượngkháchhàngkhácnhauđãđăngkýtừnggóibảohiểm.
-- Nếumộtkháchhàngcónhiềuhợpđồngcùngmộtgóibảohiểmthìchỉtínhlà1kháchhàng
-- chogóiđó.
-- Hiển thị: 
-- Mãgóibảohiểm
-- Têngói bảohiểm
-- Sốlượngkháchhàngđăngký

select  ip.Package_ID , ip.Package_Name , count(c.Customer_ID) total from Insurance_Packages ip
join Policies p on ip.Package_ID = p.Package_ID
join Customers c on p.Customer_ID = c.Customer_ID
group by ip.Package_ID , ip.Package_Name 
order by total desc limit 1 ;

-- V. INDEXVÀVIEW-10điểm
-- Câu1-5điểm
-- TạomộtCompositeIndextên:idx_policy_status_date
-- Trên bảng
-- Policies 
-- gồmhaicột:
-- Status 
-- Start_Date 

create index idx_policy_status_date
	on Policies(Status,Start_Date);

-- Câu2—5điểm
-- TạomộtViewtên:vw_customer_summary
-- View hiểnthị thông tin tổng hợpkháchhànggồm:
-- Tênkháchhàng
-- Sốlượnghợpđồngđanghiệulực
-- Tổngphíbảohiểmcơbảnphảitrả
-- Yêu cầu:
-- Chỉ tính các hợpđồngcó
-- Policies.Status = 'Active' 
-- Tổngphíbảohiểmcơbảnphảitrảđượctínhbằngtổng
-- hiểmtrongcáchợpđồngđanghiệulực.
-- Base_Premium 
-- củacácgóibảo
create view vw_customer_summary as
select c.Full_Name ,count(p.Customer_ID) as 'số lượng hợp đồng' , sum(ip.Base_Premium) from Customers c
join Policies p on c.Customer_ID = p.Customer_ID
join Insurance_Packages ip on p.Package_ID = ip.Package_ID
where p.Status = 'Active' 
group by c.Full_Name ,c.Customer_ID;

-- VI. TRIGGER—10điểm
-- Câu1—7điểm
-- Viết Trigger tên: trg_after_claim_approved
-- Yêu cầu:
-- Trigger chạy sau khi cập nhậtdữliệutrên bảng Claims 
-- Khi trạng thái của mộtyêucầubồithườngđượccậpnhậttừtrạngtháikhácsang
-- Approved 
-- ,hệthốngtựđộngthêmmộtdòngmớivàobảng
-- Claim_Processing_Log 
-- Dữliệu log cầnthêm:
-- Claim_ID:mãyêucầubồithườngvừađượcduyệt
-- Action_Detail :Payment processed to customer 
-- Recorded_At  :thờigianhiệntại
-- Processor  :SYSTEM 
-- Lưuý:
-- Trigger chỉ chạy khi
-- OLD.Status <> 'Approved' 
-- và
-- NEW.Status = 'Approved' 
-- Khôngghiloglặpnếuyêucầubồithườngđãởtrạngthái
-- Approved 
-- trướcđó.

DELIMITER //
create trigger trg_after_claim_approved 
after update on Claims 
for each row
begin
 if OLD.Status <> 'Approved' and NEW.Status = 'Approved'
	then insert into Claim_Processing_Log(Claim_ID,Action_Detail,Recorded_At,Processor)
					values (NEW.Claim_ID,'Payment processed to customer',current_date(),'Processor');
		end if;
end ;
//
DELIMITER ;

-- Câu2—3điểm
-- Viết Trigger ngăn chặn việc xóa hợpđồngnếutrạngtháicủahợpđồngđóđanglà Active 
-- Yêu cầu:
-- Trigger chạy trước khi xóa dữ liệu trên bảng
-- Nếuhợpđồngcó
-- Policies.Status = 'Active' 
-- ,hệthốngkhôngchophépxóavàtrảvềthôngbáo
-- lỗi.

DELIMITER //
create trigger trg_check_delete_policies
before delete on Policies
for each row
begin
	if OLD.Status = 'Active'
    then signal sqlstate '45000' set message_text = 'Không thể xóa hợp đồng đang hoạt động' ;
    end if;
end;
//
DELIMITER ;

 
-- VII. STORED PROCEDURE—10điểm
-- Viết Stored Procedure tên: sp_check_claim_limit
-- Procedure nhậnvào:
-- p_claim_id 
-- :mãyêucầubồithường
-- Procedure trả về thamsốOUT:
-- p_message 
-- Yêu cầuxửlý:
-- Trả về
-- Exceeded 
-- nếusốtiềnyêucầubồithườnglớnhơnhạnmứcchitrảtốiđacủagóibảo
-- hiểmtươngứng.
-- Trả về
-- Valid 
-- nếusốtiềnyêucầubồithườngnhỏhơnhoặcbằnghạnmứcchitrảtốiđa.
-- Trả về
-- Not Found 
-- nếukhôngtồntạimãyêucầubồithường.
-- Lưuý:
-- Chỉ kiểmtra riêng số tiền của yêucầubồithườngđangxét.
-- Khôngcầncộngdồncácyêucầubồithườngtrướcđó

DELiMITER //
create procedure sp_check_claim_limit (in p_claim_id varchar(10) ,out p_message text)
begin
	declare Claim_Amount_Get decimal(12,2) ;
    declare Max_Limit_Get decimal(12,2);
    
	select cl.Claim_Amount ,ip.Max_Limit into Claim_Amount_Get, Max_Limit_Get from Claims cl 
    join Policies p on cl.Policy_ID = p.Policy_ID
    join Insurance_Packages ip on p.Package_ID = ip.Package_ID
    where Claim_ID = p_claim_id ;
    if Claim_Amount_Get is null 
		then set p_message = 'Not Found' ;
    elseif Claim_Amount_Get > Max_Limit_Get 
    then set p_message = 'Exceeded' ;
    else  set p_message = 'Valid' ;
    end if;
end;
//
DELIMITER ;



