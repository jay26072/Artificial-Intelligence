% 9.Implement a simple database of books and authors and query based on genre or author.

% book(Title, Author, Genre).

book('The Hobbit', 'J.R.R. Tolkien', fantasy).
book('The Lord of the Rings', 'J.R.R. Tolkien', fantasy).
book('1984', 'George Orwell', dystopian).
book('Animal Farm', 'George Orwell', satire).
book('To Kill a Mockingbird', 'Harper Lee', fiction).
book('A Brief History of Time', 'Stephen Hawking', science).
book('The Great Gatsby', 'F. Scott Fitzgerald', fiction).


% Find all books of a certain genre
books_by_genre(Genre, Title) :-
    book(Title, _, Genre).

% Find all books by a certain author
books_by_author(Author, Title) :-
    book(Title, Author, _).