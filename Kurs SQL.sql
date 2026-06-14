
create table Students(
[Id] int primary key identity(1,1),
[FullName] nvarchar(100) not null,
[Age] int
)
create table Rooms(
[Id] int primary key identity(1,1),
[Name] nvarchar(50) not null,
[Capacity] int
)
create table StudentGroups(
[Id] int primary key identity(1,1),
)
create table Groups(
[Id] int primary key identity(1,1),
[Name] nvarchar(50) not null
)
create table TeacherGroups(
[Id] int primary key identity(1,1)
)
create table Teachers(
[Id] int primary key identity(1,1),
[FullName] nvarchar(100) not null
)
create table TeacherModules(
[Id] int primary key identity(1,1)
)
create table Educations(
[Id] int primary key identity(1,1),
[name] nvarchar(100) not null
)
create table Modules(
[Id] int primary key identity(1,1),
[Name] nvarchar(100) not null
)
alter table StudentGroups
add StudentId int,
GroupId int
alter table StudentGroups
add constraint FK_StudentGroups_Students
foreign key (StudentId)
references Students(Id)
alter table StudentGroups
add constraint FK_StudentGroups_Groups
foreign key (GroupId)
references Groups(Id)
alter table Groups
add RoomId int
alter table Groups
add constraint FK_Groups_Rooms
foreign key (RoomId)
references Rooms(Id)
alter table TeacherGroups
add TeacherId int,
GroupId int
alter table TeacherGroups
add constraint FK_TeacherGroups_Teachers
foreign key (TeacherId)
references Teachers(Id)
alter table TeacherGroups
add constraint FK_TeacherGroups_Groups
foreign key (GroupId)
references Groups(Id)
alter table Teachers
add EducationId int
alter table Teachers
add constraint FK_Teachers_Educations
foreign key (EducationId)
references Educations(Id)
alter table TeacherModules
add TeacherId int,
ModuleId int
alter table TeacherModules
add constraint FK_TeacherModules_Teachers
foreign key (TeacherId)
references Teachers(Id)
alter table TeacherModules
add constraint FK_TeacherModules_Modules
foreign key (ModuleId)
references Modules(Id)
alter table Modules
add EducationId int
alter table Modules
add constraint FK_Modules_Educations
foreign key (EducationId)
references Educations(Id)
insert into Students(FullName,Age)
values ('Subhan afandiyev',15),
       ('Elcan Ibrahimov',21),
       ('Tural Hesenov',27),
       ('Abdulla Mirzoyev',20)
insert into Rooms([Name],Capacity)
values ('Mars',20),
       ('Yupiter',15),
       ('Saturn',30),
       ('Yer',10)
insert into Groups([Name])
values ('PA102'),
       ('PB144'),
       ('KA232'),
       ('PL454')
insert into Teachers(FullName)
values('Intizar Sadmanli'),
      ('Cavid Basirov'),
      ('Arif Babayev'),
      ('Lale Haciyeva')
insert into Educations([Name])
values ('Programming'),
       ('History'),
       ('Engineering'),
       ('Medical')
insert into Modules([Name])
values ('C#'),
       ('Azerbaijan'),
       ('Oil'),
       ('Nursing')
SELECT AVG(Age) AS AverageAge
FROM Students;
SELECT SUM(Age) + AVG(Age) AS Result
FROM Students;
SELECT * FROM Students 
WHERE LOWER(LEFT(FullName, CHARINDEX(' ', FullName + ' ') - 1)) LIKE '%m%';
SELECT * FROM Teachers