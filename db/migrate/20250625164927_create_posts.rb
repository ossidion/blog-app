# Migration

# Just essentially a similar processs to Django and PSQL where I run a migration script which creates a table within the database. 

# The :: in Ruby syntax means, use the Migration class which sits within the ActiveRecord module. ActiveRecord is like a folder for classes and keeps things organised. 

# I can run rails db:migrate to turn this into a real table in an SQL lite 3 database. 

# During a migration, the 'create_table :posts do |t|' basically asks Rails to create a table called posts. Then the |t| part basically says, 'this is how I want to define the colummns of that table' i.e. t.string title. 'do' is the method / function.


class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.string :title
      t.text :body

      t.timestamps
    end
  end
end
