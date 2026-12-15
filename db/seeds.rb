Borrowing.destroy_all
Book.destroy_all
Member.destroy_all
Author.destroy_all

tolstoy = Author.create!(name: "Лев Толстой", bio: "Русский писатель, автор романов-эпопей")
dostoevsky = Author.create!(name: "Фёдор Достоевский", bio: "Русский писатель и мыслитель")
pushkin = Author.create!(name: "Александр Пушкин", bio: "Русский поэт, драматург и прозаик")

war_and_peace = tolstoy.books.create!(title: "Война и мир", isbn: "978-5-17-090335-6", published_year: 1869)
tolstoy.books.create!(title: "Анна Каренина", isbn: "978-5-17-087889-0", published_year: 1878)
crime = dostoevsky.books.create!(title: "Преступление и наказание", isbn: "978-5-17-092734-5", published_year: 1866)
dostoevsky.books.create!(title: "Идиот", isbn: "978-5-17-094518-9", published_year: 1869)
pushkin.books.create!(title: "Евгений Онегин", isbn: "978-5-17-098765-2", published_year: 1833)

ivan = Member.create!(name: "Иван Петров", email: "ivan@example.com", phone: "+7 900 123-45-67")
maria = Member.create!(name: "Мария Смирнова", email: "maria@example.com", phone: "+7 900 234-56-78")
Member.create!(name: "Алексей Кузнецов", email: "alexey@example.com", phone: "+7 900 345-67-89")
Member.create!(name: "Ольга Иванова", email: "olga@example.com")

ivan.borrowings.create!(book: war_and_peace, borrowed_on: Date.current - 5, due_on: Date.current + 9)
maria.borrowings.create!(book: crime, borrowed_on: Date.current - 20, due_on: Date.current - 6, returned_on: Date.current - 7)

puts "Авторов: #{Author.count}, книг: #{Book.count}, читателей: #{Member.count}, выдач: #{Borrowing.count}"
