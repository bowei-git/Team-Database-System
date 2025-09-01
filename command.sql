-- 球隊總覽資料表
CREATE TABLE Team_Overview
(
    Team VARCHAR(25) NOT NULL,              -- 球隊名稱（主鍵）
    Average_Age REAL NOT NULL,              -- 球員平均年齡
    Market_Size CHAR(7) NOT NULL,           -- 市場大小（Small/Medium/Large）
    Total_Budget MONEY NOT NULL,            -- 總預算
    Rank INT NOT NULL,                      -- 球隊排名
    Season VARCHAR(25) NOT NULL,            -- 賽季名稱
    CONSTRAINT Team_OverviewPK PRIMARY KEY(Team) -- 主鍵：球隊名稱
);

-- 教練與職員資料表
CREATE TABLE Staff
(
    First_Name VARCHAR(10) NOT NULL,        -- 名字
    Last_Name VARCHAR(10) NOT NULL,         -- 姓氏
    Position VARCHAR(10) NOT NULL,          -- 職位（教練、CFO、Trainer...）
    Years_Pro int NOT NULL,                 -- 工作年資
    Contract_Year int NULL,                 -- 合約年限
    Contract_Amount Money NULL,             -- 合約金額
    Team VARCHAR(25) NOT NULL,              -- 所屬球隊
    CONSTRAINT StaffPk1 PRIMARY KEY(First_Name,Last_Name), -- 主鍵：姓名
    CONSTRAINT StaffFk FOREIGN KEY(Team)                  -- 外鍵：關聯球隊
            REFERENCES Team_Overview(Team)
            ON UPDATE NO ACTION
            ON DELETE NO ACTION
);

-- 球員基本資料表
CREATE TABLE Personal_Information
(
    First_Name VARCHAR(10) NOT NULL,        -- 名字
    Last_Name VARCHAR(10) NOT NULL,         -- 姓氏
    Height int NULL,                        -- 身高（公分）
    Weight int NULL,                        -- 體重（公斤）
    Position VARCHAR(10) NOT NULL,          -- 場上位置（PG, SG, SF, PF, C）
    Years_Pro int NOT NULL,                 -- 職業年資
    Contract_Year int NULL,                 -- 合約年限
    Contract_Amount Money NULL,             -- 合約金額
    In_Service Char(3) NOT NULL,            -- 是否在役（Yes/No）
    Team VARCHAR(25) NOT NULL,              -- 所屬球隊
    CONSTRAINT Personal_InformationPk PRIMARY KEY(First_Name,Last_Name), -- 主鍵：姓名
    CONSTRAINT Personal_InformationFk FOREIGN KEY(Team) -- 外鍵：關聯球隊
            REFERENCES Team_Overview(Team)
            ON UPDATE NO ACTION
            ON DELETE NO ACTION
);

-- 球員生涯數據表
CREATE TABLE Career_Stats
(
    First_Name VARCHAR(10) NOT NULL,        -- 名字
    Last_Name VARCHAR(10) NOT NULL,         -- 姓氏
    Years INT NOT NULL,                     -- 賽季年份
    Team VARCHAR(25) NOT NULL,              -- 當時球隊
    PPG REAL NOT NULL,                      -- 平均得分
    RPG REAL NOT NULL,                      -- 平均籃板
    APG REAL NOT NULL,                      -- 平均助攻
    SPG REAL NOT NULL,                      -- 平均抄截
    BPG REAL NOT NULL,                      -- 平均阻攻
    FG_Rate REAL NOT NULL,                  -- 投籃命中率
    Three_P_Rate REAL NOT NULL,             -- 三分球命中率
    FT_Rate REAL NOT NULL,                  -- 罰球命中率
    CONSTRAINT Career_StatsFk FOREIGN KEY(First_Name,Last_Name) -- 外鍵：球員
            REFERENCES Personal_Information(First_Name,Last_Name)
            ON UPDATE NO ACTION
            ON DELETE NO ACTION,
    CONSTRAINT Career_StatsPk PRIMARY KEY(First_Name,Last_Name,Years) -- 主鍵：姓名+年份
);

-- 財務資料表
CREATE TABLE Finances
(
    Team VARCHAR(25) NOT NULL,              -- 球隊名稱
    Years INT NOT NULL,                     -- 年份
    PRJ_Revenue Money NOT NULL,             -- 預估收入
    PRJ_Expenses Money NOT NULL,            -- 預估支出
    PRJ_Profit Money NOT NULL,              -- 預估獲利
    CONSTRAINT FinancesFk FOREIGN KEY(Team) -- 外鍵：關聯球隊
            REFERENCES Team_Overview(Team)
            ON UPDATE NO ACTION
            ON DELETE NO ACTION,
    CONSTRAINT FinancesPk PRIMARY KEY(Team,Years) -- 主鍵：球隊+年份
);

