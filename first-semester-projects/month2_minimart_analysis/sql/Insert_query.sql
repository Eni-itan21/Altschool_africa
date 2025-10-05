INSERT INTO customers (name,email)
VALUES 
	('John Kennedy', 'keneddy@gmail.com'),
	('Emmanuel Ajao', 'ajaoe@gmail.com'),
	('Adetayo Oluwapelumi', 'peelzadetayo@gmail.com'),
	('George Stone', 'stonygee@gmail.com'),
	('Kacey Townhall', 'townykacy@gmail.com'),
	('John Taiwo','johnnytee@gmail.com'),
	('Mercy Dawn', 'mercifuldawn@gmail.com'),
	('Ejike Kenneth', 'theejikeken@gmail.com'),
	('Sunday Samuel', 'sunnysam@gmail.com'),
	('Kemi Adetiba', 'themoviequeen@gmail.com');

INSERT INTO products (product_name,category,price)
VALUES ('Maggi','Food',500),
		('Chivita','Drinks',2500),
		('Indomie','Food',8000),
		('Seven_stars','Tolietries',800),
		('Rice','Food',57000),
		('Veleta Wine','Beverages',7000),
		('Joy Soap','Tolietries',1000),
		('Dettol Soap', 'Tolietries',1500),
		('Pepsodent Toothpaste', 'Toliteries', 2500),
		('Bigbull Beans', 'Food',45000),
		('Golden Penny Spaghetti','Food',1500);

INSERT INTO orders(customer_id,product_id,quantity)
VALUES (1,2,20),
		(3,1,50),
		(2,3,20),
		(4,4,20),
		(5,5,5),
		(7,5,10),
		(8,6,15),
		(10,7,40),
		(9,11,30);

