class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.string :name
      t.string :priority
      t.integer :status

      t.timestamps
    end
  end
end