-- 插入球隊基本資料
INSERT INTO Team_Overview(Team,Average_Age,Market_Size,Total_Budget,Rank,Season)
VALUES
('Warriors',25,'Large',184007000,1,'20Regular'),
('Bucks',25,'Small',159300000,7,'20Regular'),
('Jazz',28,'Small',163900000,10,'20Regular'),
('Heat',26,'Medium',169000000,8,'20Regular'),
('Raptors',23,'Medium',174089000,2,'20Regular'),
('Nuggets',24,'Medium',174237000,4,'20Regular'),
('Bulls',25,'Large',184490000,5,'20Regular'),
('Nets',25,'Large',194000000,3,'20Regular'),
('Lakers',26,'Large',227990000,9,'20Regular'),
('76ers',27,'Large',234000000,6,'20Regular');

-- 插入教練與職員資料
INSERT INTO Staff(First_Name,Last_Name,Position,Years_Pro,Contract_Year,Contract_Amount,Team)
VALUES
('Doc','Rivers','Head Coach',21,3,12380000,'76ers'),
('Steve','Kerr','Head Coach',7,4,20230000,'Warriors'),
('Ryan','Tucker','CFO',4,3,2080000,'Warriors'),
('Connor','Lee','Scout',2,1,197000,'Warriors'),
('Cach','Poter','Trainer',1,3,330000,'Warriors'),
('Gregg','Popovich','Head Coach',31,1,5238000,'Bulls'),
('Nick','Nurse','Head Coach',8,3,1638000,'Raptors'),
('Zox','Ranger','CFO',12,4,12380000,'76ers'),
('Philp','Roger','Trainer',5,3,2223000,'76ers'),
('Dyson','Horns','Trainer',18,3,4238000,'Bulls');

-- 插入球員基本資料
INSERT INTO Personal_Information(First_Name,Last_Name,Height,Weight,Position,Years_Pro,Contract_Year,Contract_Amount,In_Service,Team)
VALUES
('Stephen','Curry',191,84,'PG',12,4,50000000,'Yes','Warriors'),
('Andrew','Wiggins',201,89,'SF',7,2,32000000,'Yes','Warriors'),
('Klay','Thompson',198,97,'SG',8,3,40000000,'Yes','Warriors'),
('Bob','Mack',199,110,'PF',5,2,6000000,'Yes','Warriors'),
('Kevin','Shruk',210,101,'PF',7,1,3000000,'Yes','Warriors'),
('Tim','Farry',213,120,'PF',12,3,12000000,'Yes','Warriors'),
('Greg','Murry',191,90,'PG',15,2,30000000,'Yes','Warriors'),
('Monk','Vib',203,88,'SF',10,4,20000000,'Yes','Warriors'),
('Tony','Rage',205,99,'PF',7,3,10000000,'Yes','Warriors'),
('Zom','Pomy',198,84,'SG',15,4,30000000,'Yes','Warriors');

-- 插入財務資料
INSERT INTO Finances(Team,Years,PRJ_Revenue,PRJ_Expenses,PRJ_Profit)
VALUES
('76ers',2011,299.46,220.13,79.33),
('76ers',2012,310.23,260.12,50.11),
('76ers',2013,321.76,280.32,41.44),
('76ers',2014,330.97,290.23,40.74),
('76ers',2015,350.79,310.25,40.54),
('76ers',2016,358.67,320.46,38.21),
('76ers',2017,360.45,330.21,30.24),
('76ers',2018,365.97,340.14,25.83),
('76ers',2019,353.57,330.21,23.36),
('76ers',2020,373.65,320.31,53.34),
('Lakers',2020,420.67,350.23,70.44),
('Bulls',2020,415.57,330.35,85.22);

-- 插入球員 2020 賽季數據
INSERT INTO Career_Stats(First_Name,Last_Name,Years,Team,PPG,RPG,APG,SPG,BPG,FG_Rate,Three_P_Rate,FT_Rate)
VALUES
('Stephen','Curry',2020,'Warriors',32.0,5.5,5.8,1.2,0.1,0.482,0.421,0.916),
('Andrew','Wiggins',2020,'Warriors',18.6,4.9,2.4,0.9,1.0,0.477,0.380,0.714),
('Klay','Thompson',2020,'Warriors',21.5,3.8,2.4,1.1,0.6,0.467,0.402,0.816),
('Bob','Mack',2020,'Warriors',10.5,8.5,3.2,1.0,2.2,0.510,0.322,0.873),
('Greg','Murry',2020,'Warriors',16.7,2.5,6.3,1.3,2.0,0.402,0.399,0.794),
('Kevin','Shruk',2020,'Warriors',18.4,2.4,4.3,1.8,0.8,0.455,0.467,0.833),
('Monk','Vib',2020,'Warriors',20.8,4.5,3.6,1.9,0.9,0.498,0.359,0.992),
('Tim','Farry',2020,'Warriors',21.8,3.6,2.4,1.4,1.6,0.426,0.546,0.952),
('Tony','Rage',2020,'Warriors',12.7,3.5,6.4,1.6,1.3,0.463,0.423,0.899),
('Zom','Pomy',2020,'Warriors',16.3,2.5,1.4,1.7,1.8,0.458,0.368,0.734);