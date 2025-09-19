CREATE TABLE public.authors(
	id SERIAL PRIMARY KEY,
	full_name VARCHAR(40) UNIQUE NOT NULL,
	country VARCHAR(30) NOT NULL,
	counts_of_written_books INT NOT NULL
);

CREATE TABLE public.book_orders(
	id SERIAL PRIMARY KEY,
	date_ordered DATE NOT NULL,
	book_id SERIAL NOT NULL,
	book_cost INT NOT NULL,
	quantity INT NOT NULL,
	date_supplied DATE NOT NULL,
	fulfilment_status VARCHAR(10) NOT NULL,
	suppliers_name VARCHAR(30) NOT NULL
);

CREATE TABLE public.books(
	book_id INT PRIMARY KEY,
	title TEXT NOT NULL,
	author_id INT NOT NULL,
	genre VARCHAR(20),
	publication_date DATE NOT NULL,
	isbn VARCAR(30) NOT NULL,
	language VARCHAR(25) NOT NULL,
	available_copies INT NOT NULL,
	age_rating VARCHAR(5) NOT NULL,
	FOREIGN KEY (author_id) REFERENCES public.authors(id),
	FOREIGN KEY (book_id) REFERENCES public.book_orders(book_id)
);

CREATE TABLE public.members_info(
	id SERIAL PRIMARY KEY,
	full_name VARCHAR(30) UNIQUE NOT NULL,
	gender VARCHAR(1) NOT NULL,
	email_address VARCHAR(30) UNIQUE NOT NULL,
	address VARCHAR(40) NOT NULL,
	age INT NOT NULL,
	membership_type VARCHAR(20) NOT NULL,
	date_joined DATE NOT NULL,
	status VARCHAR(25)
);

CREATE TABLE public.lending_history(
	id SERIAL PRIMARY KEY,
	borrower_id INT NOT NULL,
	book_id INT NOT NULL,
	date_borrowed DATE NOT NULL,
	date_returned DATE,
	lending_status VARCHAR(15),
	FOREIGN KEY(borrower_id) REFERENCES public.members(id),
	FOREIGN KEY(book_id) REFERENCES public.books(id)	
);
-- Function to prevent suspeNded members from borrowing
CREATE OR REPLACE FUNCTION prevent_suspended_borrow()
RETURNS TRIGGER AS $$
BEGIN
	IF (SELECT status FROM public.members_info 
		WHERE id =  borrower_id) = 'SUSPENDED'
		RAISE EXCEPTION 'Suspended not allowed';
	END IF;
	RETURN memebers_info;
END;

CREATE TRIGGER check_suspended_member
BEFORE INSERT OR UPDATE ON public.lending_history
FOR EACH ROW
EXECUTE FUNCTION prevent_susppended_borrow();

CREATE TABLE public.departments(
	id SERIAL PRIMARY KEY,
	name VARCHAR(30) NOT NULL,
	manager_name VARCHAR(40) NOT NULL,
);
CREATE TABLE public.library_staffs(
	id SERIAL PRIMARY KEY,
	full_name VARCHAR(40) NOT NULL,
	role VARCHAR(30) NOT NULL,
	gender VARCHAR(1) NOT NULL,
	email VARCHAR(30) UNIQUE NOT NULL,
	phone_number INT UNIQUE NOT NULL,
	department_id INT NOT NULL,
	department_name VARCHAR(30) NOT NULL,
	date_hired DATE NOT NULL,
	FOREIGN KEY(department_id) REFERENCES public.departments(id),
	FOREIGN KEY(department_name) REFERENCES public.departments(name)
);

