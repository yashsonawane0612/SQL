CREATE TABLE itvedant. kids_aspire(
Aspiration char(20),
Name char(20),
Age int);

INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("ASTRONAUT", "HARISH", 20);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("ASTRONAUT", "YASH", 22);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("ASTRONAUT", "SHUBHAM", 23);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("ASTRONAUT", "MAYUR", 22);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("ASTRONAUT", "MANAV", 21);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("PILOT", "ROHAN", 22);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("PILOT", "TEJAS", 24);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("PILOT", "PRATIK", 20);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("PILOT", "PRANAV", 23);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("PILOT", "KAUSHAL", 20);
INSERT INTO itvedant.kids_aspire (ASPIRATION, NAME, AGE) VALUES ("PILOT", "ANIKET", 25);

SELECT * FROM itvedant.kids_aspire;

SELECT DISTINCT Aspiration, Name, Age from itvedant.kids_aspire;

SELECT *FROM itvedant.kids_aspire WHERE Aspiration = "ASTRONAUT" AND NAME = "YASH";

SELECT *FROM itvedant.kids_aspire WHERE Name like "S%";

SELECT *FROM itvedant.kids_aspire WHERE NAME = "HARISH" AND Aspiration = "Astronaut";

SELECT * FROM itvedant.kids_aspire WHERE Aspiration = "Astronaut" or "Pilot";

SELECT * FROM itvedant.kids_aspire WHERE NOT Age = 26;

select *from itvedant.kids_aspire ORDER BY Age ASC;
select *from itvedant.kids_aspire ORDER BY Age DESC;

UPDATE itvedant.kids_aspire SET Name = "Abhi" where AGE = 22;
SELECT *FROM itvedant.kids_aspire;

DELETE FROM itvedant.kids_aspire where Name = "MANAV";
SELECT *FROM itvedant.kids_aspire;

SELECT *FROM itvedant.kids_aspire where AGE IN(20,22,23,24);

SELECT *FROM itvedant.kids_aspire where AGE is null;
SELECT *FROM itvedant.kids_aspire where AGE is not null;

SELECT
Age ,
CASE
WHEN Age = 20 THEN 'AGE GROUP 20'
WHEN Age = 22 THEN 'AGE GROUP 22'
WHEN Age = 23 THEN 'AGE GROUP 23'
WHEN Age = 25 THEN 'AGE GROUP 25'
ELSE 'INVALID DATA'
END AGEGROUP
FROM itvedant.kids_aspire;

SELECT Aspiration, AVG(Age) from itvedant.kids_aspire group by Aspiration;

SELECT Aspiration, Age, COUNT(*) from itvedant.kids_aspire group by 1,2;

SELECT Age, COUNT(*) AS CNT FROM itvedant.kids_aspire group by Age having CNT>2; 

SELECT
CASE
WHEN Aspiration = "Pilot" then "Aviation"
WHEN Aspiration = "Astronaut" then "Space"
End as Career,
Count(*) as CNT FROM itvedant.kids_aspire
group by 1;




