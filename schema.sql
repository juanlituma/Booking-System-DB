
--drop tables
DROP TABLE IF EXISTS Tickets;
DROP TABLE IF EXISTS Shows;
DROP TABLE IF EXISTS Seats;
DROP TABLE IF EXISTS SeatRows;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Movies;
DROP TABLE IF EXISTS Rooms;

CREATE TABLE Users(
User_Id INTEGER PRIMARY KEY,
User_Name varchar(255) NOT NULL,
User_LastName varchar(255) NOT NULL,
User_Email varchar(255) NOT NULL unique,
User_Password varchar(255) NOT NULL,
Created_At timestamp
);

CREATE TABLE Movies(
Movie_Id INTEGER PRIMARY KEY,
Movie_Name varchar(255) NOT NULL,
Movie_Genre varchar(255) ,
Movie_Release_Date TEXT,
Movie_Age_Rate varchar(10),
Created_At timestamp
);

CREATE TABLE Rooms (
Room_Id INTEGER PRIMARY KEY,
Room_Number INTEGER NOT NULL UNIQUE,
Created_At timestamp
);

CREATE TABLE SeatRows(
SeatRow_Id INTEGER PRIMARY KEY,
Room_Id INTEGER NOT NULL,
SeatRow_Letter varchar(1) NOT NULL,
Created_At timestamp,
FOREIGN KEY (Room_Id) REFERENCES Rooms(Room_Id) ON DELETE CASCADE,
UNIQUE(Room_Id,SeatRow_Letter)
);

CREATE TABLE Seats(
Seat_Id INTEGER PRIMARY KEY,
Seat_Number INTEGER NOT NULL,
SeatRow_Id INTEGER NOT NULL,
Created_At timestamp,
FOREIGN KEY (SeatRow_Id) REFERENCES SeatRows(SeatRow_Id) ON DELETE CASCADE,
UNIQUE (Seat_Number,SeatRow_Id)
);

CREATE TABLE Shows(
Show_Id INTEGER PRIMARY KEY,
Movie_Id INTEGER NOT NULL,
Room_Id INTEGER NOT NULL,
Show_Date TEXT NOT NULL,
Show_Type varchar(255),
Created_At timestamp,
FOREIGN KEY (Movie_Id) REFERENCES Movies(Movie_Id) ON DELETE CASCADE,
FOREIGN KEY (Room_Id) REFERENCES Rooms(Room_Id) ON DELETE CASCADE
);

CREATE TABLE Tickets(
Ticket_Id INTEGER PRIMARY KEY,
Show_Id INTEGER NOT NULL,
User_Id INTEGER NOT NULL,
Seat_Id INTEGER NOT NULL,
Ticket_Cost Decimal(10,2) NOT NULL,
Created_At timestamp,
FOREIGN KEY (Show_Id) REFERENCES Shows(Show_Id) ON DELETE CASCADE,
FOREIGN KEY (User_Id) REFERENCES Users(User_Id) ON DELETE CASCADE,
FOREIGN KEY (Seat_Id) REFERENCES Seats(Seat_Id) ON DELETE CASCADE,
UNIQUE(Show_Id,Seat_Id)
);
