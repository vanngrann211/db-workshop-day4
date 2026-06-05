-- Zombie Apocalypse Survival Database
-- Same data from Day 3, set up as schema.sql for the Flask app

DROP TABLE IF EXISTS encounters;
DROP TABLE IF EXISTS survivor_weapons;
DROP TABLE IF EXISTS weapons;
DROP TABLE IF EXISTS survivors;
DROP TABLE IF EXISTS hideouts;

CREATE TABLE hideouts (
  hideout_id INTEGER PRIMARY KEY,
  name TEXT,
  location TEXT,
  capacity INTEGER
);

INSERT INTO hideouts VALUES (1, 'Abandoned Taco Bell', 'Strip Mall', 8);
INSERT INTO hideouts VALUES (2, 'Gregs Moms Basement', 'Suburbs', 4);
INSERT INTO hideouts VALUES (3, 'The Walmart Fortress', 'Highway 9', 50);
INSERT INTO hideouts VALUES (4, 'The IKEA Maze', 'Downtown', 30);
INSERT INTO hideouts VALUES (5, 'Treehouse Supreme', 'The Woods', 3);

CREATE TABLE survivors (
  survivor_id INTEGER PRIMARY KEY,
  name TEXT,
  age INTEGER,
  occupation TEXT,
  hideout_id INTEGER
);

INSERT INTO survivors VALUES (1, 'Chad Thunderpunch', 24, 'Former Mall Cop', 3);
INSERT INTO survivors VALUES (2, 'Dewey Decimal', 51, 'Librarian', 1);
INSERT INTO survivors VALUES (3, 'Gary the Intern', 19, 'Unpaid Intern', 2);
INSERT INTO survivors VALUES (4, 'Big Steve', 35, 'Food Truck Owner', 1);
INSERT INTO survivors VALUES (5, 'Tyler Noodlearms', 16, 'Failed YouTuber', 3);
INSERT INTO survivors VALUES (6, 'Brenda Battleaxe', 62, 'Retired Gym Teacher', 4);
INSERT INTO survivors VALUES (7, 'Kevin No-Thumbs', 28, 'Professional Napper', 2);
INSERT INTO survivors VALUES (8, 'Sandra Spreadsheet', 41, 'Accountant', 4);
INSERT INTO survivors VALUES (9, 'Lil Sprout', 14, 'Energy Drink Influencer', NULL);
INSERT INTO survivors VALUES (10, 'Mike Honkler', 33, 'Clown (Unemployed)', NULL);

CREATE TABLE weapons (
  weapon_id INTEGER PRIMARY KEY,
  name TEXT,
  damage INTEGER,
  weapon_type TEXT
);

INSERT INTO weapons VALUES (1, 'Frying Pan of Doom', 45, 'Melee');
INSERT INTO weapons VALUES (2, 'Modified Nerf Gun', 12, 'Ranged');
INSERT INTO weapons VALUES (3, 'Grandmas Cane', 30, 'Melee');
INSERT INTO weapons VALUES (4, 'Pool Noodle', 2, 'Melee');
INSERT INTO weapons VALUES (5, 'Hockey Stick', 38, 'Melee');
INSERT INTO weapons VALUES (6, 'Rubber Chicken', 1, 'Melee');
INSERT INTO weapons VALUES (7, 'Leaf Blower', 25, 'Ranged');
INSERT INTO weapons VALUES (8, 'Crossbow', 80, 'Ranged');

CREATE TABLE survivor_weapons (
  survivor_id INTEGER,
  weapon_id INTEGER
);

INSERT INTO survivor_weapons VALUES (1, 8);
INSERT INTO survivor_weapons VALUES (1, 5);
INSERT INTO survivor_weapons VALUES (2, 3);
INSERT INTO survivor_weapons VALUES (3, 6);
INSERT INTO survivor_weapons VALUES (3, 4);
INSERT INTO survivor_weapons VALUES (4, 1);
INSERT INTO survivor_weapons VALUES (5, 2);
INSERT INTO survivor_weapons VALUES (6, 5);
INSERT INTO survivor_weapons VALUES (7, 4);
INSERT INTO survivor_weapons VALUES (8, 7);

CREATE TABLE encounters (
  encounter_id INTEGER PRIMARY KEY,
  survivor_id INTEGER,
  location TEXT,
  zombies_defeated INTEGER
);

INSERT INTO encounters VALUES (1, 1, 'Parking Lot', 14);
INSERT INTO encounters VALUES (2, 1, 'Food Court', 22);
INSERT INTO encounters VALUES (3, 4, 'Kitchen', 8);
INSERT INTO encounters VALUES (4, 6, 'Gymnasium', 31);
INSERT INTO encounters VALUES (5, 3, 'Parking Lot', 0);
INSERT INTO encounters VALUES (6, 5, 'Rooftop', 3);
INSERT INTO encounters VALUES (7, 2, 'Library', 11);
INSERT INTO encounters VALUES (8, 8, 'Office', 5);
INSERT INTO encounters VALUES (9, 7, 'The Couch', 0);
INSERT INTO encounters VALUES (10, 6, 'Hallway', 18);
