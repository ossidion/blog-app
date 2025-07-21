# (model)

# defines post class and connects it to database.

# Just like in Express.js, the model retrieves the records (Post.all) and CRUD operations within the database. It also importantly validates that data is correct. The model will interect with the table once it exists i.e. after running the migration (next step).

# Rails automatically assumes:

  # 1) Theres a database called posts.
  # 2) The posts table has two columns. 

# The < symbol in Ruby is part of the OOP syntax. It means that Post is a class which inherits from ApplicationRecord. ApplicationRecord inherits from ActiveRecord::base, a 'gem' which is provided with Rails. 

# ActiveRecord :: Base provides all the methods, such as: 

  # - Post.all
  # - Post.find(1)
  # - Post.create(...)
  # - Validations, asscoiations, scopes, callbacks, etc.

# Basically, ActiveRecord :: Base turns this Ruby class into a fully featured database backend model. 

# It's like in JS where it would be written:

# class Post extends ApplicationRecord {

# }

class Post < ApplicationRecord
end
