CREATE DATABASE Data
use data



CREATE TABLE Student(
[Id] INT PRIMARY KEY IDENTITY(1,1),
[FullName] NVARCHAR(100) NOT NULL,
[Age] INT NOT NULL,
[Email] NVARCHAR(150) NOT NULL UNIQUE,
)
SELECT * FROM Student


CREATE TABLE StudentInfo(
[Id] INT PRIMARY KEY IDENTITY (1,1),
[Number] NVARCHAR(100) NOT NULL,
[StudentId] INT CONSTRAINT FK_StudentInfo_Student FOREIGN KEY ([StudentId]) REFERENCES Student([Id])
)
SELECT * FROM StudentInfo



 CREATE TABLE Rooms(
 [Id] INT PRIMARY KEY IDENTITY(1,1),
 [Name] NVARCHAR(100) NOT NULL,
 [Capacity] INT NOT NULL
 )

 SELECT * FROM Rooms

 CREATE TABLE Educations(
 [Id] INT PRIMARY KEY IDENTITY(1,1),
 [Name] NVARCHAR(100) NOT NULL
 )
 
 SELECT * FROM Educations

 CREATE TABLE Groups(
 [Id] INT PRIMARY KEY IDENTITY(1,1),
 [Name] NVARCHAR(100) NOT NULL,
 [RoomId] INT CONSTRAINT FK_Groups_Rooms FOREIGN KEY ([RoomId]) REFERENCES Rooms([Id])
 )

 SELECT * FROM Groups

 CREATE TABLE Modules(
 [Id] INT PRIMARY KEY IDENTITY(1,1),
 [Name] NVARCHAR(100) NOT NULL,
 [EducationId] INT CONSTRAINT FK_Modules_Educations FOREIGN KEY ([EducationId]) REFERENCES Educations([Id])
 )

 SELECT * FROM Modules

 CREATE TABLE Teachers(
 [Id] INT PRIMARY KEY IDENTITY(1,1),
 [FullName] NVARCHAR(100) NOT NULL,
 [EducationId] INT CONSTRAINT FK_Teachers_Educations FOREIGN KEY ([EducationId]) REFERENCES Educations([Id])
 )

 SELECT * FROM Teachers

 CREATE TABLE TeachersModules(
 [Id] INT PRIMARY KEY IDENTITY(1,1),
 [TeacherId] INT CONSTRAINT FK_TeachersModules_Teachers FOREIGN KEY ([TeacherId]) REFERENCES Teachers([Id]),
 [ModuleId] INT CONSTRAINT FK_TeachersModules_Modules FOREIGN KEY ([ModuleId]) REFERENCES Modules([Id])
 )

 SELECT * FROM TeachersModules

 CREATE TABLE TeacherGroup(
 [Id] INT PRIMARY KEY IDENTITY (1,1),
 [TeacherId] INT CONSTRAINT FK_TeacherGroup_Teachers FOREIGN KEY ([TeacherId]) REFERENCES Teachers([Id]),
 [GroupId] INT CONSTRAINT FK_TeachersGroup_Groups FOREIGN KEY ([groupId]) REFERENCES Groups([Id])
 )
 SELECT * FROM TeacherGroup

 CREATE TABLE StudentGroups(
 [Id] INT PRIMARY KEY IDENTITY (1,1),
 [StudentId] INT CONSTRAINT FK_StudentGroups_Student FOREIGN KEY ([StudentId]) REFERENCES Student([Id]),
 [GroupId] INT CONSTRAINT FK_StudentGroups_Groups FOREIGN KEY ([GroupId]) REFERENCES Groups([Id])
 )
 SELECT * FROM StudentGroups

 INSERT INTO Student(FullName, Age, Email)
VALUES ('Subhan Afandiyev', 15, 'subhan@gmail.com'),
       ('Elcan Ibrahimov', 20 , 'elcaani@gmail.com'),
       ('Abdullax Mirzeyev',69,'qemzeli@gmail.com');
SELECT * FROM Student

INSERT INTO StudentInfo(Number,StudentId)
VALUES ('0777610606', 1),
       ('0507001504' , 2),
       ('0508038458' , 3);
SELECT * FROM StudentInfo

INSERT INTO Rooms([Name],[Capacity])
VALUES ('Mars' , 20),
       ('World' , 15),
       ('Yupiter' , 8);
SELECT * FROM Rooms  

INSERT INTO Educations([Name])
VALUES ('Math'),
       ('Language'),
       ('Programming');
SELECT * FROM Educations

INSERT INTO Groups([Name],[RoomId])
VALUES ('