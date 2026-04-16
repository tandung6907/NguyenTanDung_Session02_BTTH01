USE homework;
CREATE TABLE `Persons`(
	`Person_Id` INT PRIMARY KEY,
    `Last_Name` VARCHAR(255) NOT NULL,
    `Fisrt_Name` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(100) UNIQUE,
	`Address` VARCHAR(255),
    `City` VARCHAR(255)
);
CREATE TABLE `hobbies`(
	`Hobby_id` INT PRIMARY KEY,
    `Name` VARCHAR(100) CHECK((Name) > 4),
    `Person_Id` INT,
    FOREIGN KEY (`Person_Id`) REFERENCES `Persons` (`Person_Id`) 
);