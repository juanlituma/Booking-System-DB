--queries.sql

--Complex Queries

--Individual show revenue
SELECT Shows.Show_Id,Movies.Movie_Name,Shows.Show_Type,sum(Ticket_Cost) AS Individual_Total_Revenue FROM Tickets
INNER JOIN Shows ON Shows.Show_Id = Tickets.Show_Id
INNER JOIN Movies ON Movies.Movie_Id = Shows.Movie_Id
GROUP BY Shows.Show_Id,Movies.Movie_Name,Shows.Show_Type
ORDER BY Individual_Total_Revenue DESC
LIMIT 10;

--Number of tickets per user.
SELECT Users.User_Id, Users.User_Name, count(Ticket_Id) As Total_Tickets_User
FROM Tickets  
INNER JOIN Users ON Users.User_Id = Tickets.User_Id
GROUP BY Users.User_Id, Users.User_Name	
ORDER BY Users.User_Id ASC
LIMIT 10;

--Total revenue of PG-13 rated movies
SELECT sum(Ticket_Cost) AS Total_PG13_Revenue FROM Tickets
INNER JOIN Shows ON Shows.Show_Id = Tickets.Show_Id
INNER JOIN Movies ON Movies.Movie_Id = Shows.Movie_Id
WHERE Movie_Age_Rate = 'PG-13';
